-- Quest Conditions for Correction files (ADR 0018).
--
--   local C = QuestieLoader:ImportModule("ConditionBuilder")
--   [questKeys.conditions] = C.All(C.IsTeam("Alliance"), C.Not(C.QuestRewarded(1518))),
--
-- This stores 'All(IsTeam("Alliance"), Not(QuestRewarded(1518)))' for src/conditions.lua.
-- See src/corrections/HOW_TO_CONDITIONS.md for authoring examples.

local _, LibQuestieDB = ...

---Build the conditions field while a Correction loads. Invalid arguments raise at the call site.
---Each call returns an expression string. Player state is read only during evaluation.
---@class ConditionBuilder
---@field QuestRewarded fun(questId: QuestId): string
---@field QuestInLog fun(questId: QuestId): string
---@field QuestComplete fun(questId: QuestId): string Active and ready to turn in.
---@field QuestStarted fun(questId: QuestId): string In the log or turned in.
---@field QuestAvailable fun(questId: QuestId): string Requires a consumer override.
---@field HasAura fun(spellId: integer): string
---@field HasItem fun(itemId: ItemId, count?: integer): string Bags only. Defaults to one.
---@field HasItemOrBank fun(itemId: ItemId, count?: integer): string Bags and bank. Defaults to one.
---@field HasItemEquipped fun(itemId: ItemId): string
---@field KnowsSpell fun(spellId: integer): string
---@field HasAchievement fun(achievementId: integer): string
---@field HasSkill fun(skillId: SkillId, minimum?: integer): string Defaults to rank one.
---@field HasRep fun(factionId: FactionId, minimum: ConditionStanding): string At least this standing.
---@field RepBelow fun(factionId: FactionId, maximum: ConditionStanding): string At most this standing, inclusive.
---@field IsTeam fun(team: "Alliance"|"Horde"|"Neutral"): string
---@field IsRace fun(mask: integer): string Zero allows every race.
---@field IsClass fun(mask: integer): string Zero allows every class.
---@field IsRaceClass fun(races: integer, classes: integer): string Both masks must match.
---@field IsLevel fun(minimum: integer): string
---@field IsLevelExact fun(level: integer): string
---@field IsLevelBelow fun(maximum: integer): string Includes the maximum level.
local builder = {}

builder.MAX_OPERANDS = 50 -- Arguments in one All or Any call.
builder.MAX_DEPTH = 20    -- Nested calls including the leaf.

---The builder and reader validate leaf calls against the same signatures.
---Only trailing arguments can be optional (?). Renaming a function breaks stored rules.
---@type table<string, string[]>
builder.vocabulary = {
  QuestRewarded = { "id" },
  QuestInLog = { "id" },
  QuestComplete = { "id" },
  -- The cMaNGOS check QuestNone(X) corresponds to Not(QuestStarted(X)).
  QuestStarted = { "id" },
  QuestAvailable = { "id" },
  HasAura = { "id" },
  HasItem = { "id", "count?" },
  HasItemOrBank = { "id", "count?" },
  HasItemEquipped = { "id" },
  KnowsSpell = { "id" },
  HasAchievement = { "id" },
  HasSkill = { "id", "level?" },
  HasRep = { "id", "rank" },
  RepBelow = { "id", "rank" },
  IsTeam = { "team" },
  IsRace = { "mask" },
  IsClass = { "mask" },
  IsRaceClass = { "mask", "mask" },
  IsLevel = { "level" },
  IsLevelExact = { "level" },
  IsLevelBelow = { "level" },
}

---Ranks for HasRep and RepBelow. Subtract one from a client reaction to get this rank.
---@enum ConditionStanding
builder.standing = {
  HATED = 0, HOSTILE = 1, UNFRIENDLY = 2, NEUTRAL = 3,
  FRIENDLY = 4, HONORED = 5, REVERED = 6, EXALTED = 7,
}

-- Validate arguments at authoring time and when parsing a stored rule.

---@param value any
local function isInteger(value)
  return type(value) == "number" and value % 1 == 0 and value > -math.huge and value < math.huge
end

---@param value any
local function isPositiveInteger(value)
  return isInteger(value) and value > 0
end

---@type table<string, fun(value: any): boolean>
local argumentChecks = {
  id = isPositiveInteger,
  count = isPositiveInteger,
  level = isPositiveInteger,
  ---@param value any
  mask = function(value) return isInteger(value) and value >= 0 end,
  ---@param value any
  rank = function(value) return isInteger(value) and value >= 0 and value <= 7 end,
  ---@param value any
  team = function(value) return value == "Alliance" or value == "Horde" or value == "Neutral" end,
}

