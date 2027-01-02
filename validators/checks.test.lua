-- Validators.checkChainStepVersions on small quest sets from real data, then each finding's explanation.
-- IDs, names and masks are real unless a comment says synthetic. Expected findings and message fragments
-- are authored literals, not derived from the check.
local config = dofile("src/config.lua")
local enum = dofile("src/corrections/enum/constants.lua")
local questMeta = dofile("src/meta/questMeta.lua")
local Validators = dofile("validators/checks.lua")
local diagnostics = dofile("validators/diagnostics.lua")

--------------------------------------------------------------------------------------------
-- Fixtures: chain steps split into class/race versions
--------------------------------------------------------------------------------------------

-- Tier 0.5, Era and Forever: 8961 leads to 8962, one Components of Importance per class group.
---@param exclusiveTo QuestId[] The exclusiveTo of 8962; real data lists {8963, 8964, 8965}.
---@return table<QuestId, table<string, any>> questsByField
local function componentsOfImportance(exclusiveTo)
    return {
        [8961] = {name = "Three Kings of Flame", nextQuestInChain = 8962},
        [8962] = {name = "Components of Importance", requiredClasses = 129, -- Warrior, Mage
            preQuestSingle = {8961}, exclusiveTo = exclusiveTo},
        [8963] = {name = "Components of Importance", requiredClasses = 1280, -- Druid, Warlock
            preQuestSingle = {8961}},
        [8964] = {name = "Components of Importance", requiredClasses = 12, -- Hunter, Rogue
            preQuestSingle = {8961}},
        [8965] = {name = "Components of Importance", requiredClasses = 82, -- Paladin, Priest, Shaman
            preQuestSingle = {8961}},
    }
end

-- Era "The Pledge of Secrecy" versions. 3638 is open to everyone, so it is no version of the Alliance 3640.
local pledgeOfSecrecy = {
    [3638] = {name = "The Pledge of Secrecy", requiredRaces = 0},
    [3640] = {name = "The Pledge of Secrecy", requiredRaces = 77, exclusiveTo = {3638, 3642}}, -- Alliance
    [3642] = {name = "The Pledge of Secrecy", requiredRaces = 178}, -- Horde
}

---@param ... table<QuestId, table<string, any>>
---@return table<QuestId, table<string, any>> questsByField Later tables replace earlier quests.
local function merged(...)
    local result = {}
    for index = 1, select("#", ...) do
        for questId, fields in pairs((select(index, ...))) do result[questId] = fields end
    end
    return result
end

