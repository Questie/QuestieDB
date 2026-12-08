-- src/corrections/conditionBuilder.lua
--
-- Builds Quest Condition expressions for Correction files (ADR 0017). Every call checks its
-- arguments, so a mistake fails the Correction file instead of evaluating wrongly.
--
--   local C = QuestieLoader:ImportModule("ConditionBuilder")
--   [questKeys.conditions] = C.All(C.IsTeam("Alliance"), C.Not(C.QuestRewarded(1518))),
--
-- The result is the string stored in the Quest `conditions` field. It mirrors the calls:
-- `All(IsTeam("Alliance"), Not(QuestRewarded(1518)))`. src/conditions.lua evaluates it.
-- Writing guide: src/corrections/HOW_TO_CONDITIONS.md.

local _, LibQuestieDB = ...

---@class ConditionBuilder
local builder = {}

local function isInteger(value)
  return type(value) == "number" and value % 1 == 0 and value > -math.huge and value < math.huge
end

-- Argument kinds. A kind ending in `?` is optional and may only be followed by optional ones.
local argumentChecks = {
  id = function(value) return isInteger(value) and value > 0 end,
  count = function(value) return isInteger(value) and value > 0 end,
  level = function(value) return isInteger(value) and value > 0 end,
  mask = function(value) return isInteger(value) and value >= 0 end,
  rank = function(value) return isInteger(value) and value >= 0 and value <= 7 end,
  team = function(value) return value == "Alliance" or value == "Horde" or value == "Neutral" end,
}

---Every condition function src/conditions.lua implements, with its argument kinds. The
---vocabulary is part of QuestieDB's contract: adding a name is additive, removing or renaming
---one is breaking. All, Any and Not combine conditions and are not in this list.
builder.vocabulary = {
  QuestRewarded = { "id" },
  QuestInLog = { "id" },
  QuestComplete = { "id" },
  -- In the log or turned in. cMaNGOS calls the opposite check QuestNone ("neither in the log
  -- nor turned in"); it is renamed and flipped here, so QuestNone(X) is Not(QuestStarted(X)).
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

---Reputation ranks for HasRep and RepBelow. Client reactions start at 1; these start at 0.
builder.standing = {
  HATED = 0, HOSTILE = 1, UNFRIENDLY = 2, NEUTRAL = 3,
  FRIENDLY = 4, HONORED = 5, REVERED = 6, EXALTED = 7,
}

---Check a call of a vocabulary function. src/conditions.lua uses the same check, so it accepts
---exactly the calls this builder writes.
---@param name string
---@param count integer Number of arguments passed, trailing nils included.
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

-- Every expression this builder returned. Operands must come from here, so a hand-written
-- string is rejected.
local built = {}

local function formatArgument(value)
  if type(value) == "string" then return '"' .. value .. '"' end
  -- %.0f keeps every digit of race masks above 32 bits; %d truncates them where C's long is
  -- 32 bits.
  return ("%.0f"):format(value)
end

-- Errors point at the Correction file's line: level 3 is the caller of the public function.
-- Public functions must call `fail` directly and must not reach it through a tail call, which
-- leaves a level without position in Lua 5.1.
local function fail(message)
  error("ConditionBuilder: " .. message, 3)
end

for name in pairs(builder.vocabulary) do
  builder[name] = function(...)
    local problem = builder.CheckCall(name, select("#", ...), ...)
    if problem then fail(problem) end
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

-- Lua refuses functions with about 250 operands in one call or about 100 levels of nesting.
-- These limits keep every expression the builder writes well inside both, so the generated
-- evaluator always compiles and Evaluate agrees with Explain.
local MAX_OPERANDS, MAX_DEPTH = 50, 20
builder.MAX_OPERANDS, builder.MAX_DEPTH = MAX_OPERANDS, MAX_DEPTH

---Deepest nesting of calls in an expression. src/conditions.lua applies the same limit.
local function depthOf(expression)
  local depth, deepest = 0, 0
  for character in expression:gmatch("[()]") do
    depth = depth + (character == "(" and 1 or -1)
    if depth > deepest then deepest = depth end
  end
  return deepest
end
builder.DepthOf = depthOf

---Join conditions under All, Any or Not. Returns the expression, or nil and a problem.
local function combine(name, minimum, maximum, ...)
  local count = select("#", ...)
  if count > MAX_OPERANDS then
    return nil, ("%s takes at most %d conditions, got %d; split it with nested All or Any"):format(name, MAX_OPERANDS, count)
  end
  if count < minimum or count > maximum then
    if minimum == maximum then return nil, ("%s takes exactly %d condition, got %d"):format(name, minimum, count) end
    return nil, ("%s needs at least %d conditions, got %d"):format(name, minimum, count)
  end
  local operands = {}
  for index = 1, count do
    local operand = (select(index, ...))
    if not built[operand] then
      return nil, ("%s operand %d was not made by ConditionBuilder: %s"):format(name, index, tostring(operand))
    end
    operands[index] = operand
  end
  local expression = name .. "(" .. table.concat(operands, ", ") .. ")"
  if depthOf(expression) > MAX_DEPTH then
    return nil, ("%s nests conditions more than %d levels deep"):format(name, MAX_DEPTH)
  end
  built[expression] = true
  return expression
end

---True when every condition is true.
function builder.All(...)
  local expression, problem = combine("All", 2, math.huge, ...)
  if not expression then fail(problem) end
  return expression
end

---True when at least one condition is true.
function builder.Any(...)
  local expression, problem = combine("Any", 2, math.huge, ...)
  if not expression then fail(problem) end
  return expression
end

---True when the condition is false.
function builder.Not(...)
  local expression, problem = combine("Not", 1, 1, ...)
  if not expression then fail(problem) end
  return expression
end

LibQuestieDB.ConditionBuilder = builder

return builder
