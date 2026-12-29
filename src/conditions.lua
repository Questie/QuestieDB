-- src/conditions.lua
--
-- Quest Conditions (ADR 0018): evaluates the availability expression in a quest's
-- `conditions` field and explains it for display.
--
-- An expression is what src/corrections/conditionBuilder.lua writes: nested calls of the
-- condition functions and All, Any and Not, for example
-- `All(IsTeam("Alliance"), Not(QuestRewarded(1518)))`.
--
-- Each distinct expression compiles once into a tree. The compiled chunk runs with an
-- environment whose functions return tree nodes, so Lua's own parser reads the expression and
-- nothing else can be called. From that tree:
--   - Evaluate runs Lua generated once per tree, which stops at the first operand that decides
--     the result;
--   - Explain walks the tree, evaluates every leaf, and returns it with a result on each node.
-- Both apply the same three-valued rules, so they agree.

local _, LibQuestieDB = ...

local Conditions = {}

---Returned by a condition function, including a caller's replacement, when the client hides
---what it reads, for example auras behind secret values in combat. Any other non-true value,
---nil included, counts as false.
Conditions.UNKNOWN = setmetatable({}, { __tostring = function() return "Conditions.UNKNOWN" end })
local UNKNOWN = Conditions.UNKNOWN

local builder = LibQuestieDB.ConditionBuilder

--------------------------------------------------------------------------------------------
-- Client reads
--------------------------------------------------------------------------------------------
--
-- Each read prefers the modern namespace and falls back to the legacy global. Globals are
-- looked up per call, since other addons may replace them after load.

local function isSecret(value)
  return issecretvalue ~= nil and issecretvalue(value)
end

local function questLogIndex(questId)
  if C_QuestLog and C_QuestLog.GetLogIndexForQuestID then
    return C_QuestLog.GetLogIndexForQuestID(questId) or 0
  end
  return GetQuestLogIndexByID(questId) or 0
end

local function isQuestRewarded(questId)
  if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
    return C_QuestLog.IsQuestFlaggedCompleted(questId) == true
  end
  return IsQuestFlaggedCompleted(questId) == true
end

local function isQuestComplete(questId)
  local index = questLogIndex(questId)
  if index == 0 then return false end
  if C_QuestLog and C_QuestLog.ReadyForTurnIn then return C_QuestLog.ReadyForTurnIn(questId) == true end
  if C_QuestLog and C_QuestLog.IsComplete then return C_QuestLog.IsComplete(questId) == true end
  -- The sixth value is 1 when complete and -1 when failed.
  return select(6, GetQuestLogTitle(index)) == 1
end

local function hasAura(spellId)
  if C_Secrets then
    -- Without the specific query, secret-value clients hide auras in combat.
    local hidden
    if C_Secrets.ShouldAurasBeSecret then hidden = C_Secrets.ShouldAurasBeSecret() else hidden = InCombatLockdown() end
    if hidden then return UNKNOWN end
  end
  if C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID then
    return C_UnitAuras.GetPlayerAuraBySpellID(spellId) ~= nil
  end
  for _, filter in ipairs({ "HELPFUL", "HARMFUL" }) do
    for index = 1, 255 do
      local auraSpellId = select(10, UnitAura("player", index, filter))
      if isSecret(auraSpellId) then return UNKNOWN end
      if auraSpellId == nil then break end
      if auraSpellId == spellId then return true end
    end
  end
  return false
end

local function itemCount(itemId, includeBank)
  if C_Item and C_Item.GetItemCount then return C_Item.GetItemCount(itemId, includeBank) or 0 end
  return GetItemCount(itemId, includeBank) or 0
end

local function isItemEquipped(itemId)
  if C_Item and C_Item.IsEquippedItem then return C_Item.IsEquippedItem(itemId) == true end
  return IsEquippedItem(itemId) == true
end