local cases = {
    -- Data the chain rule reads correctly
    {
        name = "Each Tier 0.5 class group gets its own Components of Importance",
        flavor = "Forever",
        quests = componentsOfImportance({8963, 8964, 8965}),
        findings = {},
    },
    {
        -- 32-bit comparison passes here too; the Skyborne overlap case below is the one it fails.
        name = "Forever Druid versions split by races beyond 32 bits",
        flavor = "Forever",
        quests = {
            [98340] = {name = "The Great Cat Spirit", requiredClasses = 1024,
                requiredRaces = 8589934624, nextQuestInChain = 98341}, -- Tauren, Skyborne Horde
            [98341] = {name = "The Great Windborne Cat Spirit", requiredClasses = 1024,
                requiredRaces = 12884901888, preQuestSingle = {98340, 98393}, exclusiveTo = {98394, 98405}}, -- Both Skyborne
            [98393] = {name = "The Great Cat Spirit", requiredClasses = 1024,
                requiredRaces = 4294967304, nextQuestInChain = 98394}, -- Night Elf, Skyborne Alliance
            [98394] = {name = "The Great Cat Spirit", requiredClasses = 1024,
                requiredRaces = 8, preQuestSingle = {98340, 98393}, exclusiveTo = {98341, 98405}}, -- Night Elf
            [98405] = {name = "The Great Cat Spirit", requiredClasses = 1024,
                requiredRaces = 32, preQuestSingle = {98340, 98393}}, -- Tauren
        },
        findings = {},
    },
    {
        name = "Only Alliance quests lead to the Alliance Pledge of Secrecy",
        flavor = "Vanilla",
        quests = merged(pledgeOfSecrecy, {
            [3630] = {name = "Gnome Engineering", requiredRaces = 77, nextQuestInChain = 3640}, -- Alliance
        }),
        findings = {},
    },
    {
        name = "A race version without preQuestSingle belongs to the step",
        flavor = "Cata",
        quests = {
            [28560] = {name = "Warchief's Command: Ghostlands!", requiredRaces = 946, nextQuestInChain = 9327}, -- Horde
            [9327] = {name = "The Forsaken", requiredRaces = 512, exclusiveTo = {9329}}, -- Blood Elf
            [9329] = {name = "The Forsaken", requiredRaces = 434}, -- The other Horde races
        },
        findings = {},
    },
    {
        name = "Versions reached through the quest or through another of the step's lead-ins belong to the step",
        flavor = "Forever",
        quests = merged(componentsOfImportance({8963, 8964, 8965}), {
            -- Synthetic: 8962 names only another lead-in, 9000005. The Druid+Warlock version names that
            -- lead-in too; the Hunter+Rogue version names only 8961, the quest that leads here.
            [8962] = {name = "Components of Importance", requiredClasses = 129,
                preQuestSingle = {9000005}, exclusiveTo = {8963, 8964, 8965}},
            [8963] = {name = "Components of Importance", requiredClasses = 1280, preQuestSingle = {9000005}},
        }),
        findings = {},
    },
    {
        name = "A repeated exclusiveTo ID is one version, not two",
        flavor = "Forever",
        quests = componentsOfImportance({8963, 8963, 8964, 8965}), -- Synthetic repeat of 8963.
        findings = {},
    },

    -- One case per finding kind
    {
        name = "An exclusive quest open to everyone is not a version of the step",
        flavor = "Vanilla",
        quests = merged(pledgeOfSecrecy, {
            -- Synthetic: a quest open to everyone leading to the Alliance version, so Horde characters walk on.
            [9000001] = {name = "Synthetic quest open to everyone", nextQuestInChain = 3640},
        }),
        findings = {[9000001] = {
            "not a version of the step: next quest 3640 leads to quest 3638 for all classes (Orc, Undead, Tauren, Troll)",
        }},
        message = {
            "Quest 9000001 'Synthetic quest open to everyone'", "Quest 3640 'The Pledge of Secrecy'",
            "Quest 3638 'The Pledge of Secrecy'", "For all classes (Orc, Undead, Tauren, Troll)",
            "Why: Quest 3638 is not a class/race version", "Effect:", "map tooltip and the Journey chain",
            "can hide quest 9000001", "Fix:", "narrow its requiredClasses or requiredRaces",
            "If Questie hides quest 3638", "contact Logon",
        },
    },
    {
        name = "An exclusive quest sharing only a Skyborne race with the next quest is not a version of it",
        flavor = "Forever",
        quests = {
            -- Synthetic lead-in for every Druid, and real masks rearranged as in Questie's own test: 98340 shares
            -- Skyborne Horde with 98341, which only the race bits above 32 show.
            [9000003] = {name = "Synthetic Druid quest", requiredClasses = 1024, nextQuestInChain = 98341},
            [98340] = {name = "The Great Cat Spirit", requiredClasses = 1024,
                requiredRaces = 8589934624}, -- Tauren, Skyborne Horde
            [98341] = {name = "The Great Windborne Cat Spirit", requiredClasses = 1024,
                requiredRaces = 12884901888, exclusiveTo = {98340, 98405}}, -- Both Skyborne
            [98405] = {name = "The Great Cat Spirit", requiredClasses = 1024, requiredRaces = 32}, -- Tauren
        },
        findings = {[9000003] = {
            "not a version of the step: next quest 98341 leads to quest 98340 for Druid (Tauren)",
        }},
        message = {
            "Quest 98340 'The Great Cat Spirit'", "Quest 98341 'The Great Windborne Cat Spirit'", "For Druid (Tauren)",
            "Why: Quest 98340 is not a class/race version", "contact Logon",
        },
    },
    {
        name = "A mistyped exclusiveTo ID names a quest from a later chain step",
        flavor = "Forever",
        quests = {
            [8970] = {name = "I See Alcaz Island In Your Future...", nextQuestInChain = 8985},
            -- Synthetic typo, shaped like Era 8987/8988 listing the amulet piece 8989 in place of 8985: here the
            -- Mage+Priest amulet piece 8991 stands in for their More Components version, 8987.
            [8985] = {name = "More Components of Importance", requiredClasses = 9, -- Warrior, Rogue
                preQuestSingle = {8970}, exclusiveTo = {8986, 8991, 8988}},
            [8986] = {name = "More Components of Importance", requiredClasses = 1090, -- Druid, Paladin, Shaman
                preQuestSingle = {8970}},
            [8988] = {name = "More Components of Importance", requiredClasses = 260, -- Hunter, Warlock
                preQuestSingle = {8970}},
            [8991] = {name = "The Right Piece of Lord Valthalak's Amulet", requiredClasses = 144, -- Mage, Priest
                preQuestSingle = {8985, 8986, 8987, 8988}},
        },
        findings = {[8970] = {"from another chain step: next quest 8985 leads to quest 8991 for Priest, Mage (all races)"}},
        message = {
            "Quest 8970 'I See Alcaz Island In Your Future...'", "Quest 8985 'More Components of Importance'",
            "Quest 8991 \"The Right Piece of Lord Valthalak's Amulet\"", "For Priest, Mage (all races)",
            "Why: Quest 8991 belongs to another step of the chain", "Effect:", "Fix:",
            "Correct the mistyped ID in the exclusiveTo of quest 8985", "contact Logon",
        },
    },
    {
        name = "The quest itself, listed as its next quest's counterpart, is not a version of that step",
        flavor = "Vanilla",
        quests = {
            -- Synthetic: the Horde Pledge of Secrecy names the Alliance one as its next quest, and that lists
            -- only the Horde one as its counterpart. Real data leads 3642 to 3643.
            [3642] = {name = "The Pledge of Secrecy", requiredRaces = 178, nextQuestInChain = 3640}, -- Horde
            [3640] = {name = "The Pledge of Secrecy", requiredRaces = 77, exclusiveTo = {3642}}, -- Alliance
        },
        findings = {[3642] = {
            "from another chain step: next quest 3640 leads to quest 3642 for all classes (Orc, Undead, Tauren, Troll)",
        }},
        message = {
            "Why: Quest 3642 is itself listed in the exclusiveTo of quest 3640", "Fix:",
            "If the nextQuestInChain of quest 3642", "contact Logon",
        },
    },
    {
        name = "Two versions fit the same class, so list order decides",
        flavor = "Forever",
        quests = merged(componentsOfImportance({8963, 9000002, 8964, 8965}), {
            -- Synthetic second Druid version of the step.
            [9000002] = {name = "Synthetic Druid version", requiredClasses = 1024, preQuestSingle = {8961}},
        }),
        findings = {[8961] = {"ambiguous versions: next quest 8962 fits quests 8963, 9000002 for Druid (all races)"}},
        message = {
            "Quest 8961 'Three Kings of Flame'", "Quest 8962 'Components of Importance'",
            "fits: Quest 8963 'Components of Importance', Quest 9000002 'Synthetic Druid version'",
            "For Druid (all races)", "only because it is listed first", "Why:", "Effect:",
            "Fix: Make the versions' audiences disjoint", "contact Logon",
        },
    },
    {
        name = "The walk passes an exclusiveTo ID missing from the data",
        flavor = "Forever",
        -- Synthetic missing 9000404 and 9000405. Druids and Warlocks stop at 8963 before 9000404,
        -- and every class stops before 9000405, so only 9000404 is passed, and only by the other five classes.
        quests = componentsOfImportance({8963, 9000404, 8964, 8965, 9000405}),
        findings = {[8961] = {
            "missing exclusiveTo quest: next quest 8962 lists quest 9000404 " ..
                "for Paladin, Hunter, Rogue, Priest, Shaman (all races)",
        }},
        message = {
            "lists Quest 9000404 (missing from this database)", "Quest 8961 'Three Kings of Flame'",
            "For Paladin, Hunter, Rogue, Priest, Shaman (all races)", "Why: The ID points nowhere",
            "Effect: Questie skips the ID", "Fix: Correct or remove quest 9000404", "contact Logon",
        },
    },
    {
        name = "A missing ID is passed by every character with no version to take",
        flavor = "Forever",
        quests = {
            -- Synthetic lead-in for everyone, and a synthetic missing 9000406 before the real Tauren version.
            [9000004] = {name = "Synthetic quest open to everyone", nextQuestInChain = 98341},
            [98341] = {name = "The Great Windborne Cat Spirit", requiredClasses = 1024,
                requiredRaces = 12884901888, exclusiveTo = {9000406, 98405}}, -- Both Skyborne
            [98405] = {name = "The Great Cat Spirit", requiredClasses = 1024, requiredRaces = 32}, -- Tauren
        },
        -- Non-Druids of every race find no version; Druids are only affected outside Skyborne.
        findings = {[9000004] = {
            "missing exclusiveTo quest: next quest 98341 lists quest 9000406 " ..
                "for Warrior, Paladin, Hunter, Rogue, Priest, Shaman, Mage, Warlock (all races); " ..
                "Druid (Human, Orc, Dwarf, Night Elf, Undead, Tauren, Gnome, Troll)",
        }},
        message = {"lists Quest 9000406 (missing from this database)", "contact Logon"},
    },
}

