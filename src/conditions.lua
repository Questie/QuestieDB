-- Quest Conditions (ADR 0018). Evaluate runs direct calls in a restricted
-- environment. Explain walks the parsed tree and protects each read separately.
local _, LibQuestieDB = ...

local compileCondition = assert(LibQuestieDB.__compileCondition, "QuestieDB: load conditionGenerator.lua before conditions.lua")
LibQuestieDB.__compileCondition = nil
local builder = LibQuestieDB.ConditionBuilder
local Conditions = {}

-- Lua would turn "not nil" into true. Stop at the unreadable input instead.
-- Overrides signal the same way with error(Conditions.UNKNOWN, 0).
Conditions.UNKNOWN = setmetatable({}, { __tostring = function() return "Conditions.UNKNOWN" end })
local UNKNOWN = Conditions.UNKNOWN

local function raiseUnknown()
  error(UNKNOWN, 0)
end

--------------------------------------------------------------------------------------------
-- Client reads
--------------------------------------------------------------------------------------------

-- Each default returns a boolean or raises UNKNOWN. Only checks with
-- restricted client results need extra guards after the public input check.
---@type QuestieDBConditionFunctions
local defaults = {}

---@param value any
local function isSecret(value)
  local check = issecretvalue or hasanysecretvalues
  return check and check(value)
end

-- Forever's race masks reach bit 33, beyond the client's 32-bit library.
---@param mask integer
---@param flag integer A single power of two.
local function hasFlag(mask, flag)
  return mask % (flag * 2) >= flag
end

-- Quest log and turn-in state

---@param id QuestId
function defaults.QuestRewarded(id)
  local rewarded = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted or IsQuestFlaggedCompleted
  if not rewarded then raiseUnknown() end
  return rewarded(id)
end

---@param id QuestId
---@return integer index Zero for a quest outside the log.
local function questLogIndex(id)
  local getIndex = C_QuestLog and C_QuestLog.GetLogIndexForQuestID or GetQuestLogIndexByID
  if not getIndex then raiseUnknown() end
  return getIndex(id) or 0
end

---@param id QuestId
---@return boolean
function defaults.QuestInLog(id)
  if C_QuestLog and C_QuestLog.IsOnQuest then return C_QuestLog.IsOnQuest(id) end
  return questLogIndex(id) > 0
end

---@param id QuestId
---@return boolean
function defaults.QuestComplete(id)
  local ready = C_QuestLog and (C_QuestLog.ReadyForTurnIn or C_QuestLog.IsComplete)
  if ready then
    if not defaults.QuestInLog(id) then return false end
    local complete = ready(id)
    if complete == nil then raiseUnknown() end
    ---@cast complete -nil
    return complete
  end

  local index = questLogIndex(id)
  if index == 0 then return false end
  if not GetQuestLogTitle then raiseUnknown() end
  local _, _, _, _, _, complete, _, _, startEvent = GetQuestLogTitle(index)
  if complete ~= nil then return complete == 1 end -- -1 means failed.

  -- Legacy WatchFrame also counts quests with no objectives once the player
  -- can pay the required money, unless an event still has to start.
  if startEvent then return false end
  if not GetNumQuestLeaderBoards then raiseUnknown() end
  local objectives = GetNumQuestLeaderBoards(index)
  if objectives == nil then raiseUnknown() end
  if objectives > 0 then return false end
  if not GetQuestLogRequiredMoney then raiseUnknown() end
  local cost = GetQuestLogRequiredMoney(index)
  if cost == nil then raiseUnknown() end
  if cost == 0 then return true end
  if not GetMoney then raiseUnknown() end
  local money = GetMoney()
  if money == nil then raiseUnknown() end
  return money >= cost
end

-- Only the consumer knows all its eligibility rules.
defaults.QuestAvailable = raiseUnknown

-- Auras

---@param spellId integer
---@return boolean
function defaults.HasAura(spellId)
  local secrets = C_Secrets
  if secrets or issecretvalue or hasanysecretvalues then
    -- Individual spells can differ from the general rule. A restricted query
    -- can return nothing, which otherwise looks exactly like an absent aura.
    local hidden
    if secrets and secrets.ShouldSpellAuraBeSecret then
      hidden = secrets.ShouldSpellAuraBeSecret(spellId)
    elseif secrets and secrets.ShouldAurasBeSecret then
      hidden = secrets.ShouldAurasBeSecret()
    elseif InCombatLockdown then
      hidden = InCombatLockdown()
    end
    if isSecret(hidden) or hidden ~= false then raiseUnknown() end
  end

  if C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID then
    local aura = C_UnitAuras.GetPlayerAuraBySpellID(spellId)
    if isSecret(aura) then raiseUnknown() end
    return aura ~= nil
  end

  if not UnitAura then raiseUnknown() end
  for _, filter in ipairs({ "HELPFUL", "HARMFUL" }) do
    for index = 1, 255 do
      local id = select(10, UnitAura("player", index, filter))
      if isSecret(id) then raiseUnknown() end
      if id == nil then break end
      if id == spellId then return true end
    end
  end
  return false