-- The same check as Questie's QuestieCompat.IsSpellKnown. IsPlayerSpell matches the modern
-- knowledge check; the legacy IsSpellKnown only checks spellbook membership.
local function knowsSpell(spellId)
  if C_SpellBook and C_SpellBook.IsSpellKnown then return C_SpellBook.IsSpellKnown(spellId) == true end
  if IsPlayerSpell then return IsPlayerSpell(spellId) == true end
  return IsSpellKnown(spellId) == true
end

-- Achievements arrived with Wrath. Forever follows Classic rules.
local expansionOrder = LibQuestieDB.config.expansionOrder
local hasAchievements = (expansionOrder[LibQuestieDB.flavor.rules] or 0) >= expansionOrder.Wotlk

-- Reputation values where each rank starts, from Hostile (rank 1) to Exalted (rank 7).
local RANK_THRESHOLDS = { -6000, -3000, 0, 3000, 9000, 21000, 42000 }

---The rank a reputation value falls in: 0 (Hated) to 7 (Exalted).
local function rankOf(value)
  local rank = 0
  for index, threshold in ipairs(RANK_THRESHOLDS) do
    if value >= threshold then rank = index end
  end
  return rank
end

---@return number|table rank 0 (Hated) to 7 (Exalted), or UNKNOWN while the client hides it.
local function reputationRank(factionId)
  local reaction
  if C_Reputation and C_Reputation.GetFactionDataByID then
    local data = C_Reputation.GetFactionDataByID(factionId)
    reaction = data and data.reaction
  else
    reaction = select(3, GetFactionInfoByID(factionId))
  end
  if isSecret(reaction) then return UNKNOWN end
  -- A faction the player hasn't met has no standing on the client yet; the player starts at
  -- the value the game sets for their race and class.
  if reaction == nil then return rankOf(LibQuestieDB.GetStartingReputation(factionId)) end
  return reaction - 1 -- Client reactions run 1 (Hated) to 8 (Exalted).
end

-- Race masks reach bit 33 on Forever, past the client's 32-bit `bit` library.
local function hasFlag(mask, flag)
  return mask % (flag * 2) >= flag
end

--------------------------------------------------------------------------------------------
-- Condition functions
--------------------------------------------------------------------------------------------

-- The caller's replacements for the evaluation that is running. Composite functions call
-- through `call`, so they follow the replacements too.
local activeReplacements = nil
local base

---Call a condition function, the caller's replacement first.
---@return boolean|table result true, false, or UNKNOWN.
local function call(name, ...)
  local result = (activeReplacements and activeReplacements[name] or base[name])(...)
  if result == UNKNOWN then return UNKNOWN end
  return result == true
end