--------------------------------------------------------------------------------------------
-- Expected playable characters, from docs/api.md "Active faction race masks"
--------------------------------------------------------------------------------------------

local foreverRaceFlags = {1, 2, 4, 8, 16, 32, 64, 128, 4294967296, 8589934592} -- Classic races plus both Skyborne.
-- Cata races plus faction Pandaren 16777216 and 33554432; neutral Pandaren 8388608 is no faction's.
local mistsRaceFlags = {1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2097152, 16777216, 33554432}
local vanillaClassNames = {"Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Shaman", "Mage", "Warlock", "Druid"}
local wrathClassNames = {
    "Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Death Knight", "Shaman", "Mage", "Warlock", "Druid",
}

--------------------------------------------------------------------------------------------
-- Checks
--------------------------------------------------------------------------------------------

---@param questsByField table<QuestId, table<string, any>>
---@return table<QuestId, table> rows Quest rows keyed by the real schema.
local function questRows(questsByField)
    local rows = {}
    for questId, fields in pairs(questsByField) do
        local row = {}
        for field, value in pairs(fields) do row[questMeta.keys[field]] = value end
        rows[questId] = row
    end
    return rows
end

---Runs the check with its console report silenced.
---@return table<QuestId, string[]> findings
---@return boolean failed
local function checkChainSteps(rows, characters)
    local realPrint = print
    _G.print = function() end
    Validators.failed = false
    local ok, result = pcall(Validators.checkChainStepVersions, rows, questMeta.keys, characters)
    _G.print = realPrint
    assert(ok, result)
    local failed = Validators.failed
    Validators.failed = false
    return result or {}, failed