end

-- Inventory, spells and achievements

---@param itemId ItemId
---@param count integer? Defaults to one.
---@param includeBank boolean
---@return boolean
local function hasItems(itemId, count, includeBank)
  local getCount = C_Item and C_Item.GetItemCount or GetItemCount
  if not getCount then raiseUnknown() end
  local owned = getCount(itemId, includeBank)
  if owned == nil then raiseUnknown() end
  return owned >= (count or 1)
end

---@param id ItemId
---@param count? integer
function defaults.HasItem(id, count) return hasItems(id, count, false) end

---@param id ItemId
---@param count? integer
function defaults.HasItemOrBank(id, count) return hasItems(id, count, true) end

---@param id ItemId
function defaults.HasItemEquipped(id)
  local equipped = C_Item and C_Item.IsEquippedItem or IsEquippedItem
  if not equipped then raiseUnknown() end
  return equipped(id)
end

---@param id integer Spell ID.
function defaults.KnowsSpell(id)
  local known = C_SpellBook and C_SpellBook.IsSpellKnown or IsPlayerSpell or IsSpellKnown
  if not known then raiseUnknown() end
  return known(id)
end

---@param id integer Achievement ID.
function defaults.HasAchievement(id)
  if not GetAchievementInfo then raiseUnknown() end
  local _, _, _, completed, _, _, _, _, flags, _, _, isGuild, wasEarnedByMe = GetAchievementInfo(id)

  -- On Mists another character can set completed. Prefer this character's
  -- explicit answer for personal achievements, including false.
  local accountWide = flags and ACHIEVEMENT_FLAGS_ACCOUNT and hasFlag(flags, ACHIEVEMENT_FLAGS_ACCOUNT)
  if not isGuild and not accountWide and wasEarnedByMe ~= nil then return wasEarnedByMe end

  -- Guild and account-wide achievements share completion. Older clients
  -- also expose only this result.
  if completed == nil then raiseUnknown() end
  ---@cast completed -nil
  return completed
end

-- Skills

-- GetProfessions can leave gaps between learned professions. It doesn't list
-- every skill, so a missing ID is inconclusive.
---@param skillId integer
---@param ... integer? Profession slots, including gaps.
---@return integer? rank
local function professionRank(skillId, ...)
  for i = 1, select("#", ...) do
    local index = select(i, ...)
    if index then
      local _, _, rank, _, _, _, id = GetProfessionInfo(index)
      if id == skillId then return rank end
    end
  end
end

---@param skillId integer
---@param minimum? integer Defaults to one.
---@return boolean
function defaults.HasSkill(skillId, minimum)
  local rank
  if C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID then
    local skill = C_SkillInfo.GetSkillLineInfoByID(skillId)
    if skill then rank = skill.rank end
  elseif GetProfessions and GetProfessionInfo then
    rank = professionRank(skillId, GetProfessions())
  end
  if rank == nil then raiseUnknown() end
  return rank >= (minimum or 1)
end

-- Reputation

-- Client reactions start at 1. Condition ranks run from 0 (Hated) to 7 (Exalted).
---@type integer[]
local RANK_THRESHOLDS = { -6000, -3000, 0, 3000, 9000, 21000, 42000 }

---@param factionId FactionId
---@return integer rank Zero (Hated) through seven (Exalted).
local function reputationRank(factionId)
  local reaction
  if C_Reputation and C_Reputation.GetFactionDataByID then
    local data = C_Reputation.GetFactionDataByID(factionId)
    reaction = data and data.reaction
  elseif GetFactionInfoByID then
    reaction = select(3, GetFactionInfoByID(factionId))
  else
    raiseUnknown()
  end
  if reaction ~= nil then return reaction - 1 end

  -- The faction lookup returned no standing. Use the race and class starting value.
  local value = LibQuestieDB.GetStartingReputation(factionId)
  local rank = 0
  for index, threshold in ipairs(RANK_THRESHOLDS) do
    if value >= threshold then rank = index end
  end
  return rank
end