---Return a diagnostic so the builder can raise at the author's line and the reader
---can report the same problem without interrupting a quest scan.
---@param name string
---@param count integer Number of arguments passed, trailing nils included.
---@param ... any Arguments to validate.
---@return string? problem Nil when the call is valid.
function builder.CheckCall(name, count, ...)
  local kinds = builder.vocabulary[name]
  if not kinds then return ("%s is not a condition function"):format(tostring(name)) end
  if count > #kinds then return ("%s takes at most %d arguments, got %d"):format(name, #kinds, count) end
  for index, kind in ipairs(kinds) do
    local value = (select(index, ...))
    local optional = kind:sub(-1) == "?"
    if value == nil and optional then
      -- Optional arguments are trailing, so nothing may follow an omitted one.
      if count > index then return ("%s argument %d is missing"):format(name, index) end
      break
    end
    if not argumentChecks[optional and kind:sub(1, -2) or kind](value) then
      return ("%s argument %d is not a valid %s: %s"):format(name, index, kind, tostring(value))
    end
  end
  return nil
end

---Apply the same arity limits before writing a group or building its tree.
---@param name "All"|"Any"|"Not"
---@param count integer
---@return string? problem Nil for a valid group size.
function builder.CheckGroup(name, count)
  if name == "Not" then
    if count ~= 1 then return ("Not takes exactly 1 condition, got %d"):format(count) end
  elseif count < 2 then
    return ("%s needs at least 2 conditions, got %d"):format(name, count)
  elseif count > builder.MAX_OPERANDS then
    return ("%s takes at most %d conditions, got %d. Split it with nested All or Any"):format(name, builder.MAX_OPERANDS, count)
  end
end

-- Write expression strings

-- Only accept operands matching a string this builder has already emitted.
---@type table<string, boolean>
local built = {}

---@param value number|string
local function formatArgument(value)
  if type(value) == "string" then return '"' .. value .. '"' end
  -- %d truncates Forever race masks on clients with a 32-bit long.
  return ("%.0f"):format(value)
end

-- Call fail directly from each generated builder. Level 3 then points to
-- the Correction line. A tail call loses that source location in Lua 5.1.
---@param message string
local function fail(message)
  error("ConditionBuilder: " .. message, 3)
end

for name in pairs(builder.vocabulary) do
  ---@param ... number|string|nil
  ---@return string expression
  builder[name] = function(...)
    local problem = builder.CheckCall(name, select("#", ...), ...)
    if problem then fail(problem) end
    ---@type string[]
    local formatted = {}
    for index = 1, select("#", ...) do
      local value = (select(index, ...))
      if value == nil then break end
      formatted[index] = formatArgument(value)
    end
    local expression = name .. "(" .. table.concat(formatted, ", ") .. ")"
    built[expression] = true
    return expression
  end
end

---Team names are the only string literals, so every parenthesis belongs to a call.
---@param expression string
---@return integer deepest A single leaf has depth one.
function builder.DepthOf(expression)
  local depth, deepest = 0, 0
  for character in expression:gmatch("[()]") do
    depth = depth + (character == "(" and 1 or -1)
    if depth > deepest then deepest = depth end
  end
  return deepest
end

---@param name "All"|"Any"|"Not"
---@return fun(...: string): string
local function groupBuilder(name)
  ---@param ... string Previously built expressions in evaluation order.
  ---@return string expression
  return function(...)
    local count = select("#", ...)
    local problem = builder.CheckGroup(name, count)
    if problem then fail(problem) end

    local operands = { ... }
    for index = 1, count do
      if not built[operands[index]] then
        fail(("%s operand %d was not made by ConditionBuilder: %s"):format(name, index, tostring(operands[index])))
      end
    end
    local expression = name .. "(" .. table.concat(operands, ", ") .. ")"
    if builder.DepthOf(expression) > builder.MAX_DEPTH then
      fail(("%s nests conditions more than %d levels deep"):format(name, builder.MAX_DEPTH))
    end

    -- Lua keeps earlier operands live while compiling later ones. Even within
    -- both limits, nested groups can exhaust its registers. Compile the same
    -- constructor call as the reader here, without running it.
    local _, message = loadstring("return " .. expression, "condition")
    if message then fail(message) end
    built[expression] = true
    return expression
  end
end

---Require every operand.
---@type fun(first: string, second: string, ...: string): string
builder.All = groupBuilder("All")
---Require at least one operand to pass.
---@type fun(first: string, second: string, ...: string): string
builder.Any = groupBuilder("Any")
---Negate one condition. An unknown stays unknown.
---@type fun(operand: string): string
builder.Not = groupBuilder("Not")

LibQuestieDB.ConditionBuilder = builder

return builder