end

---Runs the extraObjective row check with its console report silenced.
---@return table<QuestId, string[]> findings
---@return boolean failed
local function checkExtraObjectiveRows(rows)
    local realPrint = print
    _G.print = function() end
    Validators.failed = false
    local ok, result = pcall(Validators.checkQuestExtraObjectiveRows, rows, questMeta.keys)
    _G.print = realPrint
    assert(ok, result)
    local failed = Validators.failed
    Validators.failed = false
    return result or {}, failed
end

-- Synthetic quests. An extraObjective is {spawnList?, iconType, text?, index, references?}.
local towerSpawns = {[405] = {{39.07, 27.43}}}
local extraObjectiveRowCases = {
    {
        name = "an extraObjective may describe the row after the described rows",
        quests = {[1] = {objectives = {{{100}}}, extraObjectives = {{towerSpawns, 3, nil, 2}}}},
        findings = {},
    },
    {
        name = "consecutive rows are described in list order, around one linked to a described row",
        quests = {[1] = {
            triggerEnd = {"Camp scouted", towerSpawns},
            extraObjectives = {{towerSpawns, 3, nil, 2}, {towerSpawns, 3, "Light the beacon", 1}, {towerSpawns, 3, nil, 3}},
        }},
        findings = {},
    },
    {
        name = "0 and a missing index are shown until the quest is complete",
        quests = {[1] = {extraObjectives = {{towerSpawns, 3, "Look around", 0}, {towerSpawns, 3, "Look around"}}}},
        findings = {},
    },
    {
        name = "an index past the next row skips rows",
        quests = {[1] = {objectives = {{{100}}}, extraObjectives = {{towerSpawns, 3, nil, 3}}}},
        findings = {[1] = {"extraObjective 1 has index 3, but only 1 quest log rows are described before it"}},
    },
    {
        name = "rows listed out of order skip a row before the next one is described",
        quests = {[1] = {objectives = {{{100}}}, extraObjectives = {{towerSpawns, 3, nil, 3}, {towerSpawns, 3, nil, 2}}}},
        findings = {[1] = {"extraObjective 1 has index 3, but only 1 quest log rows are described before it"}},
    },
    {
        name = "every objective entry and triggerEnd describe one row",
        quests = {
            [1] = {
                objectives = {{{100}, {101}}, {{200}}, {{300}}, {69, 3000}, {{{400, 401}, 400}}, {{500, nil, 300}}},
                triggerEnd = {"Camp scouted", towerSpawns},
                extraObjectives = {{towerSpawns, 3, nil, 9}},
            },
            [2] = {
                objectives = {{{100}, {101}}, {{200}}, {{300}}, {69, 3000}, {{{400, 401}, 400}}, {{500, nil, 300}}},
                triggerEnd = {"Camp scouted", towerSpawns},
                extraObjectives = {{towerSpawns, 3, nil, 10}},
            },
        },
        findings = {[2] = {"extraObjective 1 has index 10, but only 8 quest log rows are described before it"}},
    },
}