---@param id FactionId
---@param minimum integer Inclusive rank.
function defaults.HasRep(id, minimum) return reputationRank(id) >= minimum end

---@param id FactionId
---@param maximum integer Inclusive rank.
function defaults.RepBelow(id, maximum) return reputationRank(id) <= maximum end

-- Character

---@param team "Alliance"|"Horde"|"Neutral"
function defaults.IsTeam(team)
  if not UnitFactionGroup then raiseUnknown() end
  local faction = UnitFactionGroup("player")
  if not faction then raiseUnknown() end
  return faction == team
end

---@param mask integer Zero allows all races.
function defaults.IsRace(mask)
  if mask == 0 then return true end
  if not UnitRace then raiseUnknown() end
  local id = select(3, UnitRace("player"))
  if isSecret(id) then raiseUnknown() end
  local flag = LibQuestieDB.Enum.raceMaskById[id]
  if not flag then raiseUnknown() end
  return hasFlag(mask, flag)
end

---@param mask integer Zero allows all classes.
function defaults.IsClass(mask)
  if mask == 0 then return true end
  if not UnitClass then raiseUnknown() end
  local id = select(3, UnitClass("player"))
  if isSecret(id) or not id then raiseUnknown() end
  return hasFlag(mask, 2 ^ (id - 1))
end

---@return integer level
local function playerLevel()
  if not UnitLevel then raiseUnknown() end
  local level = UnitLevel("player")
  if not level or level < 1 then raiseUnknown() end
  return level
end

---@param minimum integer
function defaults.IsLevel(minimum) return playerLevel() >= minimum end

---@param wanted integer
function defaults.IsLevelExact(wanted) return playerLevel() == wanted end

---@param maximum integer
function defaults.IsLevelBelow(maximum) return playerLevel() <= maximum end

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

-- Dynamic corrections can supply a scalar of the wrong type. Treating it as
-- a missing rule would let the quest pass. Report once per type instead.
---@param value any
local function checkExpressionType(value)
  if type(value) == "string" then return true end
  local message = "invalid quest condition, expected a string but got " .. type(value)
  report(message, message)
  return false
end

---@type table<string, QuestieDBParsedCondition|false> False caches an invalid expression.
local trees = {}

---@param expression any Checked on a cache miss before parsing.
---@return QuestieDBParsedCondition|false tree False when the expression is invalid.
local function treeOf(expression)
  local cached = trees[expression]
  if cached ~= nil then return cached end
  if not checkExpressionType(expression) then return false end

  local tree, problem = parse(expression)
  if not tree then
    report(expression, "invalid condition '" .. expression .. "': " .. problem)
  end
  cached = tree or false
  trees[expression] = cached
  return cached
end

--------------------------------------------------------------------------------------------
-- Per-caller environments
--------------------------------------------------------------------------------------------

---Resolve a function by name before Lua calls it. Both defaults and overrides
---must return a boolean or raise UNKNOWN, including inside composite checks.
---@param replacements? QuestieDBConditionFunctions
---@return QuestieDBConditionFunctions functions Private globals for Evaluate and Explain.
local function bindFunctions(replacements)
  ---@type QuestieDBConditionFunctions
  local base = {}
  for name, fn in pairs(defaults) do base[name] = fn end
  local functions = base
  if replacements then
    -- In Lua 5.1 a strong link back to the weak cache key would keep the
    -- whole caller alive. run holds the table while this environment is in use.
    local source = setmetatable({ overrides = replacements }, { __mode = "v" })
    functions = setmetatable({}, {
      ---@param _ table
      ---@param name string
      __index = function(_, name) return source.overrides[name] or base[name] end,
    })
  end

  -- Each composite stays one leaf in Journey. Its parts must still see
  -- the caller's overrides when the composite itself uses the default.
  ---@param id QuestId
  function base.QuestStarted(id)
    return functions.QuestInLog(id) or functions.QuestRewarded(id)
  end
  ---@param races integer
  ---@param classes integer
  function base.IsRaceClass(races, classes)
    return functions.IsRace(races) and functions.IsClass(classes)
  end
  return functions
end

-- Parsed trees are shared. A compiled function belongs to the environment
-- it was bound to, so switching callers never changes a running function.
---@class QuestieDBConditionContext
---@field functions QuestieDBConditionFunctions
---@field evaluators table<QuestieDBParsedCondition, QuestieDBConditionEvaluator>

---@type QuestieDBConditionContext
local defaultContext = { functions = bindFunctions(), evaluators = {} }
---@type table<QuestieDBConditionFunctions, QuestieDBConditionContext>
local contexts = setmetatable({}, { __mode = "k" })