-- QuestAvailable and HasSkill need state only a consumer has: its availability rules, and its
-- mapping from skill IDs to the client's localized skill names. Without a replacement they
-- allow everything, so `Not(QuestAvailable(...))` is false without one.
base = {
  QuestRewarded = isQuestRewarded,
  QuestInLog = function(questId) return questLogIndex(questId) > 0 end,
  QuestComplete = isQuestComplete,
  -- In the log or turned in. This is cMaNGOS's QuestNone renamed and flipped: QuestNone(X) is
  -- Not(QuestStarted(X)). An abandoned quest is not started, since the player can accept it again.
  QuestStarted = function(questId)
    local inLog = call("QuestInLog", questId)
    if inLog == true then return true end
    local rewarded = call("QuestRewarded", questId)
    if rewarded == true then return true end
    if inLog == UNKNOWN or rewarded == UNKNOWN then return UNKNOWN end
    return false
  end,
  QuestAvailable = function() return true end,
  HasAura = hasAura,
  HasItem = function(itemId, count) return itemCount(itemId, false) >= (count or 1) end,
  HasItemOrBank = function(itemId, count) return itemCount(itemId, true) >= (count or 1) end,
  HasItemEquipped = isItemEquipped,
  KnowsSpell = knowsSpell,
  HasAchievement = function(achievementId)
    if not hasAchievements then return true end
    return select(4, GetAchievementInfo(achievementId)) == true
  end,
  HasSkill = function() return true end,
  HasRep = function(factionId, minRank)
    local rank = reputationRank(factionId)
    if rank == UNKNOWN then return UNKNOWN end
    return rank >= minRank
  end,
  RepBelow = function(factionId, maxRank)
    local rank = reputationRank(factionId)
    if rank == UNKNOWN then return UNKNOWN end
    return rank <= maxRank
  end,
  IsTeam = function(team) return UnitFactionGroup("player") == team end,
  IsRace = function(raceMask)
    if raceMask == 0 then return true end
    local flag = LibQuestieDB.Enum.raceMaskById[select(3, UnitRace("player"))]
    return flag ~= nil and hasFlag(raceMask, flag)
  end,
  IsClass = function(classMask)
    if classMask == 0 then return true end
    return hasFlag(classMask, 2 ^ (select(3, UnitClass("player")) - 1))
  end,
  IsRaceClass = function(raceMask, classMask)
    local race = call("IsRace", raceMask)
    if race == false then return false end
    local class = call("IsClass", classMask)
    if class == false then return false end
    if race == UNKNOWN or class == UNKNOWN then return UNKNOWN end
    return true
  end,
  IsLevel = function(level) return UnitLevel("player") >= level end,
  IsLevelExact = function(level) return UnitLevel("player") == level end,
  IsLevelBelow = function(level) return UnitLevel("player") <= level end,
}

for name in pairs(builder.vocabulary) do
  if not base[name] then error("QuestieDB: condition function " .. name .. " has no implementation", 0) end
end
for name in pairs(base) do
  if not builder.vocabulary[name] then
    error("QuestieDB: condition function " .. name .. " is missing from ConditionBuilder.vocabulary", 0)
  end
end

--------------------------------------------------------------------------------------------
-- Parsing stored expressions
--------------------------------------------------------------------------------------------

-- These trees stay private. Explain copies their arguments and adds results
-- to fresh nodes, so a renderer can never mutate a cached evaluator's inputs.
---@type table<QuestieDBParsedCondition, boolean>
local isNode = setmetatable({}, { __mode = "k" })

---@param name string
local function leafConstructor(name)
  ---@param ... number|string
  return function(...)
    local count = select("#", ...)
    local problem = builder.CheckCall(name, count, ...)
    if problem then error(problem, 0) end
    local node = { call = name, args = { ... }, n = count }
    isNode[node] = true
    return node
  end
end

---@param name "All"|"Any"|"Not"
---@param op "and"|"or"|"not"
local function groupConstructor(name, op)
  ---@param ... QuestieDBParsedCondition
  return function(...)
    local count = select("#", ...)
    local problem = builder.CheckGroup(name, count)
    if problem then error(problem, 0) end
    local children = { ... }
    for index = 1, count do
      if not isNode[children[index]] then error(name .. " operand " .. index .. " is not a condition", 0) end
    end
    local node = { op = op, children = children }
    isNode[node] = true
    return node
  end
end

-- The only globals an expression can reach.
---@type table<string, fun(...): QuestieDBParsedCondition>
local constructors = {
  All = groupConstructor("All", "and"),
  Any = groupConstructor("Any", "or"),
  Not = groupConstructor("Not", "not"),
}
for name in pairs(builder.vocabulary) do constructors[name] = leafConstructor(name) end

---@type table<string, boolean>
local reported = {}

-- Report once through the client's error handler, without breaking the caller's availability
-- pass even when the handler itself fails.
---@param key string Expression or error text identifying this failure.
---@param message string
local function report(key, message)
  if reported[key] then return end
  reported[key] = true
  local handler = geterrorhandler and geterrorhandler()
  if handler then pcall(handler, "QuestieDB: " .. message) end
end