---@param flavorName string
---@param traitsField "classes"|"races"
---@param valueField "flag"|"name"
---@return any[] values
local function characterTraits(flavorName, traitsField, valueField)
    local values = {}
    local characters = Validators.PlayableCharacters(enum, config.flavorByName[flavorName])
    for index, trait in ipairs(characters[traitsField]) do values[index] = trait[valueField] end
    return values
end

return function(check, equal)
    -- Playable characters: faction races only, beyond 32 bits on Forever; classes within ALL_CLASSES.
    equal(characterTraits("Forever", "races", "flag"), foreverRaceFlags,
        "Forever characters have the Classic races and both Skyborne races")
    equal(characterTraits("Forever", "races", "name")[9], "Skyborne Alliance", "Race names come from raceKeys")
    equal(characterTraits("Mists", "races", "flag"), mistsRaceFlags, "Mists characters have faction Pandaren only")
    equal(characterTraits("Vanilla", "classes", "name"), vanillaClassNames, "Vanilla has no Death Knight or Monk")
    equal(characterTraits("Wrath", "classes", "name"), wrathClassNames, "Wrath adds Death Knight, not Monk")

    -- Findings, then the explanation each one gets
    for _, case in ipairs(cases) do
        local flavor = config.flavorByName[case.flavor]
        local rows = questRows(case.quests)
        local findings, failed = checkChainSteps(rows, Validators.PlayableCharacters(enum, flavor))
        equal(findings, case.findings, case.name)
        equal(failed, next(case.findings) ~= nil, case.name .. ": the check fails exactly when it finds problems")

        local context = {
            loaded = {Quest = {path = "data/fixture/questDB.lua", meta = questMeta, entities = rows}},
            flavor = flavor,
        }
        for questId, reasons in pairs(case.findings) do
            local text = diagnostics.format("chainStepVersions|Quest:" .. questId .. "|" .. reasons[1], context, "NEW")
            for _, fragment in ipairs(case.message) do
                check(text:find(fragment, 1, true) ~= nil, case.name .. ": message must say " .. fragment .. "\n" .. text)
            end
        end
    end

    -- Quest log rows described by extraObjectives
    for _, case in ipairs(extraObjectiveRowCases) do
        local findings, failed = checkExtraObjectiveRows(questRows(case.quests))
        equal(findings, case.findings, case.name)
        equal(failed, next(case.findings) ~= nil, case.name .. ": the check fails exactly when it finds problems")
    end

    -- Daily, weekly and monthly quests must be repeatable
    local frequencyRows = questRows({
        [27675] = {name = "Forged Documents", questFlags = 4096}, -- daily, no specialFlags
        [9001] = {name = "Synthetic weekly", questFlags = 32768, specialFlags = 0},
        [9002] = {name = "Synthetic monthly", questFlags = 65536 + 8, specialFlags = 2},
        [9003] = {name = "Synthetic repeatable daily", questFlags = 4096, specialFlags = 1},
        [9004] = {name = "Synthetic plain quest", questFlags = 8},
    })
    local realPrint = print
    _G.print = function() end
    local frequencyFindings = Validators.checkFrequencyQuestsRepeatable(frequencyRows, questMeta.keys)
    _G.print = realPrint
    equal(frequencyFindings, {
        [27675] = "daily quest without the repeatable special flag",
        [9001] = "weekly quest without the repeatable special flag",
        [9002] = "monthly quest without the repeatable special flag",
    }, "should flag only frequency quests missing the repeatable special flag")
end