for name in pairs(builder.vocabulary) do
  assert(defaultContext.functions[name], "QuestieDB: no condition implementation for " .. name)
end
for name in pairs(defaultContext.functions) do
  assert(builder.vocabulary[name], "QuestieDB: missing condition vocabulary entry for " .. name)
end

---The override table identifies the consumer. Validate it once. Level 4
---points past run and the public entry point to the caller.
---@param replacements QuestieDBConditionFunctions
---@return QuestieDBConditionContext
local function newContext(replacements)
  if type(replacements) ~= "table" then error("QuestieDB: replacements must be a table", 4) end
  for name, fn in pairs(replacements) do
    if not builder.vocabulary[name] then error("QuestieDB: '" .. tostring(name) .. "' is not a condition function", 4) end
    if type(fn) ~= "function" then error("QuestieDB: condition function " .. name .. " must be a function", 4) end
  end

  local context = { functions = bindFunctions(replacements), evaluators = {} }
  contexts[replacements] = context
  return context
end

--------------------------------------------------------------------------------------------
-- Evaluation and explanation
--------------------------------------------------------------------------------------------

---An unreadable input is expected. Only actual errors go to the client.
---@param where string
---@param reason any
local function reportFailure(where, reason)
  if isSecret(reason) or reason == UNKNOWN then return end
  -- A callback can throw a table whose __tostring also fails. Keep that
  -- second failure inside this read so Journey can finish the other leaves.
  local ok, message = pcall(tostring, reason)
  if not ok or isSecret(message) or type(message) ~= "string" then
    message = "unprintable callback error"
  end
  report(message, where .. " raised an error: " .. message)
end

---Keep lookup inside Journey's protected call. An override table can raise
---from its __index even before the condition function runs.
---@param node QuestieDBParsedCondition
---@param functions QuestieDBConditionFunctions
---@return boolean
local function readLeaf(node, functions)
  return functions[node.call](unpack(node.args, 1, node.n))
end

---Match the generated Lua when compilation fails. Stop at the first
---decisive child and let UNKNOWN escape to the same outer pcall.
---@param node QuestieDBParsedCondition
---@param functions QuestieDBConditionFunctions
---@return boolean
local function evaluateFallback(node, functions)
  if node.call then return readLeaf(node, functions) end
  if node.op == "not" then return not evaluateFallback(node.children[1], functions) end

  local decisive = node.op == "or" -- true for Any, false for All
  for _, child in ipairs(node.children) do
    if evaluateFallback(child, functions) == decisive then return decisive end
  end
  return not decisive
end

---Compile on the first Evaluate only. If a client compiler rejects a valid
---tree, remember the fallback so a quest scan never retries the same failure.
---@param tree QuestieDBParsedCondition
---@param context QuestieDBConditionContext
---@return QuestieDBConditionEvaluator
local function compileEvaluator(tree, context)
  local ok, evaluate, message = pcall(compileCondition, tree, context.functions)
  if not ok then message, evaluate = evaluate, nil end
  if not evaluate then
    message = tostring(message)
    report(message, "could not compile condition evaluator: " .. message)
    evaluate = function() return evaluateFallback(tree, context.functions) end
  end
  context.evaluators[tree] = evaluate
  return evaluate
end

---Journey needs every operand in source order. A failed read leaves that
---leaf unknown, so a later sibling can still explain the group's result.
---@param node QuestieDBParsedCondition
---@param functions QuestieDBConditionFunctions
---@return QuestieDBConditionNode explanation Fresh nodes and arguments owned by the caller.
local function explainTree(node, functions)
  if node.call then
    local leaf = { call = node.call, args = { unpack(node.args, 1, node.n) } }
    local ok, answer = pcall(readLeaf, node, functions)
    if ok then leaf.result = answer else reportFailure(node.call, answer) end
    return leaf
  end

  if node.op == "not" then
    local child = explainTree(node.children[1], functions)
    local result
    if child.result ~= nil then result = not child.result end
    return { op = "not", children = { child }, result = result }
  end

  -- A false child decides All, a true child decides Any. An unknown
  -- matters only if no child has decided the group.
  local decisive = node.op == "or"
  ---@type boolean?
  local result = not decisive
  ---@type QuestieDBConditionNode[]
  local children = {}
  for i, child in ipairs(node.children) do
    children[i] = explainTree(child, functions)
    local value = children[i].result
    if value == decisive then
      result = decisive
    elseif value == nil and result ~= decisive then
      result = nil
    end
  end
  return { op = node.op, children = children, result = result }
end

