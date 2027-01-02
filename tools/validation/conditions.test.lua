-- Quest Conditions (ADR 0018). Test the compiler alone, then the API with
-- controlled client state, then the actual readers and shipped data.
---@alias ConditionCheck fun(condition: any, message: string)
---@alias ConditionEqual fun(actual: any, expected: any, message: string)

local enum = dofile("src/corrections/enum/constants.lua")

-- Each group starts with a level 30 player and its own error log. Only the
-- APIs installed here or by that group are visible to the evaluator.
local function newClient()
  local wow = {
    assert = assert, error = error, ipairs = ipairs, loadstring = loadstring, math = math,
    pairs = pairs, pcall = pcall, select = select, setfenv = setfenv, setmetatable = setmetatable,
    tostring = tostring, type = type, unpack = unpack,
    UnitLevel = function() return 30 end,
    ---@type string[]
    reports = {},
  }
  wow.geterrorhandler = function()
    ---@param message string
    return function(message) wow.reports[#wow.reports + 1] = message end
  end
  return wow
end

---A minimal provider with mutable quest rows and an optional compiler probe.
---@param wow table Simulated client globals.
---@param compiler? fun(tree: QuestieDBParsedCondition, environment: QuestieDBConditionFunctions): QuestieDBConditionEvaluator?, string?
---@return ConditionBuilder builder
---@return QuestieDBConditions api
---@return table<QuestId, string> rows Mutable fields for the next quest lookup.
local function loadProvider(wow, compiler)
  ---@type table<integer, string>
  local stored = {}
  local lib = {
    Quest = {
      ---@param questId integer
      conditions = function(questId) return stored[questId] end,
    },
    Enum = { raceMaskById = enum.raceMaskById },
    -- Starting values on either side of the Neutral to Friendly boundary.
    ---@param factionId integer
    GetStartingReputation = function(factionId)
      return ({ [2] = 0, [70] = -42000, [576] = -3500, [601] = 2999, [602] = 3000 })[factionId] or 0
    end,
  }
  assert(loadfile("src/corrections/conditionBuilder.lua"))("QuestieDB", lib)
  assert(loadfile("src/conditionGenerator.lua"))("QuestieDB", lib)
  if compiler then lib.__compileCondition = compiler end
  local loader = assert(loadfile("src/conditions.lua"))
  setfenv(loader, wow)("QuestieDB", lib)
  return lib.ConditionBuilder, lib.Conditions, stored
end

---The error a call raises, or nil when it succeeds. Callers must not tail-call the builder.
---@param fn fun()
---@return string? message
local function errorOf(fn)
  local ok, message = pcall(fn)
  if ok then return nil end
  return tostring(message)
end

---@param check ConditionCheck
---@param equal ConditionEqual
local function checkBuilderAndParser(check, equal)
  local wow = newClient()
  local C, api = loadProvider(wow)
  local Evaluate, Explain = api.Evaluate, api.Explain

  equal(C.All(C.IsTeam("Alliance"), C.Not(C.QuestRewarded(1518))), 'All(IsTeam("Alliance"), Not(QuestRewarded(1518)))',
    "the stored string mirrors the builder calls")
  equal(C.Any(C.HasItem(1, 10), C.HasRep(1, C.standing.HONORED), C.QuestStarted(2)),
    "Any(HasItem(1, 10), HasRep(1, 5), QuestStarted(2))", "optional arguments, ranks and composites are written as given")
  equal(C.IsRace(2 ^ 33 + 1), "IsRace(8589934593)", "race masks above 32 bits are written in full")

  -- Every rejection points at the Correction's line, here this file.
  for _, case in ipairs({
    { "an unknown team tag", function() local _ = { C.IsTeam("alliance") } end },
    { "too many arguments", function() local _ = { C.HasItem(1, 2, 3) } end },
    { "a missing argument", function() local _ = { C.QuestRewarded() } end },
    { "a fractional ID", function() local _ = { C.QuestInLog(1.5) } end },
    { "a rank above Exalted", function() local _ = { C.HasRep(1, 8) } end },
    { "a negative race mask", function() local _ = { C.IsRaceClass(-1, 1) } end },
    { "All with one condition", function() local _ = { C.All(C.IsLevel(1)) } end },
    { "Not with two conditions", function() local _ = { C.Not(C.IsLevel(1), C.IsLevel(2)) } end },
    { "a hand-written operand", function() local _ = { C.Any("IsLevel(77)", C.IsLevel(2)) } end },
    { "more than 50 operands", function()
      ---@type string[]
      local operands = {}
      for level = 1, 51 do operands[level] = C.IsLevel(level) end
      local _ = { C.Any(unpack(operands)) }
    end },
    { "nesting deeper than 20 levels", function()
      local expression = C.IsLevel(1)
      for _ = 1, 20 do expression = C.Not(expression) end
      local _ = { expression }
    end },
  }) do
    local message = errorOf(case[2]) or "no error"
    check(message:find("conditions%.test%.lua:%d+: ConditionBuilder: ") ~= nil,
      "the builder rejects " .. case[1] .. " at the caller's line (" .. message .. ")")
  end

  -- A malformed expression has no tree and no known answer.
  local invalid = {
    "42", "All(IsLevel(40), 1)", "IsLevel(40", "Undefined(1)", "IsLevel(40, 1)", 'IsTeam("alliance")', "All(IsLevel(40))",
    "IsLevel(40) and IsLevel(40)", "IsLevel(40), IsLevel(40)", 'IsTeam("Horde"):rep(2)', "IsLevel(4e1)",
    ("Not("):rep(20) .. "IsLevel(40)" .. (")"):rep(20), "Any(" .. ("IsLevel(40), "):rep(50) .. "IsLevel(40))",
  }
  for _, expression in ipairs(invalid) do
    equal(Evaluate(expression), nil, "invalid expression has no known result: " .. expression)
    equal(Explain(expression), nil, "invalid expression has no explanation: " .. expression)
  end
  equal(#wow.reports, #invalid, "each invalid expression is reported once across both operations")
  equal(Evaluate(""), true, "an empty expression clears the rule")
  equal(Explain(""), nil, "a cleared rule has no tree")

  -- The maximum depth and width can coexist in one expression.
  ---@type string[]
  local widest = {}
  for level = 1, 49 do widest[level] = C.IsLevel(40) end
  widest[50] = C.IsLevel(1)
  local largest = C.Any(unpack(widest))
  for _ = 1, 9 do largest = C.Not(C.Not(largest)) end
  equal({ Evaluate(largest), Explain(largest).result }, { true, true },
    "a wide group can sit inside the maximum nesting depth")

  -- Lua keeps earlier arguments live while compiling a nested call. The same
  -- five groups of 50 fit with the inner call first, but overflow with it last.
  ---@type string[]
  local operands = {}
  for i = 1, 50 do operands[i] = C.IsRace(0) end
  for _ = 1, 4 do operands[50] = C.All(unpack(operands)) end
  local message = errorOf(function() C.All(unpack(operands)) end) or "no error"
  check(message:find("conditions%.test%.lua:%d+: ConditionBuilder: ") ~= nil,
    "the builder rejects a rule the reader cannot compile at the correction line (" .. message .. ")")
  operands[1], operands[50] = operands[50], operands[1]
  local accepted = C.All(unpack(operands))
  equal(Evaluate(accepted), true, "moving the nested operand first leaves enough compiler registers")
  equal(#Explain(accepted).children[1].children, 50, "Journey can read the nested group the builder accepted")
end

-- Reject secret inputs before a quest lookup, cache access or evaluation.
---@param equal ConditionEqual
local function checkSecretInputs(equal)
  do
    local wow = newClient()
    local secretId, expression = 107, "IsLevel(17)"
    local overrides = { IsLevel = function() return true end }
    local hidden = true
    local reads, builds, probes = 0, 0, 0
    local compile = dofile("src/conditionGenerator.lua")
    ---@param value any
    local function secret(value)
      return hidden and (value == secretId or value == expression or value == overrides)
    end
    ---@param value any
    ---@param functions? QuestieDBConditionFunctions
    local function secretInputs(value, functions)
      probes = probes + 1
      return secret(value) or secret(functions)
    end
    wow.hasanysecretvalues = secretInputs
    wow.issecretvalue = secret
    ---@param root QuestieDBParsedCondition
    ---@param functions QuestieDBConditionFunctions
    local function countBuilds(root, functions)
      builds = builds + 1
      return compile(root, functions)
    end
    local _, api, rows = loadProvider(wow, countBuilds)
    setmetatable(rows, { __index = function() reads = reads + 1 end })
    equal(api.Get(secretId), nil, "a secret ID has no readable expression")
    equal(api.EvaluateQuest(secretId), nil, "a secret ID must not take the no-condition fast path")
    equal(api.ExplainQuest(secretId), nil, "a secret ID has no explanation")
    equal(api.Evaluate(expression), nil, "a secret expression stays unknown")
    equal(api.Explain(expression), nil, "a secret expression has no tree")
    equal(api.EvaluateQuest(1, overrides), nil, "a secret override table cannot be used as a cache key")
    equal(api.Explain("IsLevel(1)", overrides), nil, "a secret override table stops explanation")
    equal({ reads, builds, #wow.reports }, { 0, 0, 0 }, "secret inputs cause no lookup, compilation or diagnostic")

    hidden = false
    equal(api.EvaluateQuest(secretId), true, "the next call can see that the quest has no rule")
    equal(api.Evaluate(expression), true, "the next call can compile the now-readable expression")
    hidden = true
    equal(api.Evaluate(expression), nil, "a cached expression still needs a fresh input check")
    equal({ reads, builds }, { 1, 1 }, "only the readable calls reached the database and compiler")

    -- The same number can be a secret event argument and a plain literal in
    -- a stored condition. Only the former crosses the public API boundary.
    rows[2] = "QuestInLog(107)"
    probes = 0
    equal(api.EvaluateQuest(2, {
      ---@param id QuestId
      QuestInLog = function(id) return id == 107 end,
    }), true, "a trusted quest reference reaches its override")
    equal(probes, 1, "the native check covers both public arguments in one call")

    wow.hasanysecretvalues = nil
    local _, legacy = loadProvider(wow)
    equal(legacy.EvaluateQuest(secretId), nil, "issecretvalue alone protects a quest ID")
    equal(legacy.Evaluate(expression), nil, "issecretvalue alone protects a raw expression")
  end

  -- The evaluator probes the expression once. Stored IDs and ordinary
  -- client results inside it need no extra secrecy checks.
  do
    local wow = newClient()
    ---@type any[]
    local checked = {}
    ---@param value any
    wow.issecretvalue = function(value)
      if value ~= nil then checked[#checked + 1] = value end
      return false
    end
    wow.C_QuestLog = { IsOnQuest = function() return true end, ReadyForTurnIn = function() return true end }
    wow.C_Item = { GetItemCount = function() return 1 end }
    wow.C_SkillInfo = { GetSkillLineInfoByID = function() return { rank = 1 } end }
    wow.C_Reputation = { GetFactionDataByID = function() return { reaction = 6 } end }
    local _, api = loadProvider(wow)
    local rule = "All(QuestInLog(2), QuestComplete(2), HasItem(7), HasSkill(171), HasRep(1, 5), IsLevel(10))"
    equal(api.Evaluate(rule), true, "ordinary quest, item, skill, reputation and level reads work together")
    equal(checked, { rule }, "only the caller's expression is checked for secrecy")
  end
end

-- Parsed expressions are shared. Each caller has its own compiled functions.
---@param check ConditionCheck
---@param equal ConditionEqual
local function checkEvaluatorCache(check, equal)
  local wow = newClient()
  local compile = dofile("src/conditionGenerator.lua")
  local builds, runs = 0, 0
  ---@type { lastProgram?: QuestieDBConditionEvaluator, caller?: QuestieDBConditionFunctions }
  local observed = setmetatable({}, { __mode = "v" })
  ---@param root QuestieDBParsedCondition
  ---@param environment QuestieDBConditionFunctions
  local function countingCompiler(root, environment)
    builds = builds + 1
    local evaluate = assert(compile(root, environment))
    observed.lastProgram = evaluate
    ---@param ... any
    return function(...)
      runs = runs + 1
      return evaluate(...)
    end
  end
  local _, probe, probeRows = loadProvider(wow, countingCompiler)
  probeRows[2] = ""
  equal({ probe.EvaluateQuest(1), probe.EvaluateQuest(2) }, { true, true }, "absent and cleared rules pass")
  check(errorOf(function() probe.EvaluateQuest(1, { Typo = function() end }) end) ~= nil,
    "the empty quest path still validates the caller's overrides")
  probeRows[1], probeRows[2] = "IsLevel(30)", "IsLevel(30)"
  equal(probe.ExplainQuest(1).result, true, "an explanation can be requested before evaluation")
  equal({ builds, runs }, { 0, 0 }, "missing rules and explanations do not compile or run code")
  equal(probe.EvaluateQuest(1), true, "an absent quest can acquire a rule")
  local low = { IsLevel = function() return false end }
  local high = { IsLevel = function() return true end }
  equal(probe.EvaluateQuest(2, low), false, "a second caller can replace the same read")
  local environment = getfenv(observed.lastProgram)
  check(environment.IsLevel == low.IsLevel, "compiled Lua calls the override itself without a wrapper")
  equal(probe.Evaluate("IsLevel(30)"), true, "an override cannot leak into a later call")
  equal(probe.Explain("IsLevel(30)", low).result, false, "Explain sees the same override")
  equal(probe.Evaluate("IsLevel(30)", high), true, "a third caller gets an independent evaluator")
  equal(probe.EvaluateQuest(1, low), false, "switching back restores the original caller's behavior")
  equal({ builds, runs }, { 3, 5 }, "one build per environment across both APIs and both quest IDs")
  low.IsLevel = function() error(probe.UNKNOWN, 0) end
  check(environment.IsLevel == low.IsLevel, "cached code resolves a new function directly")
  equal(probe.Evaluate("IsLevel(30)", low), nil, "replacing a callback updates a cached function")
  equal(probe.ExplainQuest(2, low).result, nil, "the explanation sees the updated callback")
  low.IsLevel = nil
  equal(probe.EvaluateQuest(1, low), true, "removing a callback restores its default")
  equal(next(low), nil, "QuestieDB never adds keys to a caller's overrides")
  equal(getmetatable(low), nil, "QuestieDB never installs a metatable on the caller's table")
  equal({ builds, runs }, { 3, 7 }, "a function change needs no new compilation")
  probeRows[1] = "Not(IsLevel(30))"
  equal(probe.EvaluateQuest(1), false, "a replacement rule is compiled independently")
  probeRows[1] = ""
  equal(probe.EvaluateQuest(1), true, "clearing a rule immediately bypasses its compiled code")
  equal({ builds, runs }, { 4, 8 }, "clearing a rule does no evaluator work")

  -- Lua 5.1 weak keys alone cannot break a reference from a cached program
  -- back to its caller. Exercise a callback that captures its own table.
  local function temporaryConsumer()
    ---@type QuestieDBConditionFunctions
    local overrides = {}
    overrides.IsLevel = function() return overrides ~= nil end
    observed.caller = overrides
    equal(probe.Evaluate("IsLevel(30)", overrides), true, "a temporary caller can use the same expression")
  end
  temporaryConsumer()
  collectgarbage("collect")
  collectgarbage("collect")
  equal(observed.caller, nil, "the evaluator cache does not retain a discarded caller")
  equal(observed.lastProgram, nil, "a discarded caller's compiled program is collectable too")
  equal(probe.Evaluate("IsLevel(30)", high), true, "a live caller keeps its evaluator")
  equal(builds, 5, "collection does not cause a live caller to recompile")
  equal(probe.Evaluate("All(IsLevel(1), QuestRewarded(2))", {
    IsLevel = function()
      collectgarbage("collect")
      return true
    end,
    QuestRewarded = function() return true end,
  }), true, "an inline override table stays alive until the last read")
end

---@param equal ConditionEqual
local function checkCompilerFallbackAndTruthTables(equal)
  local wow = newClient()
  local C, Conditions = loadProvider(wow)
  local UNKNOWN = Conditions.UNKNOWN
  local attempts = 0
  local _, fallback = loadProvider(wow, function()
    attempts = attempts + 1
    return nil, "compiler refused the program"
  end)
  equal(fallback.Evaluate("Not(IsLevel(30))"), false, "a rejected program falls back to the tree")
  equal(fallback.Evaluate("Not(IsLevel(30))", { IsLevel = function() error(fallback.UNKNOWN, 0) end }), nil,
    "the fallback uses fresh overrides and preserves unknown")
  equal(fallback.Evaluate("Not(IsLevel(30))"), false, "a repeated call uses its cached fallback")
  equal({ attempts, #wow.reports }, { 2, 1 }, "one compiler attempt per environment, one report for the same error")
  local fallbackReads = 0
  local fallbackOverrides = {
    HasSkill = function() error("skill read failed", 0) end,
    IsLevel = function()
      fallbackReads = fallbackReads + 1
      return false
    end,
  }
  equal(fallback.Evaluate("All(HasSkill(171), IsLevel(30))", fallbackOverrides), nil,
    "the fallback also aborts on a thrown read")
  equal(fallbackReads, 0, "the fallback stops before the next check")
  fallbackOverrides.HasSkill = function() error(fallback.UNKNOWN, 0) end
  equal(fallback.Evaluate("All(HasSkill(171), IsLevel(30))", fallbackOverrides), nil,
    "the fallback stops on a signalled unknown just like compiled Lua")
  equal(fallbackReads, 0, "the fallback never evaluates past unknown")

  equal(fallback.Evaluate("Not(Any(All(IsLevel(30), HasSkill(171)), IsLevel(31)))", fallbackOverrides), true,
    "a decisive false skips the unknown inside All and preserves the enclosing Any and Not")
  equal(fallbackReads, 2, "the fallback reads both level checks exactly once")

  -- Independent truth tables. The explicit marker lets us include unknowns in ipairs.
  local values = { true, false, UNKNOWN }
  ---@param api QuestieDBConditions Each loaded provider has its own UNKNOWN object.
  local function inputsFor(api)
    return {
      ---@param index integer
      IsLevel = function(index)
        if values[index] == UNKNOWN then error(api.UNKNOWN, 0) end
        return values[index]
      end,
    }
  end
  local inputs, fallbackInputs = inputsFor(Conditions), inputsFor(fallback)
  ---@param expression string
  ---@param first integer Index of the first input in values.
  ---@param expected boolean|QuestieDBConditionUnknown Answer with all inputs visible to the walker.
  local function expect(expression, first, expected)
    if expected == UNKNOWN then expected = nil end
    local evaluated = expected
    if values[first] == UNKNOWN then evaluated = nil end
    equal(Conditions.Evaluate(expression, inputs), evaluated, expression .. " evaluates")
    equal(fallback.Evaluate(expression, fallbackInputs), evaluated, expression .. " evaluates without a compiler")
    equal(Conditions.Explain(expression, inputs).result, expected, expression .. " explains")
  end
  local all = { { true, false, UNKNOWN }, { false, false, false }, { UNKNOWN, false, UNKNOWN } }
  local any = { { true, true, true }, { true, false, UNKNOWN }, { true, UNKNOWN, UNKNOWN } }
  for i, negated in ipairs({ false, true, UNKNOWN }) do
    expect(C.Not(C.IsLevel(i)), i, negated)
    for j = 1, 3 do
      expect(C.All(C.IsLevel(i), C.IsLevel(j)), i, all[i][j])
      expect(C.Any(C.IsLevel(i), C.IsLevel(j)), i, any[i][j])
    end
  end
end

---@param equal ConditionEqual
local function checkClientDefaults(equal)
  local wow = newClient()
  local C, api = loadProvider(wow)
  local Evaluate, Explain = api.Evaluate, api.Explain

  -- Both quest log APIs put quest 2 at index 4 and quest 3 at index 5.
  ---@param questId QuestId
  local function logIndex(questId) return ({ [2] = 4, [3] = 5 })[questId] end
  wow.C_QuestLog = {
    ---@param questId QuestId
    IsQuestFlaggedCompleted = function(questId) return questId == 1 end,
    GetLogIndexForQuestID = logIndex,
    ---@param questId QuestId
    ReadyForTurnIn = function(questId) return questId == 3 end,
  }
  equal(Evaluate("All(QuestRewarded(1), Not(QuestRewarded(2)))"), true, "QuestRewarded reads completed quests")
  equal(Evaluate("All(QuestInLog(2), Not(QuestInLog(1)))"), true, "QuestInLog reads the quest log")
  equal(Evaluate("All(QuestComplete(3), Not(QuestComplete(2)))"), true, "QuestComplete needs the quest ready to turn in")
  equal({ Evaluate("QuestStarted(1)"), Evaluate("QuestStarted(2)"), Evaluate("QuestStarted(9)") }, { true, true, false },
    "QuestStarted holds for a quest turned in or in the log, not for one that is neither")
  wow.C_QuestLog = {
    ---@param id QuestId
    IsOnQuest = function(id) return id == 2 end,
  }
  equal(Evaluate("All(QuestInLog(2), Not(QuestInLog(1)))"), true, "membership can be read without a log index")
  wow.C_QuestLog = nil
  equal(Evaluate("Not(QuestInLog(1))"), nil, "absence of the quest log API is unknown, even when negated")
  wow.GetQuestLogIndexByID = logIndex
  ---@param index integer
  wow.GetQuestLogTitle = function(index) return "Title", 1, 0, false, false, index == 5 and 1 or -1 end
  equal(Evaluate("All(QuestComplete(3), Not(QuestComplete(2)))"), true, "a legacy failed quest (-1) is not complete")

  ---@param index integer
  wow.GetQuestLogTitle = function(index) return "Title", 1, 0, false, false, nil, nil, nil, index == 5 end
  wow.GetNumQuestLeaderBoards = function() return 0 end
  wow.GetQuestLogRequiredMoney = function() return 100 end
  wow.GetMoney = function() return 99 end
  equal(Evaluate("QuestComplete(2)"), false, "an objective-free quest still needs its required money")
  wow.GetMoney = function() return 100 end
  equal(Evaluate("QuestComplete(2)"), true, "a legacy turn-in with no objectives can be ready without a completion flag")
  equal(Evaluate("QuestComplete(3)"), false, "an event can still be pending without objectives")

  -- Character. Skyborne race IDs 95 and 96 sit on bits 32 and 33.
  wow.UnitFactionGroup = function() return "Horde", "Horde" end
  wow.UnitRace = function() return "Skyborne", "Skyborne", 96 end
  wow.UnitClass = function() return "Paladin", "PALADIN", 2 end
  equal(Evaluate('All(IsTeam("Horde"), Not(IsTeam("Alliance")))'), true, "IsTeam compares the faction tag")
  equal(Evaluate("All(IsRace(8589934592), Not(IsRace(4294967296)), IsRace(0))"), true,
    "IsRace tests bit 33 for race 96 and matches everyone with 0")
  equal(Evaluate("All(IsClass(2), Not(IsClass(1)))"), true, "class 2 is bit 2")
  equal({ Evaluate("IsRaceClass(8589934592, 2)"), Evaluate("IsRaceClass(8589934592, 1)") }, { true, false },
    "IsRaceClass needs both race and class")
  equal(Evaluate("All(IsLevel(30), IsLevelExact(30), IsLevelBelow(30), Not(IsLevel(31)))"), true,
    "level bounds are inclusive")
  local foreverRaces = enum.byExpansion.Forever.raceKeys
  for raceId, expected in pairs({ [95] = { true, false }, [96] = { false, true } }) do
    wow.UnitRace = function() return "Skyborne", "Skyborne", raceId end
    equal({ Evaluate(C.IsRace(foreverRaces.ALL_ALLIANCE)), Evaluate(C.IsRace(foreverRaces.ALL_HORDE)) }, expected,
      "Skyborne race " .. raceId .. " is in exactly its own faction's Forever mask")
  end
  equal(Explain(C.IsRace(foreverRaces.ALL_HORDE)).args, { foreverRaces.ALL_HORDE }, "large masks parse back exactly")

  -- Items and spells, through the modern and the legacy APIs.
  ---@param itemId ItemId
  ---@param includeBank boolean
  wow.GetItemCount = function(itemId, includeBank) return itemId == 7 and (includeBank and 12 or 9) or 0 end
  ---@param itemId ItemId
  wow.IsEquippedItem = function(itemId) return itemId == 8 end
  equal(Evaluate("All(HasItem(7, 9), Not(HasItem(7, 10)), HasItem(7))"), true, "HasItem counts the bags only")
  equal(Evaluate("All(HasItemOrBank(7, 12), Not(HasItemOrBank(7, 13)))"), true, "HasItemOrBank also counts the bank")
  equal(Evaluate("All(HasItemEquipped(8), Not(HasItemEquipped(7)))"), true, "HasItemEquipped reads equipped items")
  wow.C_Item = { GetItemCount = function() return nil end }
  equal(Evaluate("Not(HasItem(7))"), nil, "a missing count cannot fall through to the legacy API")
  wow.C_Item = nil

  ---@param spellId integer
  wow.IsPlayerSpell = function(spellId) return spellId == 20 end
  wow.IsSpellKnown = function() return false end
  equal(Evaluate("All(KnowsSpell(20), Not(KnowsSpell(21)))"), true,
    "legacy clients ask IsPlayerSpell, which also knows profession spells")
  wow.C_SpellBook = {
    ---@param spellId integer
    IsSpellKnown = function(spellId) return spellId == 21 end,
  }
  equal(Evaluate("All(KnowsSpell(21), Not(KnowsSpell(20)))"), true, "C_SpellBook.IsSpellKnown answers where it exists")

  ---@param achievementId integer
  wow.GetAchievementInfo = function(achievementId) return achievementId, "Name", 10, achievementId == 1 end
  equal(Evaluate("All(HasAchievement(1), Not(HasAchievement(2)))"), true, "older clients only report completion")

  -- On Mists, a different character can make completed true while wasEarnedByMe is false.
  wow.ACHIEVEMENT_FLAGS_ACCOUNT = 0x20000
  ---@param id integer
  wow.GetAchievementInfo = function(id)
    if id == 10 then return nil end
    local flags = id == 9 and (wow.ACHIEVEMENT_FLAGS_ACCOUNT + 1) or 1
    local isGuild, wasEarnedByMe = id == 8, id == 7
    return id, "Name", 10, true, nil, nil, nil, nil, flags, nil, nil, isGuild, wasEarnedByMe
  end
  equal(Evaluate("HasAchievement(6)"), false, "another character's personal achievement does not count")
  equal(Explain("Not(HasAchievement(6))").result, true, "Journey preserves an explicit personal false under Not")
  equal(Evaluate("HasAchievement(7)"), true, "the current character earned the achievement")
  equal(Evaluate("HasAchievement(8)"), true, "guild achievements use shared completion")
  equal(Evaluate("HasAchievement(9)"), true, "account-wide completion counts even with other flags set")
  equal(Evaluate("Not(HasAchievement(10))"), nil, "missing achievement data stays unknown")
  wow.GetAchievementInfo = nil
  equal(Evaluate("HasAchievement(2)"), nil, "the achievement API is unavailable")

  -- Skill APIs can expose a rank directly or through sparse profession slots.
  equal(Evaluate("Not(HasSkill(171))"), nil, "no skill ID API means unknown")
  wow.C_SkillInfo = {
    ---@param id SkillId
    GetSkillLineInfoByID = function(id)
      if id == 171 then return { rank = 149 } end
    end,
  }
  equal(Evaluate("All(HasSkill(171), HasSkill(171, 149), Not(HasSkill(171, 150)))"), true,
    "skill ranks are inclusive and default to one")
  equal(Evaluate("HasSkill(171)", { HasSkill = function() return false end }), false,
    "the consumer can reject a skill even when the client reports it")
  wow.C_SkillInfo = nil
  wow.GetProfessions = function() return nil, 2, nil, 7 end
  ---@param index integer
  wow.GetProfessionInfo = function(index)
    return "Profession", nil, 100, 150, 0, 0, index == 7 and 171 or 333
  end
  equal(Evaluate("All(HasSkill(171, 100), Not(HasSkill(333, 101)))"), true,
    "profession slots can have holes and use the seventh result for the skill ID")
  equal(Evaluate("HasSkill(999)"), nil, "the profession list cannot answer for an arbitrary skill")

  -- Client reactions start at 1 and condition ranks at 0.
  ---@param factionId FactionId
  wow.GetFactionInfoByID = function(factionId) if factionId == 1 then return "Faction", "", 6 end end
  equal(Evaluate("All(HasRep(1, 5), Not(HasRep(1, 6)), RepBelow(1, 5))"), true, "reaction 6 is Honored (rank 5)")
  equal({ Evaluate("All(HasRep(2, 3), RepBelow(2, 3))"), Evaluate("RepBelow(70, 0)"),
    Evaluate("All(HasRep(576, 1), RepBelow(576, 1))") }, { true, true, true },
    "an unmet faction's rank comes from its starting reputation: 0 Neutral, -42000 Hated, -3500 Hostile")
  equal({ Evaluate("RepBelow(601, 3)"), Evaluate("HasRep(602, 4)") }, { true, true },
    "2999 is still Neutral and 3000 is Friendly")
  wow.C_Reputation = {
    ---@param factionId FactionId
    GetFactionDataByID = function(factionId) return { reaction = factionId == 1 and 8 or 1 } end,
  }
  equal(Evaluate("All(HasRep(1, 7), RepBelow(3, 0))"), true, "C_Reputation's reaction is read the same way")

  wow.C_Reputation = { GetFactionDataByID = function() return nil end }
  equal(Evaluate("RepBelow(576, 1)"), true, "a missing modern standing still uses starting reputation")
  wow.C_Reputation = nil

  -- Player identity and aura restrictions
  wow.reports = {}
  ---@param value any
  local function taggedSecret(value) return value == "secret" end
  wow.issecretvalue = taggedSecret
  wow.UnitRace = function() return "Race", "Race", "secret" end
  wow.UnitClass = function() return "Class", "Class", "secret" end
  equal(Evaluate("Not(IsRace(1))"), nil, "a hidden race ID never becomes a mask lookup")
  equal(Evaluate("Not(IsClass(1))"), nil, "a hidden class ID never enters bit arithmetic")
  equal(#wow.reports, 0, "identity restrictions are silent")
  wow.InCombatLockdown = function() return false end
  wow.C_UnitAuras = { GetPlayerAuraBySpellID = function() return "secret" end }
  equal(Evaluate("HasAura(30)"), nil, "a secret aura lookup is not proof of an aura")

  -- An absent aura and a restricted aura can both give an empty client response.
  wow.C_UnitAuras = {
    ---@param spellId integer
    GetPlayerAuraBySpellID = function(spellId) if spellId == 30 then return {} end end,
  }
  equal(Evaluate("All(HasAura(30), Not(HasAura(31)))"), true, "HasAura reads the player's auras")
  wow.C_Secrets = { ShouldAurasBeSecret = function() return true end }
  equal(Evaluate("HasAura(30)"), nil, "hidden auras are unknown")
  wow.C_Secrets = {
    ShouldAurasBeSecret = function() return false end,
    ---@param id integer
    ShouldSpellAuraBeSecret = function(id) return id == 31 end,
  }
  equal(Evaluate("Not(HasAura(31))"), nil, "a restricted spell with no visible aura must not count as absent")
  equal(Evaluate("HasAura(30)"), true, "an individually readable aura remains usable")
  wow.C_Secrets.ShouldAurasBeSecret = function() return true end
  equal(Evaluate("HasAura(30)"), true, "a spell-specific answer takes precedence over the general restriction")
  wow.C_Secrets.ShouldSpellAuraBeSecret = function() return nil end
  equal(Evaluate("HasAura(30)"), nil, "no answer from the restriction check leaves the aura unknown")
  do
    local probes, queries = 0, 0
    local restricted = true
    wow.InCombatLockdown = function() return true end
    ---@param spellId integer
    wow.C_Secrets.ShouldSpellAuraBeSecret = function(spellId)
      probes = probes + 1
      return spellId == 30 and restricted
    end
    wow.C_UnitAuras.GetPlayerAuraBySpellID = function()
      queries = queries + 1
      return {}
    end
    local rule = "Any(QuestRewarded(456), HasAura(30))"
    local rewarded = { QuestRewarded = function() return true end }
    equal(Evaluate(rule, rewarded), true, "combat does not block a known reward")
    equal({ probes, queries }, { 0, 0 }, "short-circuiting skips even the aura restriction query")
    equal(Explain(rule, rewarded).children[2].result, nil, "Journey marks a restricted aura unknown")
    equal(Evaluate("Not(HasAura(30))"), nil, "a hidden aura is not absent")
    restricted = "secret"
    equal(Evaluate("HasAura(30)"), nil, "an unreadable restriction answer stops the query")
    equal({ probes, queries }, { 3, 0 }, "restricted and uncertain spells never reach the aura API")
    restricted = false
    equal(Evaluate("HasAura(30)"), true, "the same spell can become readable during combat")
    restricted = true
    equal(Evaluate("HasAura(30)"), nil, "the previous permission is not cached")
    equal({ probes, queries }, { 5, 1 }, "only the readable call queried the aura")
  end
  wow.C_Secrets = {}
  wow.InCombatLockdown = function() return true end
  equal(Evaluate("HasAura(30)"), nil, "without ShouldAurasBeSecret, auras are hidden in combat")
  wow.C_Secrets = nil
  equal(Evaluate("Not(HasAura(30))"), nil, "a secret-capable client missing C_Secrets still guards combat reads")
  wow.InCombatLockdown = function() return false end
  equal(Evaluate("HasAura(30)"), true, "and readable out of combat")
  wow.C_UnitAuras = nil
  ---@param _ string
  ---@param index integer
  ---@param filter "HELPFUL"|"HARMFUL"
  wow.UnitAura = function(_, index, filter)
    if filter == "HARMFUL" and index == 1 then return nil, nil, nil, nil, nil, nil, nil, nil, nil, 40 end
  end
  equal(Evaluate("All(HasAura(40), Not(HasAura(41)))"), true, "the legacy aura list includes debuffs")
  ---@param _ string
  ---@param index integer
  wow.UnitAura = function(_, index)
    if index == 1 then return nil, nil, nil, nil, nil, nil, nil, nil, nil, "secret" end
  end
  equal(Evaluate("HasAura(40)"), nil, "a secret spell ID in the legacy aura list is unknown")
  wow.UnitAura = nil
  wow.issecretvalue = nil
end

---@param equal ConditionEqual
local function checkExplanations(equal)
  local wow = newClient()
  local _, api = loadProvider(wow)
  local Evaluate, Explain = api.Evaluate, api.Explain

  wow.C_Secrets = { ShouldAurasBeSecret = function() return true end }
  equal(Evaluate("All(IsLevel(31), HasAura(1))"), false, "false skips a hidden aura")
  equal(Evaluate("All(HasAura(1), IsLevel(31))"), nil, "a hidden aura reached first stops All")
  equal(Evaluate("Any(IsLevel(30), HasAura(1))"), true, "true skips a hidden aura")
  equal(Evaluate("Any(HasAura(1), IsLevel(30))"), nil, "a hidden aura reached first stops Any")
  equal(Evaluate("Not(HasAura(1))"), nil, "Not cannot turn an unknown into true")
  local rewardReads = 0
  local reward = { QuestRewarded = function()
    rewardReads = rewardReads + 1
    return true
  end }
  equal(Evaluate("Any(HasAura(1), QuestRewarded(2))", reward), nil, "an unknown aborts the compiled expression")
  equal(rewardReads, 0, "no later function runs after an unknown")
  equal(Explain("Any(HasAura(1), QuestRewarded(2))", reward).result, true, "Journey sees the later reward")
  equal(rewardReads, 1, "the explanation reads the later quest once")
  equal(Explain("All(HasAura(1), IsLevel(31))").result, false, "Journey can still find the blocking requirement")
  equal(Explain("Any(HasAura(1), IsLevel(30))").result, true, "Journey can still find the met alternative")
  equal(#wow.reports, 0, "expected unknowns do not report script errors")

  equal(Explain("All(IsLevel(31), Not(Any(HasAura(1), IsLevel(30))))"), {
    op = "and", result = false, children = {
      { call = "IsLevel", args = { 31 }, result = false },
      { op = "not", result = false, children = {
        { op = "or", result = true, children = {
          { call = "HasAura", args = { 1 } },
          { call = "IsLevel", args = { 30 }, result = true },
        } },
      } },
    },
  }, "Explain evaluates every leaf, including those Evaluate skips, and leaves unknown results nil")

  -- A decisive child short-circuits Evaluate. Journey still needs all three
  -- leaves, in order, even when a client read fails.
  wow.reports = {}
  ---@type integer[]
  local visited = {}
  local reads = {
    ---@param id integer
    IsLevel = function(id)
      visited[#visited + 1] = id
      if id == 3 then error("broken replacement", 0) end
      return id == 1
    end,
  }
  local expression = "All(IsLevel(2), Not(Any(IsLevel(1), IsLevel(3))))"
  equal(Evaluate(expression, reads), false, "the first child decides the group")
  equal(visited, { 2 }, "Evaluate skips every later leaf")
  visited = {}
  local tree = Explain(expression, reads)
  equal(visited, { 2, 1, 3 }, "Explain visits each leaf once in source order")
  equal(tree, {
    op = "and", result = false, children = {
      { call = "IsLevel", args = { 2 }, result = false },
      { op = "not", result = false, children = {
        { op = "or", result = true, children = {
          { call = "IsLevel", args = { 1 }, result = true },
          { call = "IsLevel", args = { 3 } },
        } },
      } },
    },
  }, "nested explanations preserve false, true and unknown, including a failed read")
  tree.children[1].args[1], tree.children[2] = 1, nil
  local again = Explain(expression, reads)
  equal({ again.result, again.children[1].args[1], #again.children }, { false, 2, 2 }, "the caller owns every part of a tree")
  -- Evaluate stops on errors and unknowns. Explain always visits both.
  visited = {}
  equal(Evaluate("All(IsLevel(3), IsLevel(2))", reads), nil, "a thrown check aborts evaluation")
  equal(visited, { 3 }, "Evaluate never retries the failed expression or reads later siblings")
  visited = {}
  equal(Explain("All(IsLevel(3), IsLevel(2))", reads).result, false, "Explain can still find the blocking requirement")
  equal(visited, { 3, 2 }, "Explain isolates each failure")
  equal(Evaluate("Any(IsLevel(3), IsLevel(1))", reads), nil, "a later true cannot rescue a thrown check")
  equal(Evaluate("Any(IsLevel(1), IsLevel(3))", reads), true, "an earlier true skips the throwing check")
  equal(Explain("Any(IsLevel(3), IsLevel(1))", reads).result, true, "Explain can still find a met alternative")
  equal(Evaluate("Not(IsLevel(3))", reads), nil, "a failed read remains unknown under Not")
  equal(#wow.reports, 1, "one error used by many conditions is reported once")
  equal(Evaluate("Not(IsLevel(3))", { IsLevel = function() return false end }), true,
    "the same compiled expression can recover after a thrown read")
  local broken = setmetatable({ QuestInLog = function() return false end }, {
    __index = function() error("lookup failed", 0) end,
  })
  equal(Evaluate("IsLevel(1)", broken), nil, "a failing lookup leaves the answer unknown")
  equal(Evaluate("IsLevel(1)"), true, "failed lookup releases the recursion guard")
  equal(Explain("All(IsLevel(1), QuestInLog(2))", broken), {
    op = "and", result = false, children = {
      { call = "IsLevel", args = { 1 } },
      { call = "QuestInLog", args = { 2 }, result = false },
    },
  }, "a failed override lookup leaves the other requirements visible")

  -- Even formatting an error can run addon code. Neither a second error nor
  -- a non-string result may interrupt the quest scan or the rest of the tree.
  wow.reports = {}
  for _, formatError in ipairs({ function() error("oops") end, function() return {} end }) do
    local reason = setmetatable({}, { __tostring = formatError })
    local overrides = { IsLevel = function() error(reason, 0) end }
    local ok, answer = pcall(Evaluate, "IsLevel(1)", overrides)
    equal({ ok, answer }, { true, nil }, "an unprintable callback error leaves evaluation unknown")
    equal(Explain("Any(IsLevel(1), IsRace(0))", overrides), {
      op = "or", result = true, children = {
        { call = "IsLevel", args = { 1 } },
        { call = "IsRace", args = { 0 }, result = true },
      },
    }, "Journey keeps the failed leaf and evaluates its sibling")
  end
  equal(#wow.reports, 1, "unprintable errors share one fallback diagnostic")
end

---@param check ConditionCheck
---@param equal ConditionEqual
local function checkOverrides(check, equal)
  local wow = newClient()
  local _, Conditions, stored = loadProvider(wow)
  local Evaluate, Explain = Conditions.Evaluate, Conditions.Explain
  local function unknown() error(Conditions.UNKNOWN, 0) end

  equal(Evaluate("All(QuestAvailable(4), Not(QuestAvailable(5)))", {
    ---@param id QuestId
    QuestAvailable = function(id) return id ~= 5 end,
  }), true, "a caller can supply its own availability rules")
  equal(Evaluate("Not(QuestAvailable(5))"), nil, "without a caller's rules even negated availability is unknown")
  equal(Evaluate("Not(IsLevel(1))", { IsLevel = unknown }), nil, "an explicit unknown survives negation")
  equal(Explain("IsLevel(1)", { IsLevel = unknown }), { call = "IsLevel", args = { 1 } },
    "an explicit unknown preserves the leaf for Journey")
  equal(#wow.reports, 0, "an override can signal unknown silently")
  local unavailable = { HasAura = unknown }
  equal(Evaluate("Any(HasAura(1), IsLevel(30))", unavailable), nil, "an explicit unknown stops before a later true")
  equal(Explain("Any(HasAura(1), IsLevel(30))", unavailable).result, true, "Journey can still explain the met alternative")
  equal(Evaluate("QuestStarted(1)", { QuestRewarded = function() return false end, QuestInLog = function() return false end }),
    false, "composite functions follow the replacements")
  local composite = {
    QuestInLog = unknown,
    ---@param id QuestId
    QuestRewarded = function(id) return id == 2 end,
  }
  equal(Evaluate("QuestStarted(1)", composite), nil, "unknown membership leaves an unrewarded quest undecided")
  equal(Evaluate("QuestStarted(2)", composite), nil, "unknown membership stops the composite before its reward check")
  equal(Explain("QuestStarted(2)", composite), { call = "QuestStarted", args = { 2 } },
    "a composite keeps its authored name and arguments for Journey")
  equal(Evaluate("QuestStarted(2)", { QuestStarted = function() return false end, QuestInLog = function() return true end }),
    false, "a direct override wins over the composite default")
  equal(Explain("IsRaceClass(1, 1)", { IsRace = unknown, IsClass = function() return true end }).result,
    nil, "a composite that reaches an unknown is unknown in Explain too")

  check(errorOf(function() local _ = Evaluate("IsLevel(1)", { IsLevel = function() return true end }) end) == nil,
    "a valid table is accepted")
  local misspelled = { IsLevel = function() return true end, IsLevle = function() return true end }
  local message = errorOf(function() local _ = Evaluate("IsLevel(1)", misspelled) end) or "no error"
  check(message:find("conditions%.test%.lua:%d+: QuestieDB: 'IsLevle' is not a condition function") ~= nil,
    "a misspelled replacement is an error at the caller's line")
  check(errorOf(function() local _ = Evaluate("IsLevel(1)", misspelled) end) ~= nil,
    "a rejected table is rejected again, not remembered as checked")
  check(errorOf(function() local _ = Conditions.ExplainQuest(1, { IsLevel = true }) end) ~= nil,
    "a replacement must be a function")
  equal({ errorOf(function() local _ = Evaluate("IsLevel(1)", "IsLevel") end) ~= nil,
    errorOf(function() local _ = Evaluate("IsLevel(1)", "IsLevel") end) ~= nil }, { true, true },
    "replacements that aren't a table are rejected every time")

  -- Nested calls use only the table they were passed. Convert a public nil
  -- back to the explicit signal before returning to the outer expression.
  local outer = {
    QuestInLog = function() return true end,
    IsLevel = function() return false end,
    QuestAvailable = function() return Evaluate("IsLevel(1)") end,
  }
  equal(Explain("All(QuestAvailable(1), QuestStarted(5), Not(IsLevel(1)))", outer).result, true,
    "the nested call reads UnitLevel and the outer composite still sees its own functions")
  equal(Evaluate("All(QuestAvailable(1), QuestStarted(5), Not(IsLevel(1)))", outer), true,
    "nested generated calls cannot replace the outer environment")
  ---@type integer[][]
  local itemCalls = {}
  Evaluate("All(HasItem(7), HasItem(7, 3))", {
    ---@param ... integer
    HasItem = function(...)
      itemCalls[#itemCalls + 1] = { select("#", ...), ... }
      return true
    end,
  })
  equal(itemCalls, { { 1, 7 }, { 2, 7, 3 } }, "direct calls preserve omitted and explicit optional arguments")
  ---@type QuestieDBConditionFunctions
  local nested = {}
  ---@param id QuestId
  nested.QuestAvailable = function(id)
    local answer = Conditions.EvaluateQuest(id, nested)
    if answer == nil then error(Conditions.UNKNOWN, 0) end
    return answer
  end
  stored[101], stored[102] = "Not(QuestAvailable(102))", "HasAura(5)"
  wow.C_Secrets = { ShouldAurasBeSecret = function() return true end }
  equal(Conditions.EvaluateQuest(101, nested), nil, "a hidden aura stays unknown across a nested quest and Not")
  equal(Conditions.ExplainQuest(101, nested), { op = "not", children = { { call = "QuestAvailable", args = { 102 } } } },
    "a nested unknown remains an explainable quest reference")
  stored[102] = "QuestAvailable(101)"
  equal(Conditions.EvaluateQuest(101, nested), nil, "a recursive condition cannot answer its own question")
  equal(Conditions.ExplainQuest(102, nested).result, nil, "a cycle is unknown for Explain too")
  stored[102] = nil
  equal(Conditions.EvaluateQuest(101, nested), false, "a resolved dependency is read again on the next call")
  equal(Conditions.EvaluateQuest(999999), true, "a quest without a condition passes")
end

-- Round-trip the documentation examples through both readers. Only these
-- integration tests install client globals or load a real addon TOC.
---@param equal ConditionEqual
local function checkStorage(equal)
  local config = dofile("src/config.lua")
  local client = dofile("emulator/client.lua")
  local emulator = dofile("emulator/metadata.lua")
  client.reset()
  client.install({ expansion = "Classic" })
  local fixture = dofile("tools/validation/storage-fixture.lua")
  local files = dofile("tools/validation/test-files.lua")
  -- Obtain both the builder and field key exactly as a correction file would.
  local runtime = dofile("generator/runtime.lua").build()
  local remove = runtime.CorrectionCompat.Install(config.flavorByName.Vanilla)
  local builder = QuestieLoader:ImportModule("ConditionBuilder")
  local field = QuestieLoader:ImportModule("QuestieDB").questKeys.conditions
  remove()
  equal(field, 37, "the correction loader exposes conditions at field 37")
  local examples = {
    -- Expected results for the referenced quest: absent, in the log, turned in.
    { 918, 997, builder.Not(builder.QuestInLog(997)), { true, false, true } },     -- disabledByQuest
    { 841, 654, builder.Not(builder.QuestRewarded(654)), { true, true, false } }, -- availableUntilCompleted
    { 1148, 1147, builder.QuestStarted(1147), { false, true, true } },           -- availableStartingWith
  }
  local outdoors = builder.Not(builder.Any(
    builder.QuestInLog(96628), builder.QuestInLog(96630), builder.QuestInLog(96638),
    builder.QuestInLog(96652), builder.QuestInLog(96656), builder.QuestInLog(96659)
  ))
  local rows = { [95998] = { [field] = outdoors }, [1] = {}, [2] = { [field] = "" } }
  for _, case in ipairs(examples) do rows[case[1]] = { [field] = case[3] } end
  local entities = { Quest = rows, Npc = {}, Item = {}, Object = {} }
  local root = files.temporaryDirectory()
  local ok, metadata = pcall(fixture.write, root .. "/conditions.toc", entities, {})
  files.removeTree(root)
  assert(ok, metadata)

  for _, mode in ipairs({ "source", "baked" }) do
    local db = fixture.load(mode, entities, metadata)
    assert(loadfile("src/conditionGenerator.lua"))("QuestieDB", db)
    local api = assert(loadfile("src/conditions.lua"))("QuestieDB", db)
    local label = mode .. ": "
    equal(db.Quest.conditions(1), nil, label .. "the field is optional")
    equal(db.Quest.conditions(2), "", label .. "an explicit clear survives storage")
    for _, id in ipairs({ 1, 2 }) do
      equal(api.Get(id), nil, label .. "no expression")
      equal(api.EvaluateQuest(id), true, label .. "no additional restriction")
      equal(api.ExplainQuest(id), nil, label .. "nothing to render")
    end

    for _, case in ipairs(examples) do
      local id, other, rule, expected = unpack(case)
      equal(api.Get(id), rule, label .. rule .. " round-trips")
      for state = 1, 3 do
        local stateReads = {
          ---@param q QuestId
          QuestInLog = function(q) return q == other and state == 2 end,
          ---@param q QuestId
          QuestRewarded = function(q) return q == other and state == 3 end,
        }
        equal(api.EvaluateQuest(id, stateReads), expected[state], label .. rule .. " state " .. state)
        equal(api.ExplainQuest(id, stateReads).result, expected[state], label .. rule .. " explanation " .. state)
      end
    end

    -- The Great Outdoors example is blocked by any other Adventurer in the log.
    for _, active in ipairs({ 0, 96627, 96628, 96630, 96638, 96652, 96656, 96659 }) do
      local stateReads = {
        ---@param id QuestId
        QuestInLog = function(id) return active == id end,
      }
      local allowed = active == 0 or active == 96627
      equal(api.EvaluateQuest(95998, stateReads), allowed, label .. "Great Outdoors with " .. active)
      equal(api.ExplainQuest(95998, stateReads).result, allowed, label .. "explained Great Outdoors with " .. active)
    end

    ---@param rule string? Empty clears the rule. Nil withdraws the correction.
    local function replace(rule)
      local changes = rule and { [95998] = { [field] = rule } }
      db.Corrections.Set("ConditionFixture", "Quest", "example", changes)
    end
    replace(builder.IsLevel(99))
    equal(api.EvaluateQuest(95998, { IsLevel = function() return false end }), false, label .. "a new rule takes effect")
    replace("")
    equal(api.Get(95998), nil, label .. "a correction clears a cached rule")
    equal(api.ExplainQuest(95998), nil, label .. "a cleared rule has no tree")
    replace(nil)
    equal(api.Get(95998), outdoors, label .. "withdrawal restores the original rule")

    -- An author writing 'enabled and rule' can accidentally store false.
    -- Use real dynamic corrections so both readers exercise the malformed field.
    local previousHandler, reports = _G.geterrorhandler, 0
    _G.geterrorhandler = function() return function() reports = reports + 1 end end
    for i, invalid in ipairs({ false, 0 }) do
      db.Corrections.Set("ConditionFixture", "Quest", "invalid", { [1] = { [field] = invalid } })
      equal(db.Quest.conditions(1), invalid, label .. "the raw correction reached the reader")
      equal(api.Get(1), nil, label .. "Get never exposes a non-string expression")
      equal(api.EvaluateQuest(1), nil, label .. "a malformed rule is unknown")
      equal(api.ExplainQuest(1), nil, label .. "a malformed rule has no tree")
      equal(reports, i, label .. "each invalid field type is reported once across reads")
      db.Corrections.Set("ConditionFixture", "Quest", "invalid", { [1] = { [field] = builder.IsRace(0) } })
      equal(api.EvaluateQuest(1), true, label .. "a valid replacement takes effect on the next scan")
      equal(api.ExplainQuest(1).result, true, label .. "Journey can explain the replacement")
    end
    _G.geterrorhandler = previousHandler
  end

  -- This release introduces the capability before any consumer enforces it.
  -- Look at the field itself so stray empty-string assignments are visible too.
  ---@param flavor { name: string, expansion: string }
  ---@param season? "SoD"|"TitanReforged"
  ---@return LibQuestieDB
  local function checkShipped(flavor, season)
    client.reset()
    client.install({ expansion = flavor.expansion, season = season })
    local source = emulator.loadAddon(config.addonName .. ".toc", config.addonName)
    ---@type QuestId[]
    local assigned = {}
    for _, id in ipairs(source.Quest.GetAllIds()) do
      if source.Quest.conditions(id) ~= nil then assigned[#assigned + 1] = id end
    end
    equal(assigned, {}, (season or flavor.name) .. " ships no Quest Conditions")
    return source
  end
  for _, flavor in ipairs(config.flavors) do checkShipped(flavor) end
  checkShipped(config.flavorByName.Wrath, "TitanReforged")
  local era = checkShipped(config.flavorByName.Vanilla, "SoD")
  _G.C_Reputation = nil
  _G.GetFactionInfoByID = function() return nil end
  _G.UnitRace = function() return "Human", "Human", 1 end
  _G.UnitClass = function() return "Warrior", "WARRIOR", 1 end
  equal(era.Conditions.Evaluate("All(HasRep(576, 1), RepBelow(576, 1))"), true,
    "missing Timbermaw standing uses the shipped starting reputation")
end

---@param check ConditionCheck
---@param equal ConditionEqual
return function(check, equal)
  dofile("tools/validation/conditionGenerator.test.lua")(check, equal)
  checkBuilderAndParser(check, equal)
  checkSecretInputs(equal)
  checkEvaluatorCache(check, equal)
  checkCompilerFallbackAndTruthTables(equal)
  checkClientDefaults(equal)
  checkExplanations(equal)
  checkOverrides(check, equal)

  -- The emulator replaces globals and writes into these tables. Restore
  -- the caller's original objects even if an addon fails to load.
  ---@type table<string, any>
  local saved = {}
  for name, value in pairs(_G) do saved[name] = value end
  _G.Enum, _G.C_AddOns = nil, nil
  local ok, message = pcall(checkStorage, equal)
  for name in pairs(_G) do if saved[name] == nil then _G[name] = nil end end
  for name, value in pairs(saved) do _G[name] = value end
  assert(ok, message)
end