-- Constructors validate calls, but cannot see Lua operators between them.
-- Reject those and access to any name outside the builder's vocabulary first.
---@param expression string
local function onlyBuilderTokens(expression)
  local withoutStrings = expression:gsub('"[%a]*"', '""')
  if withoutStrings:find('[^%w%s%(%),"]') then return false end
  for name in withoutStrings:gmatch("[%a_][%w_]*") do
    if not constructors[name] then return false end
  end
  return true
end

---@param expression string
---@return QuestieDBParsedCondition? tree
---@return string? problem Reason the stored expression was rejected.
local function parse(expression)
  if builder.DepthOf(expression) > builder.MAX_DEPTH then
    return nil, "nests deeper than ConditionBuilder allows"
  end
  if not onlyBuilderTokens(expression) then
    return nil, "contains something ConditionBuilder never writes"
  end

  local chunk, message = loadstring("return " .. expression, "condition")
  if not chunk then return nil, message end
  setfenv(chunk, constructors)
  local ok, tree, extra = pcall(chunk)
  if not ok then return nil, tostring(tree) end
  -- The grammar has no nil literal and every constructor returns one node.
  if extra ~= nil then return nil, "more than one condition" end
  if not isNode[tree] then return nil, "not a condition" end
  return tree
end

---@type table<string, QuestieDBParsedCondition|false> False caches an invalid expression.
local trees = {}

---@param expression string
---@return QuestieDBParsedCondition|false tree False when the expression is invalid.
local function treeOf(expression)
  local cached = trees[expression]
  if cached ~= nil then return cached end

  local tree, problem = parse(expression)
  if not tree then
    report(expression, "invalid condition '" .. expression .. "': " .. problem)
  end
  cached = tree or false
  trees[expression] = cached
  return cached
end

--------------------------------------------------------------------------------------------
-- Evaluating
--------------------------------------------------------------------------------------------

-- Three-valued logic over true, false and UNKNOWN. `resultOf(index)` is called in order and
-- only until the result is decided, so Evaluate skips the remaining operands.
local function combine(op, count, resultOf)
  if op == "not" then
    local result = resultOf(1)
    if result == UNKNOWN then return UNKNOWN end
    return not result
  end
  local decides = op == "or" -- `or` is decided by a true operand, `and` by a false one
  local unknown = false
  for index = 1, count do
    local result = resultOf(index)
    if result == decides then return decides end
    if result == UNKNOWN then unknown = true end
  end
  if unknown then return UNKNOWN end
  return not decides
end

-- Evaluate runs Lua generated once per tree: straight-line code with no closures or tables per
-- call, where `break` ends an All or Any as soon as an operand decides it. Explain walks the
-- tree instead, since it must visit every leaf anyway. Both apply the rules of `combine`.
--
-- For `All(IsLevel(10), Not(HasAura(1)))` the generated function is, reformatted:
--
--   local B, U = ...
--   return function(R)
--     local r
--     do local c1, u1
--       r = true
--       repeat
--         c1 = (R.IsLevel or B.IsLevel)(10)
--         if c1 ~= true and c1 ~= U then c1 = false end
--         if c1 == false then r = false break end
--         if c1 == U then u1 = true end
--         do local c2
--           c2 = (R.HasAura or B.HasAura)(1)
--           if c2 ~= true and c2 ~= U then c2 = false end
--           if c2 == U then c1 = U else c1 = not c2 end
--         end
--         if c1 == false then r = false break end
--         if c1 == U then u1 = true end
--         if u1 then r = U end
--       until true
--     end
--     return r
--   end
--
-- Names come from the vocabulary and arguments passed the builder's checks, so the source can
-- only call condition functions. Locals live in `do` blocks, so a function needs two locals per
-- level of nesting, not per node; the names carry the level so an operand never
-- writes to a shadowed local.

local function formatArgument(value)
  if type(value) == "string" then return ("%q"):format(value) end
  return ("%.0f"):format(value)