---@type table<QuestieDBParsedCondition, boolean> A QuestAvailable override may enter another expression.
local running = {}

---@param expression string?
---@param replacements QuestieDBConditionFunctions?
---@param explain boolean Omitted for evaluation. Pass true for a complete explanation.
---@return boolean|QuestieDBConditionNode|nil
---@overload fun(expression: string?, replacements: QuestieDBConditionFunctions?): boolean?
---@overload fun(expression: string?, replacements: QuestieDBConditionFunctions?, explain: true): QuestieDBConditionNode?
local function run(expression, replacements, explain)
  local context = defaultContext
  if replacements ~= nil then context = contexts[replacements] or newContext(replacements) end
  if expression == nil or expression == "" then
    if explain then return nil end
    return true
  end
  local tree = treeOf(expression)
  if not tree or running[tree] then return nil end

  running[tree] = true
  -- Always release the recursion guard, even if a caller's table raises on lookup.
  local ok, result
  if explain then
    ok, result = pcall(explainTree, tree, context.functions)
  else
    local evaluate = context.evaluators[tree] or compileEvaluator(tree, context)
    -- One protected call catches the first unknown or failed read.
    ok, result = pcall(evaluate)
  end
  running[tree] = nil
  if not ok then
    reportFailure(expression, result)
    return nil
  end
  return result
end

--------------------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------------------

-- Select the client API once, but check fresh inputs before comparing or
-- indexing them. IDs inside a parsed rule are already numeric literals.
local hasSecretInput = hasanysecretvalues
if not hasSecretInput and issecretvalue then
  local check = issecretvalue
  ---@param input QuestId|string|nil
  ---@param replacements? QuestieDBConditionFunctions
  hasSecretInput = function(input, replacements)
    return check(input) or check(replacements)
  end
end

---Read the current expression, treating a Correction's "" as a clear.
---Use EvaluateQuest for eligibility. Evaluate(Get(id)) would pass a secret ID.
---@param questId QuestId
---@return string? expression Nil for a secret ID, a missing or cleared rule, or a non-string field.
function Conditions.Get(questId)
  if hasSecretInput and hasSecretInput(questId) then return nil end
  local expression = LibQuestieDB.Quest.conditions(questId)
  if expression == nil or expression == "" or not checkExpressionType(expression) then return nil end
  return expression
end

---Compile once per expression and override table. Read current state on every call.
---An invalid override table raises on first use. Callbacks signal unknown with error(Conditions.UNKNOWN, 0).
---@param expression string?
---@param replacements? QuestieDBConditionFunctions Overrides for this call only.
---@return boolean? result True without a rule. Nil for invalid input or the first unknown or failed read reached.
function Conditions.Evaluate(expression, replacements)
  if hasSecretInput and hasSecretInput(expression, replacements) then return nil end
  return run(expression, replacements)
end

---Check only the quest's additional rule. Read the current field each time so
---a correction can add, clear or withdraw the rule between scans.
---@param questId QuestId
---@param replacements? QuestieDBConditionFunctions Overrides for this call only.
---@return boolean? result True without a rule. Nil for invalid input or the first unknown or failed read reached.
function Conditions.EvaluateQuest(questId, replacements)
  if hasSecretInput and hasSecretInput(questId, replacements) then return nil end
  -- A first-time caller still needs validation. Otherwise an absent or cleared
  -- field needs no evaluator, even if a previous correction supplied a rule.
  local expression = LibQuestieDB.Quest.conditions(questId)
  if (expression == nil or expression == "") and (replacements == nil or contexts[replacements]) then
    return true
  end
  return run(expression, replacements)
end

---Visit every operand, even after an unknown. A later operand can decide
---the group when Evaluate would have stopped. The caller owns the full tree.
---@param expression string?
---@param replacements? QuestieDBConditionFunctions Overrides for this call only.
---@return QuestieDBConditionNode? tree Nil without an expression, for invalid input or on recursive entry.
function Conditions.Explain(expression, replacements)
  if hasSecretInput and hasSecretInput(expression, replacements) then return nil end
  return run(expression, replacements, true)
end

---Explain the current rule for display, including every operand in source order.
---@param questId QuestId
---@param replacements? QuestieDBConditionFunctions Overrides for this call only.
---@return QuestieDBConditionNode? tree Nil without a readable rule or on recursive entry.
function Conditions.ExplainQuest(questId, replacements)
  if hasSecretInput and hasSecretInput(questId, replacements) then return nil end
  return run(LibQuestieDB.Quest.conditions(questId), replacements, true)
end

LibQuestieDB.Conditions = Conditions

return Conditions
