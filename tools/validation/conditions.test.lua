-- Quest Conditions (ADR 0017): the builder, the evaluator and Explain against stubbed client
-- reads, and the shipped conditions through the actual Source TOC of every flavor.
return function(check, equal)
  local config = dofile("src/config.lua")
  local client = dofile("emulator/client.lua")
  local emulator = dofile("emulator/metadata.lua")
  local enum = dofile("src/corrections/enum/constants.lua")

  -- Client reads the evaluator uses. All are cleared first, so globals left by other suites
  -- can't change a result; each case sets only what it needs.
  local stubbed = {
    "C_Secrets", "C_UnitAuras", "C_QuestLog", "C_Reputation", "C_Item", "C_SpellBook", "UnitAura",
    "InCombatLockdown", "issecretvalue", "IsQuestFlaggedCompleted", "GetQuestLogIndexByID", "GetQuestLogTitle",
    "GetItemCount", "IsEquippedItem", "IsPlayerSpell", "IsSpellKnown", "GetAchievementInfo", "GetFactionInfoByID",
    "UnitFactionGroup", "UnitRace", "UnitClass", "UnitLevel", "geterrorhandler",
  }
  local saved = {}
  for _, name in ipairs(stubbed) do
    saved[name] = rawget(_G, name)
    rawset(_G, name, nil)
  end
  local function stub(name, value) rawset(_G, name, value) end

  ---A minimal provider: the builder and the evaluator, with Quest conditions served from `stored`.
  local function loadProvider(rules)
    local stored = {}
    local lib = {
      config = config,
      flavor = { rules = rules },
      Quest = { conditions = function(questId) return stored[questId] end },
      Enum = { raceMaskById = enum.raceMaskById },
      -- Unmet factions start where the game puts the player; values chosen to sit on rank edges.
      GetStartingReputation = function(factionId)
        return ({ [2] = 0, [70] = -42000, [576] = -3500, [601] = 2999, [602] = 3000 })[factionId] or 0
      end,
    }
    assert(loadfile("src/corrections/conditionBuilder.lua"))("QuestieDB", lib)
    assert(loadfile("src/conditions.lua"))("QuestieDB", lib)
    return lib.ConditionBuilder, lib.Conditions, stored
  end
  local C, Conditions, stored = loadProvider("Wotlk")
  local Evaluate, Explain, UNKNOWN = Conditions.Evaluate, Conditions.Explain, Conditions.UNKNOWN

  ---The error a call raises, or nil when it succeeds. Callers must not tail-call the builder.
  local function errorOf(fn)
    local ok, message = pcall(fn)
    if ok then return nil end
    return tostring(message)
  end

  ------------------------------------------------------------------------------------------
  -- Builder
  ------------------------------------------------------------------------------------------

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

  -- The evaluator accepts only what the builder writes. Anything else counts as true and is
  -- reported once per expression.
  local reports = {}
  stub("geterrorhandler", function() return function(message) reports[#reports + 1] = message end end)
  stub("UnitLevel", function() return 30 end)
  local invalid = {
    "IsLevel(40", "Undefined(1)", "IsLevel(40, 1)", 'IsTeam("alliance")', "All(IsLevel(40))",
    "IsLevel(40) and IsLevel(40)", "IsLevel(40), IsLevel(40)", 'IsTeam("Horde"):rep(2)', "IsLevel(4e1)",
    ("Not("):rep(20) .. "IsLevel(40)" .. (")"):rep(20), "Any(" .. ("IsLevel(40), "):rep(50) .. "IsLevel(40))", "",
  }
  local results, trees = {}, {}
  for index, expression in ipairs(invalid) do
    results[index] = Evaluate(expression)
    trees[index] = Explain(expression) or false
  end
  local allTrueResults, noTrees = {}, {}
  for index = 1, #invalid do allTrueResults[index], noTrees[index] = true, false end
  equal(results, allTrueResults, "invalid expressions, including ones past the builder's limits, count as true")
  equal(trees, noTrees, "invalid expressions have no tree")

  -- The largest expression the builder allows still compiles into an evaluator that agrees
  -- with Explain: 20 levels deep, 50 operands at the bottom.
  local widest = {}
  for level = 1, 49 do widest[level] = C.IsLevel(40) end
  widest[50] = C.IsLevel(1)
  local largest = C.Any(unpack(widest))
  for _ = 1, 9 do largest = C.Not(C.Not(largest)) end
  equal({ Evaluate(largest), Explain(largest).result }, { true, true },
    "the largest expression the builder allows evaluates like Explain")
  equal(#reports, #invalid - 1, "each invalid expression is reported once; an empty one is no condition at all")

  ------------------------------------------------------------------------------------------
  -- Condition functions
  ------------------------------------------------------------------------------------------

  -- Quest state: the modern quest log, and the legacy one with a failed quest.
  stub("C_QuestLog", {
    IsQuestFlaggedCompleted = function(questId) return questId == 1 end,
    GetLogIndexForQuestID = function(questId) return ({ [2] = 4, [3] = 5 })[questId] end,
    ReadyForTurnIn = function(questId) return questId == 3 end,
  })
  equal(Evaluate("All(QuestRewarded(1), Not(QuestRewarded(2)))"), true, "QuestRewarded reads completed quests")
  equal(Evaluate("All(QuestInLog(2), Not(QuestInLog(1)))"), true, "QuestInLog reads the quest log")
  equal(Evaluate("All(QuestComplete(3), Not(QuestComplete(2)))"), true, "QuestComplete needs the quest ready to turn in")
  equal({ Evaluate("QuestStarted(1)"), Evaluate("QuestStarted(2)"), Evaluate("QuestStarted(9)") }, { true, true, false },
    "QuestStarted holds for a quest turned in or in the log, not for one that is neither")
  stub("C_QuestLog", nil)
  stub("GetQuestLogIndexByID", function(questId) return ({ [2] = 4, [3] = 5 })[questId] end)
  stub("GetQuestLogTitle", function(index) return "Title", 1, 0, false, false, index == 5 and 1 or -1 end)
  equal(Evaluate("All(QuestComplete(3), Not(QuestComplete(2)))"), true, "a legacy failed quest (-1) is not complete")

  -- Character. Skyborne race IDs 95 and 96 sit on bits 32 and 33.
  stub("UnitFactionGroup", function() return "Horde", "Horde" end)
  stub("UnitRace", function() return "Skyborne", "Skyborne", 96 end)
  stub("UnitClass", function() return "Paladin", "PALADIN", 2 end)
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
    stub("UnitRace", function() return "Skyborne", "Skyborne", raceId end)
    equal({ Evaluate(C.IsRace(foreverRaces.ALL_ALLIANCE)), Evaluate(C.IsRace(foreverRaces.ALL_HORDE)) }, expected,
      "Skyborne race " .. raceId .. " is in exactly its own faction's Forever mask")
  end
  equal(Explain(C.IsRace(foreverRaces.ALL_HORDE)).args, { foreverRaces.ALL_HORDE }, "large masks parse back exactly")

  -- Items and spells, through the modern and the legacy APIs.
  stub("GetItemCount", function(itemId, includeBank) return itemId == 7 and (includeBank and 12 or 9) or 0 end)
  stub("IsEquippedItem", function(itemId) return itemId == 8 end)
  equal(Evaluate("All(HasItem(7, 9), Not(HasItem(7, 10)), HasItem(7))"), true, "HasItem counts the bags only")
  equal(Evaluate("All(HasItemOrBank(7, 12), Not(HasItemOrBank(7, 13)))"), true, "HasItemOrBank also counts the bank")
  equal(Evaluate("All(HasItemEquipped(8), Not(HasItemEquipped(7)))"), true, "HasItemEquipped reads equipped items")
  stub("IsPlayerSpell", function(spellId) return spellId == 20 end)
  stub("IsSpellKnown", function() return false end)
  equal(Evaluate("All(KnowsSpell(20), Not(KnowsSpell(21)))"), true,
    "legacy clients ask IsPlayerSpell, which also knows profession spells")
  stub("C_SpellBook", { IsSpellKnown = function(spellId) return spellId == 21 end })
  equal(Evaluate("All(KnowsSpell(21), Not(KnowsSpell(20)))"), true, "C_SpellBook.IsSpellKnown answers where it exists")

  -- Achievements: Wrath rules read GetAchievementInfo's fourth value; Classic rules have none.
  stub("GetAchievementInfo", function(achievementId) return achievementId, "Name", 10, achievementId == 1 end)
  equal(Evaluate("All(HasAchievement(1), Not(HasAchievement(2)))"), true, "HasAchievement reads whether it is completed")
  local _, ClassicConditions = loadProvider("Classic")
  equal(ClassicConditions.Evaluate("HasAchievement(2)"), true, "flavors without achievements pass them")

  -- Reputation: reactions start at 1 and ranks at 0. Unmet factions start where Questie says.
  stub("GetFactionInfoByID", function(factionId) if factionId == 1 then return "Faction", "", 6 end end)
  equal(Evaluate("All(HasRep(1, 5), Not(HasRep(1, 6)), RepBelow(1, 5))"), true, "reaction 6 is Honored (rank 5)")
  equal({ Evaluate("All(HasRep(2, 3), RepBelow(2, 3))"), Evaluate("RepBelow(70, 0)"),
    Evaluate("All(HasRep(576, 1), RepBelow(576, 1))") }, { true, true, true },
    "an unmet faction's rank comes from its starting reputation: 0 Neutral, -42000 Hated, -3500 Hostile")
  equal({ Evaluate("RepBelow(601, 3)"), Evaluate("HasRep(602, 4)") }, { true, true },
    "2999 is still Neutral and 3000 is Friendly")
  stub("C_Reputation", { GetFactionDataByID = function(factionId) return { reaction = factionId == 1 and 8 or 1 } end })
  equal(Evaluate("All(HasRep(1, 7), RepBelow(3, 0))"), true, "C_Reputation's reaction is read the same way")
  stub("issecretvalue", function(value) return value == "secret" end)
  stub("C_Reputation", { GetFactionDataByID = function() return { reaction = "secret" } end })
  equal(Evaluate("HasRep(1, 0)"), nil, "a secret standing is unknown")
  stub("C_Reputation", nil)

  -- Auras: present and absent, then hidden on secret-value clients.
  stub("C_UnitAuras", { GetPlayerAuraBySpellID = function(spellId) if spellId == 30 then return {} end end })
  equal(Evaluate("All(HasAura(30), Not(HasAura(31)))"), true, "HasAura reads the player's auras")
  stub("C_Secrets", { ShouldAurasBeSecret = function() return true end })
  equal(Evaluate("HasAura(30)"), nil, "hidden auras are unknown")
  stub("C_Secrets", {})
  stub("InCombatLockdown", function() return true end)
  equal(Evaluate("HasAura(30)"), nil, "without ShouldAurasBeSecret, auras are hidden in combat")
  stub("InCombatLockdown", function() return false end)
  equal(Evaluate("HasAura(30)"), true, "and readable out of combat")
  stub("C_Secrets", nil)
  stub("C_UnitAuras", nil)
  stub("UnitAura", function(_, index, filter)
    if filter == "HARMFUL" and index == 1 then return nil, nil, nil, nil, nil, nil, nil, nil, nil, 40 end
  end)
  equal(Evaluate("All(HasAura(40), Not(HasAura(41)))"), true, "the legacy aura list includes debuffs")
  stub("UnitAura", function(_, index) if index == 1 then return nil, nil, nil, nil, nil, nil, nil, nil, nil, "secret" end end)
  equal(Evaluate("HasAura(40)"), nil, "a secret spell ID in the legacy aura list is unknown")
  stub("UnitAura", nil)
  stub("issecretvalue", nil)

  ------------------------------------------------------------------------------------------
  -- Unknown results and Explain
  ------------------------------------------------------------------------------------------

  stub("C_Secrets", { ShouldAurasBeSecret = function() return true end })
  equal({ Evaluate("All(IsLevel(31), HasAura(1))"), Evaluate("All(HasAura(1), IsLevel(31))") }, { false, false },
    "a false operand decides All in either order")
  equal({ Evaluate("Any(IsLevel(30), HasAura(1))"), Evaluate("Any(HasAura(1), IsLevel(30))") }, { true, true },
    "a true operand decides Any in either order")
  equal({ Evaluate("All(IsLevel(30), HasAura(1))"), Evaluate("Not(HasAura(1))") }, { nil, nil },
    "an unknown operand that decides the result makes it unknown")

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
  stub("C_Secrets", nil)

  ------------------------------------------------------------------------------------------
  -- Replacements
  ------------------------------------------------------------------------------------------

  equal(Evaluate("All(QuestAvailable(4), Not(QuestAvailable(5)))", { QuestAvailable = function(questId) return questId ~= 5 end }),
    true, "a replacement QuestAvailable answers instead of the permissive base")
  equal(Evaluate("Not(QuestAvailable(5))"), false, "without a replacement, QuestAvailable allows everything")
  equal(Evaluate("Not(IsLevel(1))", { IsLevel = function() end }), true, "a replacement returning nil answers false")
  equal(Evaluate("IsLevel(1)", { IsLevel = function() return UNKNOWN end }), nil, "Conditions.UNKNOWN makes it unknown")
  equal(Evaluate("QuestStarted(1)", { QuestRewarded = function() return false end, QuestInLog = function() return false end }),
    false, "composite functions follow the replacements")
  equal(Explain("IsRaceClass(1, 1)", { IsRace = function() return UNKNOWN end, IsClass = function() return true end }).result,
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

  -- Evaluate runs generated Lua and Explain walks the tree: two implementations of the same
  -- rules. Random nested expressions, with every leaf true, false or unknown, must agree.
  math.randomseed(17)
  local function randomExpression(depth)
    if depth == 0 or math.random() < 0.25 then return C.IsLevel(math.random(1, 6)) end
    local kind = math.random(3)
    if kind == 1 then return C.Not(randomExpression(depth - 1)) end
    local operands = {}
    for index = 1, math.random(2, 4) do operands[index] = randomExpression(depth - 1) end
    if kind == 2 then return C.All(unpack(operands)) end
    return C.Any(unpack(operands))
  end
  local disagreements = {}
  for _ = 1, 500 do
    local expression = randomExpression(5)
    local leaves = {}
    for level = 1, 6 do leaves[level] = ({ true, false, UNKNOWN })[math.random(3)] end
    local leafReplacements = { IsLevel = function(level) return leaves[level] end }
    local evaluated, explained = Evaluate(expression, leafReplacements), Explain(expression, leafReplacements).result
    if evaluated ~= explained and #disagreements < 3 then disagreements[#disagreements + 1] = expression end
  end
  equal(disagreements, {}, "Evaluate and Explain agree on 500 random nested expressions")

  -- A replacement may evaluate another condition with other replacements; the outer ones
  -- apply again afterwards.
  local outer = {}
  outer.IsLevel = function() return false end
  outer.QuestAvailable = function() return Evaluate("IsLevel(1)", { IsLevel = function() return true end }) end
  equal(Evaluate("All(QuestAvailable(1), Not(IsLevel(1)))", outer), true, "nested replacements end with their call")
  -- Composite functions and Explain read the active replacements, so they show whether the
  -- outer table is active again after the nested call.
  local afterNested = {}
  afterNested.QuestInLog = function() return true end
  afterNested.QuestAvailable = function() return Evaluate("IsLevel(1)", { IsLevel = function() return true end }) end
  equal(Explain("All(QuestAvailable(1), QuestStarted(5))", afterNested).result, true,
    "a composite after a nested evaluation uses the outer replacements again")

  -- Quests requiring each other through QuestAvailable can't be answered: the repeated
  -- evaluation inside itself counts as true. The data test rejects such cycles.
  local nested = {}
  nested.QuestAvailable = function(questId) return Conditions.EvaluateQuest(questId, nested) end
  stored[101], stored[102] = "Not(QuestAvailable(102))", "QuestAvailable(101)"
  equal(Conditions.EvaluateQuest(101, nested), false, "a repeated evaluation inside itself counts as true")
  equal(Conditions.ExplainQuest(102, nested).result, Conditions.EvaluateQuest(102, nested),
    "ExplainQuest answers like EvaluateQuest")

  -- A replacement that raises counts as true; each distinct message is reported once.
  reports = {}
  local failing = { IsLevel = function() error("broken replacement", 0) end }
  equal({ Evaluate("IsLevel(1)", failing), Evaluate("IsLevel(2)", failing), Explain("IsLevel(3)", failing) },
    { true, true }, "an error counts as true, and Explain has no tree")
  equal(#reports, 1, "one broken function used by many conditions is reported once")
  equal(Conditions.EvaluateQuest(999999), true, "a quest without a condition is available")

  for _, name in ipairs(stubbed) do rawset(_G, name, saved[name]) end

  ------------------------------------------------------------------------------------------
  -- Shipped conditions, through each flavor's actual Source TOC
  ------------------------------------------------------------------------------------------

  local function hasFlag(mask, flag) return mask % (flag * 2) >= flag end
  local allTrue = {}
  for name in pairs(C.vocabulary) do allTrue[name] = function() return true end end

  local loaded = {}
  for _, flavor in ipairs(config.flavors) do
    client.reset()
    client.install({ expansion = flavor.expansion })
    local source = emulator.loadAddon(config.addonName .. ".toc", config.addonName)
    loaded[flavor.name] = source
    local races = enum.byExpansion[flavor.expansion].raceKeys
    local function playable(flag)
      return hasFlag(races.ALL_ALLIANCE, flag) or hasFlag(races.ALL_HORDE, flag)
        or (flavor.expansion == "MoP" and hasFlag(races.PANDAREN, flag))
    end

    local problems, requires = {}, {}
    local function visit(questId, node)
      if node.children then
        for _, child in ipairs(node.children) do visit(questId, child) end
      elseif node.call == "QuestAvailable" then
        requires[questId][#requires[questId] + 1] = node.args[1]
      elseif node.call == "IsRace" or node.call == "IsRaceClass" then
        local mask = node.args[1]
        if flavor.expansion == "Forever" and (mask == 77 or mask == 178) then
          problems[#problems + 1] = questId .. ": Era faction mask " .. mask .. " misses Skyborne"
        end
        for bit = 0, 40 do
          if hasFlag(mask, 2 ^ bit) and not playable(2 ^ bit) then
            problems[#problems + 1] = questId .. ": race bit " .. bit .. " isn't playable"
          end
        end
      end
    end
    for _, questId in ipairs(source.Quest.GetAllIds()) do
      if source.Conditions.Get(questId) then
        requires[questId] = {}
        local tree = source.Conditions.ExplainQuest(questId, allTrue)
        if tree then visit(questId, tree) else problems[#problems + 1] = questId .. ": invalid" end
      end
    end

    -- QuestAvailable must not lead back to the quest that asks.
    local state = {}
    local function cyclic(questId)
      if state[questId] == "visiting" then return true end
      if state[questId] then return false end
      state[questId] = "visiting"
      for _, required in ipairs(requires[questId] or {}) do
        if cyclic(required) then return true end
      end
      state[questId] = "done"
      return false
    end
    for questId in pairs(requires) do
      if cyclic(questId) then problems[#problems + 1] = questId .. ": QuestAvailable cycle" end
    end
    equal(problems, {}, flavor.name .. " conditions are valid, use playable race bits, and form no QuestAvailable cycle")

    -- disabledByQuest, availableUntilCompleted and availableStartingWith are mirrored as
    -- conditions until the fields are removed. Both must answer the same, whichever state each
    -- referenced quest is in: not started, in the log, or turned in.
    local Get = source.Quest.Get
    local mismatched, mirrored = {}, 0
    for _, questId in ipairs(source.Quest.GetAllIds()) do
      local disabledBy = Get(questId, "disabledByQuest")
      local untilCompleted = Get(questId, "availableUntilCompleted")
      local startingWith = Get(questId, "availableStartingWith")
      local referenced = {}
      for _, id in ipairs({ disabledBy, untilCompleted, startingWith }) do
        if id ~= 0 then referenced[#referenced + 1] = id end
      end
      if #referenced > 0 then
        mirrored = mirrored + 1
        local states = { {} }
        for _, id in ipairs(referenced) do
          states[#states + 1] = { inLog = id }
          states[#states + 1] = { rewarded = id }
        end
        for _, state in ipairs(states) do
          local function inLog(id) return state.inLog == id end
          local function rewarded(id) return state.rewarded == id end
          local byFields = not (disabledBy ~= 0 and inLog(disabledBy))
            and not (untilCompleted ~= 0 and rewarded(untilCompleted))
            and not (startingWith ~= 0 and not inLog(startingWith) and not rewarded(startingWith))
          local byCondition = source.Conditions.EvaluateQuest(questId, { QuestInLog = inLog, QuestRewarded = rewarded })
          if byFields ~= byCondition and #mismatched < 5 then mismatched[#mismatched + 1] = questId end
        end
      end
    end
    equal(mismatched, {}, ("%s: the %d quests with disabledByQuest, availableUntilCompleted or availableStartingWith "
      .. "have a condition that answers the same"):format(flavor.name, mirrored))

    -- The other way round: a condition shaped like a mirror needs its field, so clearing the
    -- field (`= 0`) can't leave the condition behind.
    local fieldOf = { QuestInLog = "disabledByQuest", QuestRewarded = "availableUntilCompleted" }
    local orphaned = {}
    for _, questId in ipairs(source.Quest.GetAllIds()) do
      local tree = source.Conditions.Get(questId) and source.Conditions.ExplainQuest(questId, allTrue)
      local field, id
      if tree and tree.call == "QuestStarted" then
        field, id = "availableStartingWith", tree.args[1]
      elseif tree and tree.op == "not" and fieldOf[tree.children[1].call] then
        field, id = fieldOf[tree.children[1].call], tree.children[1].args[1]
      end
      if field and Get(questId, field) ~= id and #orphaned < 5 then
        orphaned[#orphaned + 1] = questId .. " (" .. field .. ")"
      end
    end
    equal(orphaned, {}, flavor.name .. ": a single-quest condition comes with the field it mirrors")
  end

  -- Each The Great Outdoors is reached through one The Adventurer (its `breadcrumbs` field).
  -- Any other Adventurer in the log blocks it.
  local adventurerOf = {
    [95998] = 96627, [96101] = 96638, [96604] = 96652, [96605] = 96659,
    [96606] = 96630, [96607] = 96656, [96608] = 96628,
  }
  local forever = loaded.Forever.Conditions
  local function withInLog(questId)
    return { QuestInLog = function(id) return id == questId end }
  end
  local mismatches = {}
  for greatOutdoors, ownAdventurer in pairs(adventurerOf) do
    if forever.EvaluateQuest(greatOutdoors, withInLog(nil)) ~= true then
      mismatches[#mismatches + 1] = greatOutdoors .. " blocked without an Adventurer"
    end
    for _, adventurer in pairs(adventurerOf) do
      local expected = adventurer == ownAdventurer
      if forever.EvaluateQuest(greatOutdoors, withInLog(adventurer)) ~= expected then
        mismatches[#mismatches + 1] = greatOutdoors .. " with " .. adventurer .. " in the log"
      end
    end
  end
  equal(mismatches, {}, "each Great Outdoors is blocked by exactly the six other Adventurers")
  equal(loaded.Vanilla.Conditions.Get(95998), nil, "Vanilla does not inherit Forever's condition")

  -- Unmet factions read the real starting reputation: Timbermaw Hold starts everyone at -3500.
  rawset(_G, "GetFactionInfoByID", function() return nil end)
  rawset(_G, "UnitRace", function() return "Human", "Human", 1 end)
  rawset(_G, "UnitClass", function() return "Warrior", "WARRIOR", 1 end)
  equal(loaded.Vanilla.Conditions.Evaluate("All(HasRep(576, 1), RepBelow(576, 1))"), true,
    "unmet Timbermaw Hold is Hostile on Vanilla, from the shipped starting reputation")
  for _, name in ipairs({ "GetFactionInfoByID", "UnitRace", "UnitClass" }) do rawset(_G, name, saved[name]) end
  client.reset()
end