end

---Append Lua that stores `node`'s result (true, false or U) in the existing local `target`.
---Each nesting level names its locals by depth, so an operand never writes to a shadowed local.
local function generateNode(lines, node, target, depth)
  if node.call then
    local args = {}
    for index = 1, node.n do args[index] = formatArgument(node.args[index]) end
    lines[#lines + 1] = ("%s = (R.%s or B.%s)(%s)"):format(target, node.call, node.call, table.concat(args, ", "))
    lines[#lines + 1] = ("if %s ~= true and %s ~= U then %s = false end"):format(target, target, target)
    return
  end
  local c, unknown = "c" .. depth, "u" .. depth
  if node.op == "not" then
    lines[#lines + 1] = ("do local %s"):format(c)
    generateNode(lines, node.children[1], c, depth + 1)
    lines[#lines + 1] = ("if %s == U then %s = U else %s = not %s end"):format(c, target, target, c)
    lines[#lines + 1] = "end"
    return
  end
  local decides = node.op == "or" and "true" or "false" -- Any is decided by true, All by false
  lines[#lines + 1] = ("do local %s, %s"):format(c, unknown)
  lines[#lines + 1] = ("%s = %s"):format(target, node.op == "or" and "false" or "true")
  lines[#lines + 1] = "repeat"
  for _, child in ipairs(node.children) do
    generateNode(lines, child, c, depth + 1)
    lines[#lines + 1] = ("if %s == %s then %s = %s break end"):format(c, decides, target, decides)
    lines[#lines + 1] = ("if %s == U then %s = true end"):format(c, unknown)
  end
  lines[#lines + 1] = ("if %s then %s = U end"):format(unknown, target)
  lines[#lines + 1] = "until true"
  lines[#lines + 1] = "end"
end

local evaluators = {} -- tree -> generated function(replacements)

---@return function evaluator Called with the caller's replacements, or EMPTY.
local function evaluatorOf(tree)
  local evaluator = evaluators[tree]
  if evaluator then return evaluator end
  local lines = { "local B, U = ...", "return function(R)", "local r" }
  generateNode(lines, tree, "r", 1)
  lines[#lines + 1] = "return r"
  lines[#lines + 1] = "end"
  local chunk = assert(loadstring(table.concat(lines, "\n"), "condition evaluator"))
  setfenv(chunk, {})
  evaluator = chunk(base, UNKNOWN)
  evaluators[tree] = evaluator
  return evaluator
end

local EMPTY = {}

local function evaluateTree(tree)
  return evaluatorOf(tree)(activeReplacements or EMPTY)
end

-- Returns a copy of the node with `result` set on it and every descendant; nil means unknown.
local function explainNode(node)
  local result, copy
  if node.call then
    result = call(node.call, unpack(node.args, 1, node.n))
    copy = { call = node.call, args = { unpack(node.args, 1, node.n) } }
  else
    local children = {}
    result = combine(node.op, #node.children, function(index)
      local child = explainNode(node.children[index])
      children[index] = child
      if child.result == nil then return UNKNOWN end
      return child.result
    end)
    copy = { op = node.op, children = children }
    -- combine stops early; explain the operands it skipped too.
    for index = 1, #node.children do
      children[index] = children[index] or explainNode(node.children[index])
    end
  end
  if result ~= UNKNOWN then copy.result = result end
  return copy
end

-- A table passed the check; keys added to it later aren't checked.
local checkedTables = setmetatable({}, { __mode = "k" })

-- Called directly by each public function, so level 3 is the caller's line. A misspelled
-- replacement would otherwise be ignored silently. Checked once per table: checking on every
-- call cost a third of Evaluate's time.
local function checkReplacements(replacements)
  if replacements == nil or checkedTables[replacements] then return end
  if type(replacements) ~= "table" then error("QuestieDB: replacements must be a table", 3) end
  checkedTables[replacements] = true
  for name, fn in pairs(replacements) do
    if base[name] == nil or type(fn) ~= "function" then checkedTables[replacements] = nil end
    if base[name] == nil then error("QuestieDB: '" .. tostring(name) .. "' is not a condition function", 3) end
    if type(fn) ~= "function" then error("QuestieDB: condition function " .. name .. " must be a function", 3) end
  end
end

local running = {} -- expression -> true while it is being walked

---Walk an expression's tree with the caller's replacements.
---@return boolean ok False when the expression is invalid, re-entered, or raised an error.
---@return any result
local function run(expression, replacements, walk)
  local tree = treeOf(expression)
  if not tree then return false end
  -- Walking the same expression inside itself can't finish; the data test rejects such cycles.
  if running[expression] then return false end

  local outerReplacements = activeReplacements
  activeReplacements = replacements
  running[expression] = true
  local ok, result = pcall(walk, tree)
  running[expression] = nil
  activeReplacements = outerReplacements

  if not ok then
    report(tostring(result), "condition '" .. expression .. "' raised an error: " .. tostring(result))
    return false
  end
  return true, result
end

--------------------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------------------

---Return a quest's condition expression.
---@param questId QuestId
---@return string? expression Nil when the quest has no condition. A Correction clears an
---inherited condition with "", which reads as no condition here too.
function Conditions.Get(questId)
  local expression = LibQuestieDB.Quest.conditions(questId)
  if expression == "" then return nil end
  return expression
end

local function evaluate(expression, replacements)
  if expression == nil or expression == "" then return true end
  local ok, result = run(expression, replacements, evaluateTree)
  if not ok then return true end
  if result == UNKNOWN then return nil end
  return result
end

local function explain(expression, replacements)
  if expression == nil or expression == "" then return nil end
  local ok, tree = run(expression, replacements, explainNode)
  if not ok then return nil end
  return tree
end

---Evaluate a condition expression.
---`replacements` replaces condition functions of the same name for this call only. A
---replacement returns true, false, or `Conditions.UNKNOWN`; it runs inside `pcall`, so it must
---not yield. A replacement that evaluates conditions itself passes the same table on.
---An expression the builder couldn't have written, one that raises an error, and one that is
---already being evaluated count as true; the first two are reported once.
---@param expression string?
---@param replacements QuestieDBConditionFunctions?
---@return boolean? result True for nil or "". Nil when unknown: a function returned
---`Conditions.UNKNOWN` and no other operand decides the result.
function Conditions.Evaluate(expression, replacements)
  checkReplacements(replacements)
  return evaluate(expression, replacements)
end

---Evaluate a quest's condition.
---@param questId QuestId
---@param replacements QuestieDBConditionFunctions?
---@return boolean? result True without a condition; nil when unknown.
function Conditions.EvaluateQuest(questId, replacements)
  checkReplacements(replacements)
  return evaluate(LibQuestieDB.Quest.conditions(questId), replacements)
end

---Explain a condition expression for display: its tree with every leaf evaluated.
---Leaves are `{ call, args, result }`; All, Any and Not are `{ op = "and"|"or"|"not", children,
---result }`. `result` is true, false, or nil when unknown, and the root's equals Evaluate's.
---@param expression string?
---@param replacements QuestieDBConditionFunctions?
---@return QuestieDBConditionNode? tree Nil without an expression, or when Evaluate would count it
---as true because it is invalid, raised an error, or is already being evaluated.
function Conditions.Explain(expression, replacements)
  checkReplacements(replacements)
  return explain(expression, replacements)
end

---Explain a quest's condition.
---@param questId QuestId
---@param replacements QuestieDBConditionFunctions?
---@return QuestieDBConditionNode? tree
function Conditions.ExplainQuest(questId, replacements)
  checkReplacements(replacements)
  return explain(LibQuestieDB.Quest.conditions(questId), replacements)
end

LibQuestieDB.Conditions = Conditions

return Conditions
