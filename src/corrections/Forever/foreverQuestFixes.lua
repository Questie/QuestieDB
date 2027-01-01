---@class ForeverQuestFixes
local ForeverQuestFixes = QuestieLoader:CreateModule("ForeverQuestFixes")

---@type QuestieDB
local QuestieDB = QuestieLoader:ImportModule("QuestieDB")
---@type ZoneDB
local ZoneDB = QuestieLoader:ImportModule("ZoneDB")
---@type QuestieProfessions
local QuestieProfessions = QuestieLoader:ImportModule("QuestieProfessions")
---@type QuestieCorrections
local QuestieCorrections = QuestieLoader:ImportModule("QuestieCorrections")
---@type l10n
local l10n = QuestieLoader:ImportModule("l10n")

QuestieCorrections.itemObjectiveFirst[92682] = true
QuestieCorrections.itemObjectiveFirst[93045] = true
QuestieCorrections.itemObjectiveFirst[93404] = true
QuestieCorrections.killCreditObjectiveFirst[94489] = true
QuestieCorrections.objectObjectiveFirst[95885] = true
QuestieCorrections.itemObjectiveFirst[96018] = true
QuestieCorrections.eventObjectiveFirst[96301] = true
QuestieCorrections.itemObjectiveFirst[97277] = true
QuestieCorrections.itemObjectiveFirst[97485] = true
QuestieCorrections.itemObjectiveFirst[97663] = true
QuestieCorrections.killCreditObjectiveFirst[98386] = true

-- Static Corrections: shared by all characters and folded in during Generation.
function ForeverQuestFixes:Load()
    local questKeys = QuestieDB.questKeys
    local zoneIDs = ZoneDB.zoneIDs
    local raceIDs = QuestieDB.raceKeys
    local classIDs = QuestieDB.classKeys
    local sortKeys = QuestieDB.sortKeys
    local specialFlags = QuestieDB.specialFlags
    local profKeys = QuestieProfessions.professionKeys
    local specKeys = QuestieProfessions.specializationKeys
    local factionIDs = QuestieDB.factionIDs
    local rankKeys = QuestieProfessions.rankNames
    local questFlags = QuestieDB.questFlags

    return {
        [19] = { -- Tharil'zun
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {20,98387},
            [questKeys.nextQuestInChain] = 0,
        },
        [20] = { -- Blackrock Menace
            [questKeys.nextQuestInChain] = 0,
        },
        [76] = { -- The Jasperlode Mine
            [questKeys.triggerEnd] = {"Scout through the Jasperlode Mine", {[zoneIDs.ELWYNN_FOREST] = {{61.93,53.16}}}},
        },
        [89] = { -- The Everstill Bridge
            [questKeys.nextQuestInChain] = 98386,
        },
        [99] = { -- Arugal's Folly
            [questKeys.nextQuestInChain] = 98298,
        },
        [115] = { -- Shadow Magic
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {20,98387},
        },
        [151] = { -- Poor Old Blanchy
            [questKeys.startedBy_remove] = {nil,{696264}},
        },
        [169] = { -- WANTED: Gath'Ilzogg
            [questKeys.name] = "WANTED: Gath'Ilzogg",
        },
        [176] = { -- WANTED: "Hogger"
            [questKeys.name] = "WANTED: \"Hogger\"",
        },
        [180] = { -- WANTED: Lieutenant Fangore
            [questKeys.name] = "WANTED: Lieutenant Fangore",
        },
        [205] = { -- Troll Witchery
            [questKeys.nextQuestInChain] = 95786,
        },
        [263] = { -- In Defense of the King's Lands
            [questKeys.nextQuestInChain] = 0,
        },
        [273] = { -- Resupplying the Excavation
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,nil,nil,nil,{{{1379,2057},15885,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [275] = { -- Blisters on The Land
            [questKeys.nextQuestInChain] = 98283,
        },
        [286] = { -- Return the Statuette
            [questKeys.nextQuestInChain] = 98189, -- unverified: only the Wowhead series places 98189 after this quest
        },
        [287] = { -- Frostmane Hold
            [questKeys.triggerEnd] = {"Fully explore Frostmane Hold",{[zoneIDs.DUN_MOROGH]={{21.2,54}}}},
            [questKeys.disabledByQuest] = 420,
            [questKeys.nextQuestInChain] = 0,
        },
        [291] = { -- The Reports
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {287,98323},
        },
        [299] = { -- Uncovering the Past
            [questKeys.nextQuestInChain] = 98216,
        },
        [304] = { -- A Grim Task
            [questKeys.breadcrumbs] = {472},
        },
        [305] = { -- In Search of The Excavation Team
            [questKeys.breadcrumbs] = {98461},
        },
        [324] = { -- The Lost Ingots
            [questKeys.exclusiveTo] = {526},
        },
        [334] = { -- Package for Thurman
            [questKeys.disabledByQuest] = 333,
        },
        [339] = { -- Chapter I
            [questKeys.preQuestSingle] = {},
        },
        [340] = { -- Chapter II
            [questKeys.preQuestSingle] = {},
        },
        [341] = { -- Chapter III
            [questKeys.preQuestSingle] = {},
        },
        [342] = { -- Chapter IV
            [questKeys.preQuestSingle] = {},
        },
        [356] = { -- Rear Guard Patrol
            [questKeys.nextQuestInChain] = 99156,
        },
        [364] = { -- The Mindless Ones
            [questKeys.nextQuestInChain] = 3901,
        },
        [376] = { -- The Damned
            [questKeys.nextQuestInChain] = 0,
        },
        [379] = { -- Slake That Thirst
            [questKeys.nextQuestInChain] = 654,
        },
        [398] = { -- WANTED: Maggot Eye
            [questKeys.name] = "WANTED: Maggot Eye",
        },
        [410] = { -- The Dormant Shade
            [questKeys.exclusiveTo] = {},
            [questKeys.preQuestSingle] = {},
        },
        [420] = { -- Senir's Observations
            [questKeys.finishedBy_remove] = {{265813}},
        },
        [425] = { -- Ivar the Foul
            [questKeys.preQuestSingle] = {91921},
        },
        [430] = { -- Return to Quinn
            [questKeys.nextQuestInChain] = 91920,
        },
        [431] = { -- Candles of Beckoning
            [questKeys.exclusiveTo] = {},
            [questKeys.preQuestSingle] = {},
        },
        [451] = { -- A Recipe For Death
            [questKeys.nextQuestInChain] = 95216,
        },
        [465] = { -- Nek'rosh's Gambit
            [questKeys.nextQuestInChain] = 0,
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {464,98221},
        },
        [469] = { -- Daily Delivery
            [questKeys.nextQuestInChain] = 484,
            [questKeys.breadcrumbForQuestId] = 484,
        },
        [472] = { -- Fall of Dun Modr
            [questKeys.nextQuestInChain] = 304,
            [questKeys.breadcrumbForQuestId] = 304,
        },
        [479] = { -- Ambermill Investigations
            [questKeys.nextQuestInChain] = 0,
        },
        [480] = { -- The Weaver
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {479,95981},
        },
        [484] = { -- Young Crocolisk Skins
            [questKeys.breadcrumbs] = {469},
        },
        [490] = { -- Bounty: Gnarlpine Furbolg
            [questKeys.name] = "Bounty: Gnarlpine Furbolg",
            [questKeys.startedBy] = {{2155}},
            [questKeys.finishedBy] = {{2155}},
            [questKeys.requiredLevel] = 5,
            [questKeys.questLevel] = 8,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Shayla Nightbreeze on the road outside of Darnassus wants you to bring her 15 Gnarlpine Fangs."},
            [questKeys.objectives] = {nil,nil,{{5220}}},
            [questKeys.zoneOrSort] = zoneIDs.TELDRASSIL,
            [questKeys.questFlags] = 8,
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 100}},
        },
        [526] = { -- Lightforge Ingots
            [questKeys.preQuestSingle] = {321},
            [questKeys.exclusiveTo] = {324},
            [questKeys.nextQuestInChain] = 322,
        },
        [536] = { -- Down the Coast
            [questKeys.breadcrumbs] = {98219},
        },
        [544] = { -- Prison Break In
            [questKeys.nextQuestInChain] = 0,
        },
        [545] = { -- Dalaran Patrols
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {544,93680},
            [questKeys.zoneOrSort] = zoneIDs.ALTERAC_MOUNTAINS,
            [questKeys.nextQuestInChain] = 92434,
        },
        [555] = { -- Soothing Turtle Bisque
            [questKeys.exclusiveTo] = {7321},
        },
        [569] = { -- The Defense of Grom'gol
            [questKeys.nextQuestInChain] = 97386,
        },
        [583] = { -- Welcome to the Jungle
            [questKeys.nextQuestInChain] = 0,
        },
        [590] = { -- A Rogue's Deal
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{6784}}},
        },
        [611] = { -- The Curse of the Tides
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Destroy the Altar"), 0, {{"object", 2576}}}},
        },
        [614] = { -- The Captain's Chest
            [questKeys.exclusiveTo] = {8551},
        },
        [615] = { -- The Captain's Cutlass
            [questKeys.preQuestSingle] = {8552},
            [questKeys.exclusiveTo] = {8553},
        },
        [618] = { -- Facing Negolash
            [questKeys.preQuestSingle] = {615,8553},
            [questKeys.exclusiveTo] = {8554},
        },
        [629] = { -- The Vile Reef
            [questKeys.nextQuestInChain] = 95748,
        },
        [656] = { -- Summoning the Princess
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Summon Myzrael"), 0, {{"object", 138492}}}},
        },
        [684] = { -- WANTED: Marez Cowl
            [questKeys.name] = "WANTED: Marez Cowl",
        },
        [685] = { -- WANTED: Otto and Falconcrest
            [questKeys.name] = "WANTED: Otto and Falconcrest",
        },
        [747] = { -- The Hunt Begins
            [questKeys.nextQuestInChain] = 750,
        },
        [760] = { -- Wildmane Cleansing
            [questKeys.nextQuestInChain] = 98435,
        },
        [808] = { -- Minshina's Skull
            [questKeys.disabledByQuest] = 805,
        },
        [823] = { -- Report to Orgnil
            [questKeys.disabledByQuest] = 805,
        },
        [826] = { -- Zalazane
            [questKeys.disabledByQuest] = 805,
        },
        [841] = { -- Another Power Source?
            [questKeys.exclusiveTo] = {},
            [questKeys.availableUntilCompleted] = 654,
        },
        [932] = { -- Twisted Hatred
            [questKeys.nextQuestInChain] = 98403,
        },
        [934] = { -- Crown of the Earth
            [questKeys.exclusiveTo] = {7383},
        },
        [935] = { -- Crown of the Earth
            [questKeys.nextQuestInChain] = 98046,
        },
        [937] = { -- The Enchanted Glade
            [questKeys.nextQuestInChain] = 98392,
        },
        [940] = { -- Teldrassil
            [questKeys.startedBy] = {nil,{673378}},
            [questKeys.preQuestSingle] = {98398},
        },
        [952] = { -- Grove of the Ancients
            [questKeys.zoneOrSort] = zoneIDs.DARKSHORE,
        },
        [971] = { -- Knowledge in the Deeps
            [questKeys.disabledByQuest] = 968,
            [questKeys.requiredLevel] = 18,
        },
        [976] = { -- Supplies to Auberdine
            [questKeys.triggerEnd] = {"Protect Feero Ironhand", {[zoneIDs.ASHENVALE] = {{29.5,16.8}}}},
        },
        [982] = { -- Deep Ocean, Vast Sea
            [questKeys.breadcrumbs_add] = {97894},
        },
        [1045] = { -- Raene's Cleansing
            [questKeys.objectives] = {{{3932}},nil,{{5388}}},
        },
        [1046] = { -- Raene's Cleansing
            [questKeys.objectives] = {nil,nil,{{5462}}},
        },
        [1049] = { -- Compendium of the Fallen
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE - raceIDs.UNDEAD,
        },
        [1070] = { -- On Guard in Stonetalon
            [questKeys.breadcrumbForQuestId] = 0,
        },
        [1079] = { -- Covert Ops - Alpha
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Place the NG-5 Explosives (Blue)"), 0, {{"object", 19591}}}},
        },
        [1080] = { -- Covert Ops - Beta
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Place the NG-5 Explosives (Red)"), 0, {{"object", 19600}}}},
        },
        [1085] = { -- On Guard in Stonetalon
            [questKeys.preQuestSingle] = {1070},
            [questKeys.breadcrumbs] = {},
        },
        [1086] = { -- The Flying Machine Airport
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{19594}}},
        },
        [1119] = { -- Zanzil's Mixture and a Fool's Stout
            [questKeys.childQuests] = {},
        },
        [1122] = { -- Report Back to Fizzlebub
            [questKeys.nextQuestInChain] = 0,
            [questKeys.preQuestSingle] = {1120,1121},
        },
        [1127] = { -- Fool's Stout
            [questKeys.parentQuest] = 0,
        },
        [1148] = { -- Parts of the Swarm
            [questKeys.preQuestSingle] = {},
            [questKeys.availableStartingWith] = 1147,
        },
        [1149] = { -- Test of Faith
            [questKeys.triggerEnd] = {},
        },
        [1171] = { -- The Brood of Onyxia
            [questKeys.exclusiveTo] = {}, -- most likely a blizzard spaghetti
        },
        [1173] = { -- Challenge Overlord Mok'Morokk
            [questKeys.objectives] = {{{4500}}},
            [questKeys.triggerEnd] = {},
        },
        [1203] = { -- Jarl Needs a Blade
            [questKeys.exclusiveTo] = {81570},
        },
        [1205] = { -- Deadmire
            [questKeys.nextQuestInChain] = 97378,
        },
        [1273] = { -- Questioning Reethe
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{4980,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [1276] = { -- The Black Shield
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {1273,1323},
        },
        [1369] = { -- Broken Tears
            [questKeys.nextQuestInChain] = 92743,
        },
        [1373] = { -- Ongeku
            [questKeys.nextQuestInChain] = 93034,
        },
        [1389] = { -- Draenethyst Crystals
            [questKeys.nextQuestInChain] = 93464,
        },
        [1432] = { -- Alliance Relations
            [questKeys.nextQuestInChain] = 0,
        },
        [1434] = { -- Befouled by Satyr
            [questKeys.nextQuestInChain] = 0,
        },
        [1462] = { -- Earth Sapta
            [questKeys.preQuestSingle] = {1517,1520},
        },
        [1463] = { -- Earth Sapta
            [questKeys.preQuestSingle] = {1517,1520},
        },
        [1472] = { -- Devourer of Souls
            [questKeys.questLevel] = 20,
        },
        [1474] = { -- The Binding
            [questKeys.exclusiveTo] = {},
        },
        [1476] = { -- Hearts of the Pure
            [questKeys.exclusiveTo] = {},
            [questKeys.questLevel] = 20,
        },
        [1486] = { -- Deviate Hides
            [questKeys.startedBy_remove] = {nil,{659159}},
        },
        [1507] = { -- Devourer of Souls
            [questKeys.questLevel] = 20,
        },
        [1508] = { -- Blind Cazul
            [questKeys.exclusiveTo] = {},
            [questKeys.questLevel] = 20,
        },
        [1509] = { -- News of Dogran
            [questKeys.exclusiveTo] = {},
        },
        [1510] = { -- News of Dogran
            [questKeys.exclusiveTo] = {},
        },
        [1511] = { -- Ken'zigla's Draught
            [questKeys.exclusiveTo] = {},
        },
        [1512] = { -- Love's Gift
            [questKeys.exclusiveTo] = {},
        },
        [1513] = { -- The Binding
            [questKeys.exclusiveTo] = {},
        },
        [1515] = { -- Dogran's Captivity
            [questKeys.exclusiveTo] = {},
        },
        [1516] = { -- Call of Earth
            [questKeys.exclusiveTo] = {1519,92466,94373},
        },
        [1517] = { -- Call of Earth
            [questKeys.preQuestSingle] = {1516,1519,92466,94373},
            [questKeys.exclusiveTo] = {1520,92467,94374},
        },
        [1518] = { -- Call of Earth
            [questKeys.preQuestSingle] = {1517,1520,92467,94374},
            [questKeys.exclusiveTo] = {1521,92468,94375},
        },
        [1519] = { -- Call of Earth
            [questKeys.exclusiveTo] = {1516,92466,94373},
        },
        [1520] = { -- Call of Earth
            [questKeys.preQuestSingle] = {1516,1519,92466,94373},
            [questKeys.exclusiveTo] = {1517,92467,94374},
        },
        [1521] = { -- Call of Earth
            [questKeys.preQuestSingle] = {1517,1520,92467,94374},
            [questKeys.exclusiveTo] = {1518,92468,94375},
            [questKeys.childQuests] = {},
        },
        [1524] = { -- Call of Fire
            [questKeys.exclusiveTo] = {97243},
        },
        [1531] = { -- Call of Air
            [questKeys.exclusiveTo] = {1532,96136},
            [questKeys.nextQuestInChain] = 79360,
        },
        [1532] = { -- Call of Air
            [questKeys.exclusiveTo] = {1531,96136},
            [questKeys.nextQuestInChain] = 79360,
        },
        [1578] = { -- Supplying the Front
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 25},
        },
        [1582] = { -- Moonglow Vest
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 65},
        },
        [1618] = { -- Gearing Redridge
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 35},
        },
        [1638] = { -- A Warrior's Training
            [questKeys.nextQuestInChain] = 0,
            [questKeys.breadcrumbForQuestId] = 0,
        },
        [1639] = { -- Bartleby the Drunk
            [questKeys.breadcrumbs] = {},
        },
        [1657] = { -- Stinking Up Southshore
            [questKeys.objectives] = {{{15415,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [1661] = { -- The Tome of Nobility
            [questKeys.breadcrumbs] = {4485,4486},
            [questKeys.exclusiveTo] = {},
        },
        [1712] = { -- Cyclonian
            [questKeys.breadcrumbs] = {1791},
        },
        [1716] = { -- Devourer of Souls
            [questKeys.questLevel] = 20,
        },
        [1791] = { -- The Windwatcher
            [questKeys.breadcrumbForQuestId] = 1712,
        },
        [1799] = { -- Fragments of the Orb of Orahil
            [questKeys.nextQuestInChain] = 0,
            [questKeys.preQuestSingle] = {},
        },
        [1842] = { -- Satyr Hooves
            [questKeys.preQuestSingle] = {1848},
        },
        [1883] = { -- Speak with Un'thuwa
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [1918] = { -- The Befouled Element
            [questKeys.availableStartingWith] = 25,
        },
        [2300] = { -- SI:7
            [questKeys.nextQuestInChain] = 0,
        },
        [2519] = { -- The Temple of the Moon
            [questKeys.breadcrumbs] = {98391},
        },
        [2623] = { -- The Swamp Talker
            [questKeys.nextQuestInChain] = 2801,
        },
        [2750] = { -- A Bad Egg
            [questKeys.questLevel] = 60,
        },
        [2758] = { -- The Origins of Smithing
            [questKeys.exclusiveTo] = {80241},
        },
        [2783] = { -- Petty Squabbles
            [questKeys.nextQuestInChain] = 2801,
        },
        [2841] = { -- Rig Wars
            [questKeys.disabledByQuest] = 0,
        },
        [2849] = { -- Wild Leather Vest
            [questKeys.exclusiveTo] = {82657},
        },
        [2856] = { -- Wild Leather Vest
            [questKeys.exclusiveTo] = {82656},
        },
        --[[[2861] = { -- Tabetha's Task -- Tauren Hunter on discord wasn't able to take the breadcrumb in WoWF. No followup done or ZF quests.
        },]]
        [2932] = { -- Grim Message
            [questKeys.requiredSourceItems] = {9319,9320},
        },
        [2933] = { -- Venom Bottles
            [questKeys.startedBy] = {nil,{142702,142703,142704,142705,142706,142707,142708,142709,142710,142711,142712,142713,142714}},
        },
        [2936] = { -- The Spider God
            [questKeys.objectives] = {nil,{{142715}}},
            [questKeys.triggerEnd] = {},
        },
        [3450] = { -- An Easy Pickup
            [questKeys.preQuestSingle] = {},
        },
        [3505] = { -- Betrayed
            [questKeys.finishedBy] = {{247449}},
            [questKeys.preQuestSingle] = {},
            [questKeys.nextQuestInChain] = 91497,
        },
        [3568] = { -- Seeping Corruption
            [questKeys.requiredSourceItems] = {10687,10688,10689,10690},
        },
        [3631] = { -- Summon Felsteed
            [questKeys.breadcrumbForQuestId] = 4490,
        },
        [3639] = { -- Show Your Work
            [questKeys.reputationReward] = {},
        },
        [3641] = { -- Show Your Work
            [questKeys.reputationReward] = {},
            [questKeys.exclusiveTo] = {3638,3639,3643},
        },
        [3643] = { -- Show Your Work
            [questKeys.reputationReward] = {},
            [questKeys.exclusiveTo] = {3638,3639,3641},
        },
        [3842] = { -- A Short Incubation
            [questKeys.objectivesText] = {"Bring 2 Elixirs of Lesser Fortitude to Quentin in Thousand Needles."},
        },
        [3912] = { -- Meet at the Grave
            [questKeys.triggerEnd] = {"Videre Elixir Used at Gravestone",{[zoneIDs.TANARIS] = {{53.82,29.07}}}},
        },
        [3982] = { -- What Is Going On?
            [questKeys.specialFlags] = specialFlags.NONE,
        },
        [4001] = { -- What Is Going On?
            [questKeys.preQuestSingle] = {3982},
        },
        [4182] = { -- Dragonkin Menace
            [questKeys.objectives] = {{{7047},{7040},{7041},{7044}}},
        },
        [4485] = { -- The Tome of Nobility
            [questKeys.nextQuestInChain] = 1661,
            [questKeys.breadcrumbForQuestId] = 1661,
            [questKeys.exclusiveTo] = {4486},
        },
        [4486] = { -- The Tome of Nobility
            [questKeys.nextQuestInChain] = 1661,
            [questKeys.breadcrumbForQuestId] = 1661,
            [questKeys.exclusiveTo] = {4485},
        },
        [4487] = { -- Summon Felsteed
            [questKeys.breadcrumbForQuestId] = 4490,
        },
        [4488] = { -- Summon Felsteed
            [questKeys.breadcrumbForQuestId] = 4490,
        },
        [4489] = { -- Summon Felsteed
            [questKeys.breadcrumbForQuestId] = 4490,
        },
        [4490] = { -- Summon Felsteed
            [questKeys.breadcrumbs] = {3631,4487,4488,4489},
        },
        [4506] = { -- Corrupted Sabers
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{9937,nil,Questie.ICON_TYPE_TALK}}},
        },
        [4729] = { -- Kibler's Exotic Pets
            [questKeys.extraObjectives] = {},
        },
        [4735] = { -- Egg Collection
            [questKeys.objectives] = {nil,nil,{{12241}}},
        },
        [4763] = { -- The Blackwood Corrupted
            [questKeys.extraObjectives] = {
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Summon Xabraxxis once you have the required items from the Blackwood Stores."), 0, {{"object", 176705}}},
                {nil, Questie.ICON_TYPE_SLAY, l10n("Kill Xabraxxis"), 0, {{"monster", 10373}}},
            },
        },
        [4771] = { -- Dawn's Gambit
            [questKeys.preQuestSingle] = {5522},
        },
        [4882] = { -- Guarding Secrets
            [questKeys.preQuestSingle] = {},
            [questKeys.availableStartingWith] = 4721,
        },
        [4903] = { -- Warlord's Command
            [questKeys.availableStartingWith] = 98325,
        },
        [4921] = { -- Lost in Battle
            [questKeys.nextQuestInChain] = 95774,
        },
        [4941] = { -- Eitrigg's Wisdom
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{3144,nil,Questie.ICON_TYPE_TALK}}},
        },
        [5096] = { -- Scarlet Diversions
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{176210}}},
        },
        [5128] = { -- Words of the High Chief
            [questKeys.nextQuestInChain] = 7741,
        },
        [5141] = { -- Dragonscale Leatherworking
            [questKeys.reputationReward] = {},
        },
        [5143] = { -- Tribal Leatherworking
            [questKeys.reputationReward] = {},
        },
        [5144] = { -- Elemental Leatherworking
            [questKeys.reputationReward] = {},
        },
        [5145] = { -- Dragonscale Leatherworking
            [questKeys.reputationReward] = {},
        },
        [5146] = { -- Elemental Leatherworking
            [questKeys.reputationReward] = {},
        },
        [5147] = { -- WANTED: Arnak Grimtotem
            [questKeys.name] = "WANTED: Arnak Grimtotem",
        },
        [5148] = { -- Tribal Leatherworking
            [questKeys.reputationReward] = {},
        },
        [5154] = { -- The Annals of Darrowshire
            [questKeys.nextQuestInChain] = 5210,
        },
        [5226] = { -- Return to Chillwind Point
            [questKeys.nextQuestInChain] = 5237,
        },
        [5236] = { -- Return to the Bulwark
            [questKeys.nextQuestInChain] = 5238,
        },
        [5244] = { -- The Ruins of Kel'Theril
            [questKeys.preQuestGroup] = {},
        },
        [5283] = { -- The Art of the Armorsmith
            [questKeys.exclusiveTo] = {5284,85713},
        },
        [5284] = { -- The Way of the Weaponsmith
            [questKeys.exclusiveTo] = {5283,82662},
        },
        [5301] = { -- The Art of the Armorsmith
            [questKeys.exclusiveTo] = {5302,85712},
        },
        [5305] = { -- Sweet Serenity
            [questKeys.exclusiveTo] = {5306,5307,8869},
        },
        [5306] = { -- Snakestone of the Shadow Huntress
            [questKeys.exclusiveTo] = {5305,5307},
        },
        [5307] = { -- Corruption
            [questKeys.exclusiveTo] = {5305,5306},
        },
        [5321] = { -- The Sleeper Has Awakened
            [questKeys.objectives] = {},
            [questKeys.triggerEnd] = {"Escort Kerlonian Evershade on the road south to his bag",{[zoneIDs.DARKSHORE] = {{42,90.5}}}},
        },
        [5381] = { -- Hand of Iruxos
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Destroy the Hand of Iruxos Crystal"), 0, {{"object", 176581}}}},
        },
        [5386] = { -- Catch of the Day
            [questKeys.requiredSourceItems] = {13545},
        },
        [5482] = { -- Doom Weed
            [questKeys.nextQuestInChain] = 99142,
        },
        [5504] = { -- Mantles of the Dawn
            [questKeys.reputationReward] = {{529,100}},
        },
        [5511] = { -- The Key to Scholomance
            [questKeys.startedBy] = {{11057}},
            [questKeys.finishedBy] = {{11057}},
        },
        [5531] = { -- Betina Bigglezink
            [questKeys.nextQuestInChain] = 0,
        },
        [5542] = { -- Demon Dogs
            [questKeys.nextQuestInChain] = 0,
        },
        [5543] = { -- Blood Tinged Skies
            [questKeys.nextQuestInChain] = 0,
        },
        [5544] = { -- Carrion Grubbage
            [questKeys.nextQuestInChain] = 0,
        },
        [5581] = { -- Portals of the Legion
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Open the portal"), 0, {{"object", 177243},{"object", 177365},{"object", 177366},{"object", 177367},{"object", 177368},{"object", 177369},{"object", 177397},{"object", 177398},{"object", 177399},{"object", 177400}}}},
        },
        [5635] = { -- Desperate Prayer
            [questKeys.requiredRaces] = raceIDs.DWARF,
        },
        [5637] = { -- Desperate Prayer
            [questKeys.requiredRaces] = raceIDs.DWARF,
        },
        [5638] = { -- Desperate Prayer
            [questKeys.requiredRaces] = raceIDs.DWARF,
        },
        [5639] = { -- Desperate Prayer
            [questKeys.requiredRaces] = raceIDs.DWARF,
        },
        [5640] = { -- Desperate Prayer
            [questKeys.requiredRaces] = raceIDs.DWARF,
        },
        [5641] = { -- Chastise
            [questKeys.name] = "Chastise",
        },
        [5644] = { -- Dark Sacrifice
            [questKeys.name] = "Dark Sacrifice",
        },
        [5645] = { -- Chastise
            [questKeys.name] = "Chastise",
        },
        [5646] = { -- Dark Sacrifice
            [questKeys.name] = "Dark Sacrifice",
        },
        [5647] = { -- Chastise
            [questKeys.name] = "Chastise",
        },
        [5679] = { -- Dark Sacrifice
            [questKeys.name] = "Dark Sacrifice",
        },
        [5713] = { -- One Shot.  One Kill.
            [questKeys.name] = "One Shot.  One Kill.",
        },
        [5725] = { -- The Power to Destroy...
            [questKeys.startedBy_remove] = {nil,{658924}},
        },
        [6022] = { -- To Kill With Purpose
            [questKeys.disabledByQuest] = 5961,
        },
        [6031] = { -- Runecloth
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD_AZSHARA,
        },
        [6032] = { -- Sacred Cloth
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD_AZSHARA,
        },
        [6042] = { -- Un-Life's Little Annoyances
            [questKeys.disabledByQuest] = 5961,
        },
        [6063] = { -- Taming the Beast
            [questKeys.exclusiveTo] = {94013},
        },
        [6126] = { -- Lessons Anew
            [questKeys.startedBy_add] = {{262560}},
        },
        [6133] = { -- The Ranger Lord's Behest
            [questKeys.disabledByQuest] = 5961,
        },
        [6146] = { -- Nathanos' Ruse
            [questKeys.requiredSourceItems] = {15875},
        },
        [6382] = { -- The Ashenvale Hunt
            [questKeys.availableUntilCompleted] = 0,
        },
        [6403] = { -- The Great Masquerade
            [questKeys.exclusiveTo] = {99435},
        },
        [6481] = { -- Earthen Arise
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Summon Goggeroc"), 0, {{"object", 178145}}}},
        },
        [6501] = { -- The Dragon's Eye
            [questKeys.preQuestSingle] = {6403,99435},
        },
        [6564] = { -- Allegiance to the Old Gods
            [questKeys.preQuestSingle] = {},
            [questKeys.availableStartingWith] = 6563,
        },
        [6566] = { -- What the Wind Carries
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{4949,nil,Questie.ICON_TYPE_TALK}}},
        },
        [6621] = { -- King of the Foulweald
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_SLAY, l10n("Kill Chief Murgut"), 0, {{"monster", 12918}}}},
        },
        [6622] = { -- Triage
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,nil,nil,nil,{{{12923,12924,12925},12923,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [6624] = { -- Triage
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,nil,nil,nil,{{{12936,12937,12938},12936,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [6627] = { -- Test of Lore
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{4489,nil,Questie.ICON_TYPE_TALK}}},
        },
        [6628] = { -- Test of Lore
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{4488,nil,Questie.ICON_TYPE_TALK}}},
        },
        [6641] = { -- Vorsha the Lasher
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Put the fire out"), 0, {{"object", 178247}}}},
            [questKeys.objectives] = {{{12940}}},
            [questKeys.triggerEnd] = {},
        },
        [6922] = { -- Baron Aquanis
            [questKeys.availableStartingWith] = 6921,
        },
        [6983] = { -- You're a Mean One...
            [questKeys.questLevel] = 60,
        },
        [7029] = { -- Vyletongue Corruption
            [questKeys.exclusiveTo] = {7041},
        },
        [7041] = { -- Vyletongue Corruption
            [questKeys.exclusiveTo] = {7029},
        },
        [7043] = { -- You're a Mean One...
            [questKeys.questLevel] = 60,
        },
        [7064] = { -- Corruption of Earth and Seed
            [questKeys.exclusiveTo] = {7065},
        },
        [7065] = { -- Corruption of Earth and Seed
            [questKeys.exclusiveTo] = {7064},
        },
        [7068] = { -- Shadowshard Fragments
            [questKeys.exclusiveTo] = {7070},
        },
        [7070] = { -- Shadowshard Fragments
            [questKeys.exclusiveTo] = {7068},
        },
        [7141] = { -- The Battle of Alterac
            [questKeys.requiredLevel] = 58,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{11946}}},
        },
        [7142] = { -- The Battle for Alterac
            [questKeys.requiredLevel] = 58,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{11948}}},
        },
        [7165] = { -- Earned Reverence
            [questKeys.exclusiveTo] = {7170},
        },
        [7170] = { -- Earned Reverence
            [questKeys.exclusiveTo] = {7165},
        },
        [7321] = { -- Soothing Turtle Bisque
            [questKeys.exclusiveTo] = {555},
        },
        [7383] = { -- Crown of the Earth
            [questKeys.exclusiveTo] = {934},
        },
        [7483] = { -- Libram of Rapidity
            [questKeys.requiredLevel] = 54,
            [questKeys.reputationReward] = {{factionIDs.SHEN_DRALAR,200}},
        },
        [7484] = { -- Libram of Focus
            [questKeys.requiredLevel] = 54,
            [questKeys.reputationReward] = {{factionIDs.SHEN_DRALAR,200}},
        },
        [7485] = { -- Libram of Protection
            [questKeys.requiredLevel] = 54,
            [questKeys.reputationReward] = {{factionIDs.SHEN_DRALAR,200}},
        },
        [7581] = { -- The Prison's Bindings
            [questKeys.nextQuestInChain] = 0,
        },
        [7582] = { -- The Prison's Casing
            [questKeys.nextQuestInChain] = 0,
        },
        [7637] = { -- Emphasis on Sacrifice
            [questKeys.exclusiveTo] = {97175},
        },
        [7638] = { -- Lord Grayson Shadowbreaker
            [questKeys.exclusiveTo] = {7670,97174},
        },
        [7639] = { -- To Show Due Judgment
            [questKeys.exclusiveTo] = {97177},
        },
        [7640] = { -- Exorcising Terrordale
            [questKeys.exclusiveTo] = {97176},
        },
        [7641] = { -- The Work of Grimand Elmore
            [questKeys.exclusiveTo] = {97178},
        },
        [7642] = { -- Collection of Goods
            [questKeys.exclusiveTo] = {97179},
        },
        [7643] = { -- Ancient Equine Spirit
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {7648},
            [questKeys.exclusiveTo] = {97182},
        },
        [7645] = { -- Manna-Enriched Horse Feed
            [questKeys.exclusiveTo] = {97186},
        },
        [7646] = { -- The Divination Scryer
            [questKeys.exclusiveTo] = {97184},
        },
        [7647] = { -- Judgment and Redemption
            [questKeys.exclusiveTo] = {97185},
        },
        [7648] = { -- Grimand's Finest Work
            [questKeys.exclusiveTo] = {97180},
        },
        [7670] = { -- Lord Grayson Shadowbreaker
            [questKeys.exclusiveTo] = {7638,97174},
        },
        [7741] = { -- Praise from the Emerald Circle <NYI> <TXT>
            [questKeys.startedBy] = {{10920}},
            [questKeys.finishedBy] = {{10920}},
            [questKeys.requiredLevel] = 52,
            [questKeys.questLevel] = 59,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {5128},
            [questKeys.zoneOrSort] = zoneIDs.FELWOOD,
            -- 6400 xp
        },
        [7790] = { -- River Ends
            [questKeys.name] = "River Ends",
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 8152,
        },
        [7834] = { -- A Donation of Silk
            [questKeys.name] = "A Donation of Silk",
        },
        [7840] = { -- Lard Lost His Lunch
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Open the basket"), 0, {{"object", 179910},}}},
        },
        [7905] = { -- The Darkmoon Faire
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [7926] = { -- The Darkmoon Faire
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [8105] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8120,8166,8167,8168,8169,8170,8171},
        },
        [8114] = { -- Control Four Bases
            [questKeys.preQuestSingle] = {8105},
        },
        [8120] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8166,8167,8168,8169,8170,8171},
        },
        [8151] = { -- The Hunter's Charm
            [questKeys.breadcrumbForQuestId] = 8153,
        },
        [8152] = { -- Rapid Escape
            [questKeys.name] = "Rapid Escape",
            [questKeys.finishedBy] = {{16284}},
            [questKeys.requiredLevel] = 53,
            [questKeys.questLevel] = 57,
            [questKeys.preQuestSingle] = {7790},
            [questKeys.nextQuestInChain] = 97986,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.EASTERN_PLAGUELANDS,
        },
        [8153] = { -- Courser Antlers
            [questKeys.breadcrumbs] = {8151},
        },
        [8166] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8120,8167,8168,8169,8170,8171},
        },
        [8167] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8120,8166,8168,8169,8170,8171},
        },
        [8168] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8120,8166,8167,8169,8170,8171},
        },
        [8169] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8120,8166,8167,8168,8170,8171},
        },
        [8170] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8120,8166,8167,8168,8169,8171},
        },
        [8171] = { -- The Battle for Arathi Basin!
            [questKeys.exclusiveTo] = {8105,8120,8166,8167,8168,8169,8170},
        },
        [8181] = { -- Confront Yeh'kinya
            [questKeys.zoneOrSort] = 19,
        },
        [8234] = { -- Sealed Azure Bag
            [questKeys.preQuestSingle] = {},
        },
        [8249] = { -- Junkboxes Needed
            [questKeys.zoneOrSort] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [8254] = { -- Cenarion Aid
            [questKeys.breadcrumbForQuestId] = 8255,
            [questKeys.nextQuestInChain] = 8255,
        },
        [8255] = { -- Of Coursers We Know
            [questKeys.preQuestSingle] = {},
            [questKeys.breadcrumbs] = {8254},
        },
        [8258] = { -- The Darkreaver Menace
            [questKeys.exclusiveTo] = {7668,97169},
        },
        [8316] = { -- Armaments of War
            [questKeys.reputationReward] = {{609,100}},
        },
        [8356] = { -- Flexing for Nougat
            [questKeys.objectivesText] = {"Do a flex emote at Innkeeper Allison, and in exchange you'll receive Stormwind Nougat!"},
        },
        [8376] = { -- Armaments of War
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [8380] = { -- Armaments of War
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [8409] = { -- Ruined Kegs
            [questKeys.requiredLevel] = 30,
        },
        [8414] = { -- Dispelling Evil
            [questKeys.preQuestSingle] = {},
        },
        [8467] = { -- Feathers for Nafien
            [questKeys.zoneOrSort] = zoneIDs.TIMBERMAW_HOLD,
        },
        [8469] = { -- Beads for Salfa
            [questKeys.zoneOrSort] = zoneIDs.TIMBERMAW_HOLD,
        },
        [8481] = { -- The Root of All Evil
            [questKeys.zoneOrSort] = zoneIDs.TIMBERMAW_HOLD,
        },
        [8484] = { -- The Brokering of Peace
            [questKeys.zoneOrSort] = zoneIDs.TIMBERMAW_HOLD,
        },
        [8485] = { -- The Brokering of Peace
            [questKeys.zoneOrSort] = zoneIDs.TIMBERMAW_HOLD,
        },
        [8551] = { -- The Captain's Chest
            [questKeys.exclusiveTo] = {614},
        },
        [8553] = { -- The Captain's Cutlass
            [questKeys.exclusiveTo] = {615},
        },
        [8554] = { -- Facing Negolash
            [questKeys.preQuestSingle] = {615,8553},
            [questKeys.exclusiveTo] = {618},
        },
        [8746] = { -- Metzen the Reindeer
            [questKeys.objectives] = {{{15664,nil,Questie.ICON_TYPE_TALK}},nil,{{21211}}},
        },
        [8762] = { -- Metzen the Reindeer
            [questKeys.objectives] = {{{15664,nil,Questie.ICON_TYPE_TALK}},nil,{{21211}}},
        },
        [8767] = { -- A Gently Shaken Gift
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [8905] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8906,8907,8908,8909,8910,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8906] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8907,8908,8909,8910,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8907] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8906,8908,8909,8910,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8908] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8906,8907,8909,8910,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8909] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8906,8907,8908,8910,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8910] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8906,8907,8908,8909,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8911] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8906,8907,8908,8909,8910,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8912] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8905,8906,8907,8908,8909,8910,8911,84147,84148,84149,84150,84151,84152,84153,84154,97447},
        },
        [8913] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8914,8915,8916,8917,8918,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8914] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8915,8916,8917,8918,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8915] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8914,8916,8917,8918,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8916] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8914,8915,8917,8918,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8917] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8914,8915,8916,8918,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8918] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8914,8915,8916,8917,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8919] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8914,8915,8916,8917,8918,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        [8920] = { -- An Earnest Proposition
            [questKeys.exclusiveTo] = {8913,8914,8915,8916,8917,8918,8919,84155,84156,84157,84158,84159,84160,84161,84162,97411},
        },
        -- Tier 0.5 (Dungeon Set 2) shared chain. Forever keeps the Era IDs here, but the new Deliana
        -- (230319) and Mokvar (230317) give and receive them, and they link to the Forever class hand-ins.
        [8922] = { -- A Supernatural Device
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.preQuestSingle] = {84147,84148,84149,84150,84151,84152,84153,84154,97447}, -- any Alliance "An Earnest Proposition"
        },
        [8923] = { -- A Supernatural Device
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.preQuestSingle] = {84155,84156,84157,84158,84159,84160,84161,84162,97411}, -- any Horde "An Earnest Proposition"
        },
        [8929] = { -- In Search of Anthion
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.preQuestSingle] = {84163,84164,84165,84166,84167,84168,84169,84170,97448}, -- any Alliance "Just Compensation"
        },
        [8930] = { -- In Search of Anthion
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.preQuestSingle] = {84171,84172,84173,84174,84175,84176,84177,84178,97412}, -- any Horde "Just Compensation"
        },
        [8945] = { -- Dead Man's Plea
            [questKeys.objectives] = {{{16031,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [8951] = { -- Anthion's Parting Words
            -- Forever's Anthion gives 84179-84194, 97413 and 97449 instead; traces never show this Era ID offered.
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8952] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8953] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8954] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8955] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8956] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8957] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8958] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8959] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [8960] = { -- Bodley's Unfortunate Fate
            -- Forever offers this to both factions (traces: from Mokvar and Deliana); Horde's Era 9032 is never offered.
            [questKeys.startedBy] = {{230317,230319}}, -- Mokvar, Deliana
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {84179,84180,84181,84182,84183,84184,84185,84186,84187,84188,84189,84190,84191,84192,84193,84194,97413,97449}, -- any "Anthion's Parting Words"
        },
        [8961] = { -- Three Kings of Flame
            -- Forever replaces the Cinder of Cynders (Silithus) with the Ash of Asharell from Executor Asharell in Burning Steppes.
            [questKeys.objectivesText] = {"Gather the Incendicite of Incendius, the Ember of Emberseer and the Ash of Asharell, along with a Hallowed Brazier, and return them to Bodley inside Blackrock Mountain."},
            [questKeys.objectives] = {nil,nil,{{21987},{21988},{279415},{22014}}}, -- Incendicite of Incendius, Ember of Emberseer, Ash of Asharell, Hallowed Brazier
            [questKeys.preQuestSingle] = {8960}, -- Bodley's Unfortunate Fate
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Summon Executor Asharell"), 3, {{"object", 670359}}}},
        },
        [8962] = { -- Components of Importance
            -- Bodley assigns this by class, not at random: traces show only these classes taking it.
            [questKeys.requiredClasses] = classIDs.WARRIOR + classIDs.MAGE,
            [questKeys.nextQuestInChain] = 8966, -- The Left Piece of Lord Valthalak's Amulet
        },
        [8963] = { -- Components of Importance
            -- Bodley assigns this by class, not at random. Warlock is not in the traces yet: Wowhead's class mask and a Wowhead comment put Warlocks here.
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.WARLOCK,
            [questKeys.nextQuestInChain] = 8967, -- The Left Piece of Lord Valthalak's Amulet
        },
        [8964] = { -- Components of Importance
            -- Bodley assigns this by class, not at random: traces show only these classes taking it.
            [questKeys.requiredClasses] = classIDs.HUNTER + classIDs.ROGUE,
            [questKeys.nextQuestInChain] = 8968, -- The Left Piece of Lord Valthalak's Amulet
        },
        [8965] = { -- Components of Importance
            -- Bodley assigns this by class, not at random: traces show only these classes taking it.
            [questKeys.requiredClasses] = classIDs.PALADIN + classIDs.PRIEST + classIDs.SHAMAN,
            [questKeys.nextQuestInChain] = 8969, -- The Left Piece of Lord Valthalak's Amulet
        },
        [8966] = { -- The Left Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.WARRIOR + classIDs.MAGE,
        },
        [8967] = { -- The Left Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.WARLOCK,
        },
        [8968] = { -- The Left Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.HUNTER + classIDs.ROGUE,
        },
        [8969] = { -- The Left Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.PALADIN + classIDs.PRIEST + classIDs.SHAMAN,
        },
        [8977] = { -- Return to Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
        },
        [8978] = { -- Return to Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
        },
        [8985] = { -- More Components of Importance
            -- Bodley assigns this by class, not at random: traces show only these classes taking it.
            [questKeys.requiredClasses] = classIDs.WARRIOR + classIDs.ROGUE,
            [questKeys.nextQuestInChain] = 8990, -- The Right Piece of Lord Valthalak's Amulet
        },
        [8986] = { -- More Components of Importance
            -- Bodley assigns this by class, not at random: traces show only these classes taking it.
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.PALADIN + classIDs.SHAMAN,
            [questKeys.nextQuestInChain] = 8989, -- The Right Piece of Lord Valthalak's Amulet
        },
        [8987] = { -- More Components of Importance
            -- Bodley assigns this by class, not at random: traces show only these classes taking it.
            [questKeys.requiredClasses] = classIDs.MAGE + classIDs.PRIEST,
            [questKeys.exclusiveTo] = {8985,8986,8988}, -- the other "More Components of Importance"
            [questKeys.nextQuestInChain] = 8991, -- The Right Piece of Lord Valthalak's Amulet
        },
        [8988] = { -- More Components of Importance
            -- Bodley assigns this by class, not at random. Warlock is not in the traces yet: it is the only class no other group takes.
            [questKeys.requiredClasses] = classIDs.HUNTER + classIDs.WARLOCK,
            [questKeys.exclusiveTo] = {8985,8986,8987}, -- the other "More Components of Importance"
            [questKeys.nextQuestInChain] = 8992, -- The Right Piece of Lord Valthalak's Amulet
        },
        [8989] = { -- The Right Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.PALADIN + classIDs.SHAMAN,
            [questKeys.requiredSourceItems] = {22046}, -- not placing the other pieces here so they don't pop misleading map icons
        },
        [8990] = { -- The Right Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.WARRIOR + classIDs.ROGUE,
            [questKeys.requiredSourceItems] = {22046}, -- not placing the other pieces here so they don't pop misleading map icons
        },
        [8991] = { -- The Right Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.MAGE + classIDs.PRIEST,
            [questKeys.requiredSourceItems] = {22046}, -- not placing the other pieces here so they don't pop misleading map icons
        },
        [8992] = { -- The Right Piece of Lord Valthalak's Amulet
            [questKeys.requiredClasses] = classIDs.HUNTER + classIDs.WARLOCK,
            [questKeys.requiredSourceItems] = {22046}, -- not placing the other pieces here so they don't pop misleading map icons
        },
        [8997] = { -- Back to the Beginning
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.exclusiveTo] = {8998},
        },
        [8998] = { -- Back to the Beginning
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.exclusiveTo] = {8997},
        },
        [9016] = { -- Anthion's Parting Words
            -- Forever's Anthion gives 84179-84194, 97413 and 97449 instead; traces never show this Era ID offered.
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [9017] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [9018] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [9019] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [9020] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [9021] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [9022] = { -- Anthion's Parting Words
            [questKeys.startedBy_remove] = {{16016}}, -- Anthion Harmon
        },
        [60860] = { -- Your Reward has Arrived!
            [questKeys.name] = "Your Reward has Arrived!",
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.exclusiveTo] = {60870},
            [questKeys.zoneOrSort] = sortKeys.SPECIAL,
        },
        [60870] = { -- A Special Gift
            [questKeys.name] = "A Special Gift",
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.exclusiveTo] = {60860},
            [questKeys.zoneOrSort] = sortKeys.SPECIAL,
        },
        [65593] = { -- Hearts of the Lovers
            [questKeys.exclusiveTo] = {},
        },
        [65597] = { -- The Binding
            [questKeys.exclusiveTo] = {},
        },
        [65601] = { -- Love Hurts
            [questKeys.exclusiveTo] = {},
        },
        [65604] = { -- The Binding
            [questKeys.exclusiveTo] = {},
        },
        [65610] = { -- Wish You Were Here
            [questKeys.exclusiveTo] = {},
        },
        [76156] = { -- Stalk With The Earthmother
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.nextQuestInChain] = 76160,
            [questKeys.objectives] = {nil,nil,{{206157}}},
            [questKeys.sourceItemId] = 206159,
        },
        [76160] = { -- Stalk With The Earthmother
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.preQuestSingle] = {76156},
            [questKeys.nextQuestInChain] = 76240,
            [questKeys.sourceItemId] = 206176,
            [questKeys.objectives] = {nil,nil,{{206175}}},
            [questKeys.requiredSourceItems] = {206170},
        },
        [76240] = { -- Stalk With The Earthmother
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.preQuestSingle] = {76160},
            [questKeys.sourceItemId] = 206344,
            [questKeys.objectives] = {nil,nil,{{206345}}},
            [questKeys.requiredSourceItems] = {6291},
        },
        [78088] = { -- A Strange Artifact
            [questKeys.nextQuestInChain] = 78089,
        },
        [78089] = { -- Advice From Stormwind
            [questKeys.preQuestSingle] = {78088},
            [questKeys.nextQuestInChain] = 78090,
        },
        [78090] = { -- A Second Opinion
            [questKeys.preQuestSingle] = {78089},
            [questKeys.nextQuestInChain] = 78091,
        },
        [78091] = { -- Earning Your Salt
            [questKeys.preQuestSingle] = {78090},
            [questKeys.nextQuestInChain] = 78092,
        },
        [78092] = { -- It Must Be Destroyed
            [questKeys.preQuestSingle] = {78091},
            [questKeys.nextQuestInChain] = 78093,
        },
        [78093] = { -- Return to Delgren
            [questKeys.preQuestSingle] = {78092},
        },
        [78124] = { -- Nar'thalas Almanac
            [questKeys.startedBy] = {{211022,211033},{409496}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209843}}},
        },
        [78127] = { -- The Dalaran Digest
            [questKeys.startedBy] = {{211022,211033},{409501}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209844}}},
        },
        [78132] = { -- Dragonslayer's Helm
            [questKeys.zoneOrSort] = sortKeys.WARRIOR,
        },
        [78133] = { -- Dragonslayer's Shield
            [questKeys.zoneOrSort] = sortKeys.WARRIOR,
        },
        [78134] = { -- Dragonslayer's Lance
            [questKeys.zoneOrSort] = sortKeys.WARRIOR,
        },
        [78142] = { -- Bewitchments and Glamours
            [questKeys.startedBy] = {{211022,211033},{409562}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209845}}},
        },
        [78143] = { -- Secrets of the Dreamers
            [questKeys.startedBy] = {{211022,211033},{409692}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209846}}},
        },
        [78145] = { -- Arcanic Systems Manual
            [questKeys.startedBy] = {{211022,211033},{409700}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209847}}},
        },
        [78146] = { -- Goaz Scrolls
            [questKeys.startedBy] = {{211022,211033},{409717}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209848}}},
        },
        [78147] = { -- Crimes Against Anatomy
            [questKeys.startedBy] = {{211022,211033},{409735}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209849}}},
        },
        [78148] = { -- Runes of the Sorcerer-Kings
            [questKeys.startedBy] = {{211022,211033},{409731}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209850}}},
        },
        [78149] = { -- Fury of the Land
            [questKeys.startedBy] = {{211022,211033},{409711}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{209851}}},
        },
        [78150] = { -- Friend of the Library
            [questKeys.startedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectivesText] = {"You will need to hand in 10 books to complete this quest, however you can hand 1 in at any time."},
        },
        [78261] = { -- The Horn of Xelthos
            [questKeys.requiredLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.nextQuestInChain] = 78307,
            [questKeys.childQuests] = {78270},
        },
        [78270] = { -- Goblin Lockpicks
            [questKeys.questLevel] = 23,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.parentQuest] = 78261,
        },
        [78307] = { -- The Horn of Xelthos
            [questKeys.startedBy] = {nil,{410369}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 23,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.preQuestSingle] = {78261},
            [questKeys.nextQuestInChain] = 78676,
        },
        [78676] = { -- The Eye of Bhossca
            [questKeys.preQuestSingle] = {78307},
            [questKeys.nextQuestInChain] = 78699,
        },
        [78699] = { -- The Eye of Bhossca
            [questKeys.startedBy] = {nil,{410369}},
            [questKeys.preQuestSingle] = {78676},
        },
        [78823] = { -- Terror of the Desert Skies
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 78830,
        },
        [78830] = { -- Terror of the Desert Skies
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {78823},
            [questKeys.requiredSourceItems] = {211273},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Place the Trapped Critter"), 0, {{"object", 413699}}}},
        },
        [79007] = { -- ... and that note you found
            [questKeys.startedBy] = {nil,{415106}},
            [questKeys.finishedBy] = {nil,{415107}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
            [questKeys.nextQuestInChain] = 79192,
        },
        [79008] = { -- ... and that note you found
            [questKeys.startedBy] = {nil,{415107}},
            [questKeys.finishedBy] = {nil,{415106,417072}}, -- alliance turns in at both
            [questKeys.zoneOrSort] = zoneIDs.WESTFALL,
            [questKeys.nextQuestInChain] = 79192,
        },
        [79091] = { -- Archmage Antonidas: The Unabridged Autobiography
            [questKeys.startedBy] = {{211022,211033},{386691}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{203754}}},
        },
        [79092] = { -- Archmage Theocritus' Research Journal
            [questKeys.startedBy] = {{211022,211033},{386759}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{203755}}},
        },
        [79093] = { -- Rumi of Gnomeregan: The Collected Works
            [questKeys.startedBy] = {{211022,211033},{408014}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{208860}}},
        },
        [79094] = { -- The Lessons of Ta'zo
            [questKeys.startedBy] = {{211022,211033},{405149}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{207972}}},
        },
        [79095] = { -- The Apothecary's Metaphysical Primer
            [questKeys.startedBy] = {{211022,211033},{405879}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{208185}}},
        },
        [79096] = { -- Ataeric: On Arcane Curiosities
            [questKeys.startedBy] = {{211022,211033},{410299}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{210177}}},
        },
        [79097] = { -- Baxtan: On Destructive Magics
            [questKeys.startedBy] = {{211022,211033},{407566}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 20,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{208800}}},
        },
        [79192] = { -- Stepping Stones
            [questKeys.startedBy] = {nil,{417072,424010}},
            [questKeys.preQuestSingle] = {79007,79008},
            [questKeys.nextQuestInChain] = 79980,
        },
        [79229] = { -- Highway Robbery
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 79235,
        },
        [79235] = { -- On the Lam
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {79229},
            [questKeys.nextQuestInChain] = 79236,
        },
        [79236] = { -- Cherry for Your Thoughts?
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {79235},
            [questKeys.nextQuestInChain] = 79242,
        },
        [79242] = { -- No Honor Among Thieves
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {{{215655,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.preQuestSingle] = {79236},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Use the Rowboat to reach the eastern shore."), 0, {{"object", 420054}}}},
            [questKeys.requiredSourceItems] = {212347},
        },
        [79358] = { -- Storm, Earth, and Fire
            [questKeys.preQuestSingle] = {96264},
            [questKeys.nextQuestInChain] = 96135,
        },
        [79360] = { -- Elemental Aid
            [questKeys.preQuestSingle] = {1531,1532,96136},
            [questKeys.nextQuestInChain] = 79364,
        },
        [79361] = { -- Storm, Earth, and Fire
            [questKeys.preQuestSingle] = {79364},
            [questKeys.nextQuestInChain] = 79366,
        },
        [79362] = { -- Grant's Shield
            [questKeys.startedBy] = {nil,nil,{281147}},
            [questKeys.finishedBy] = {{268}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [79363] = { -- Silvia's Sword
            [questKeys.startedBy] = {nil,nil,{281145}},
            [questKeys.finishedBy] = {{268}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [79364] = { -- Eyes on the Sky
            [questKeys.preQuestSingle] = {79360},
            [questKeys.exclusiveTo] = {98338},
            [questKeys.nextQuestInChain] = 79361,
        },
        [79365] = { -- With Wind Beneath Your Wings
            [questKeys.requiredRaces] = raceIDs.ORC + raceIDs.TAUREN,
        },
        [79366] = { -- Heed My Call
            [questKeys.preQuestSingle] = {79361},
            [questKeys.exclusiveTo] = {96135},
            [questKeys.nextQuestInChain] = 79442,
        },
        [79442] = { -- The Tempest's Weapons
            [questKeys.preQuestSingle] = {79366,96135},
            [questKeys.exclusiveTo] = {96016},
        },
        [79535] = { -- Basilisks: Should Petrification be Feared?
            [questKeys.startedBy] = {{211022,211033},{421526}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{213165}}},
        },
        [79536] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{211022,211033}},
            [questKeys.preQuestSingle] = {78150},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectivesText] = {"You will need to hand in 20 books to complete this quest, however you can hand 1 in at any time."},
        },
        [79624] = { -- Anyone Can Cook
            [questKeys.nextQuestInChain] = 79677,
        },
        [79677] = { -- A Quick Grocery Run
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {79624},
            [questKeys.nextQuestInChain] = 79678,
        },
        [79678] = { -- Taste Testing
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {79677},
        },
        [79939] = { -- The Broken Hammer
            [questKeys.nextQuestInChain] = 79940,
        },
        [79940] = { -- A Lost Brother
            [questKeys.preQuestSingle] = {79939},
        },
        [79945] = { -- Orders from the Grand Crusader
            [questKeys.nextQuestInChain] = 79946,
        },
        [79946] = { -- A Brother In Need
            [questKeys.preQuestSingle] = {79945},
        },
        [79947] = { -- Geomancy: The Stone-Cold Truth
            [questKeys.startedBy] = {{211022,211033},{423895}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215683}}},
        },
        [79948] = { -- Defensive Magics 101
            [questKeys.startedBy] = {{211022,211033},{423896}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215815}}},
        },
        [79949] = { -- A Web of Lies: Debunking Myths and Legends
            [questKeys.startedBy] = {{211022,211033},{423897}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215816}}},
        },
        [79950] = { -- Demons and You
            [questKeys.startedBy] = {{211022,211033},{423898}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215817}}},
        },
        [79951] = { -- Mummies: A Guide to the Unsavory Undead
            [questKeys.startedBy] = {{211022,211033},{423899}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215820}}},
        },
        [79952] = { -- RwlRwlRwlRwl!
            [questKeys.startedBy] = {{211022,211033},{423900}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215822}}},
        },
        [79953] = { -- A Ludite's Guide to Caring for Your Demonic Pet
            [questKeys.name] = "A Ludite's Guide to Caring for Your Demonic Pet",
            [questKeys.startedBy] = {{211022,211033},{423901}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{215824}}},
            [questKeys.zoneOrSort] = sortKeys.SPECIAL,
        },
        [79963] = { -- By The Light's Grace
            [questKeys.preQuestSingle] = {79946},
        },
        [79970] = { -- Aeonas the Vindicated
            [questKeys.preQuestSingle] = {79963},
        },
        [79974] = { -- Wet Job
            [questKeys.preQuestSingle] = {79980},
            [questKeys.nextQuestInChain] = 79975,
        },
        [79975] = { -- Eagle's Fist
            [questKeys.preQuestSingle] = {79974},
            [questKeys.nextQuestInChain] = 79976,
        },
        [79976] = { -- This Must Be The Place
            [questKeys.preQuestSingle] = {79975},
            [questKeys.zoneOrSort] = 1857,
        },
        [79980] = { -- Scramble
            [questKeys.preQuestSingle] = {79192},
            [questKeys.nextQuestInChain] = 79974,
        },
        [80001] = { -- Rekindle
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [80241] = { -- The Origins of Smithing
            [questKeys.exclusiveTo] = {2758},
        },
        [80411] = { -- The Talisman of Kazdor
            [questKeys.preQuestSingle] = {80526},
        },
        [80453] = { -- Best Laid Plans
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {80411},
        },
        [80454] = { -- One Last Drop
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {80453},
        },
        [80455] = { -- Biding Our Time
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {80454},
        },
        [80526] = { -- Fool Me Twice
            [questKeys.nextQuestInChain] = 80411,
        },
        [81570] = { -- Jarl Needs a Blade
            [questKeys.exclusiveTo] = {1203},
            [questKeys.preQuestSingle] = {1206},
        },
        [81762] = { -- Some Good News
            [questKeys.preQuestSingle] = {79970},
        },
        [81764] = { -- The Mysterious Merchant
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{221575,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.preQuestSingle] = {81762},
        },
        [81765] = { -- Elrick, Paladin of the Silver Hand
            [questKeys.preQuestSingle] = {81764},
        },
        [81885] = { -- The Ritual
            [questKeys.nextQuestInChain] = 82135,
        },
        [81900] = { -- The Burning Beast
            [questKeys.nextQuestInChain] = 81917,
        },
        [81917] = { -- Chains That Bind
            [questKeys.preQuestSingle] = {81900},
            [questKeys.nextQuestInChain] = 81919,
        },
        [81919] = { -- Brought to Heel
            [questKeys.preQuestSingle] = {81917},
        },
        [81924] = { -- Wisdom of the Guardians
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectives] = {{{221935},{221933},{221928}}},
            [questKeys.extraObjectives] = {
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Part 1: Read the message of the shrine"), 1, {{"object", 441948}}},
                {nil, Questie.ICON_TYPE_INTERACT, l10n("Part 2: Get shrunk and decurse it"), 1, {{"monster", 5240}}},
                {nil, Questie.ICON_TYPE_INTERACT, l10n("Part 3: Get poisoned and abolish it"), 1, {{"monster", 5245}}},
                {nil, Questie.ICON_TYPE_EVENT, l10n("Part 4: When buffed with the Mark of the Warden summon and defeat the Treant Avatar"), 1, {{"object", 441948}}},
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Part 1: Read the message of the shrine"), 2, {{"object", 441946}}},
                {nil, Questie.ICON_TYPE_INTERACT, l10n("Part 2: Cast Tranquility followed by Hurricane to summon the Moonkin Avatar and defeat him"), 2, {{"object", 441946}}},
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Part 1: Read the message of the shrine"), 3, {{"object", 441947}}},
                {nil, Questie.ICON_TYPE_INTERACT, l10n("Part 2: Kill the Child of Apa'ro to receive a Sacred Stag Heart"), 3, {{"monster", 222580}}},
                {nil, Questie.ICON_TYPE_EVENT, l10n("Part 3: Offer the Sacred Stag Heart and defeat the Hippogryph Avatar"), 3, {{"object", 441947}}},
            },
        },
        [81947] = { -- Sanguine Sorcery
            [questKeys.startedBy] = {{211022,211033},{441247}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220345}}},
        },
        [81949] = { -- Legends of the Tidesages
            [questKeys.startedBy] = {{211022,211033},{441248}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220346}}},
        },
        [81951] = { -- The Liminal and the Arcane
            [questKeys.name] = "The Liminal and the Arcane",
            [questKeys.startedBy] = {{211022,211033},{441249}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220347}}},
            [questKeys.zoneOrSort] = sortKeys.SPECIAL,
        },
        [81952] = { -- Everyday Etiquette
            [questKeys.startedBy] = {{211022,211033},{441250}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220348}}},
        },
        [81953] = { -- Stonewrought Design
            [questKeys.startedBy] = {{211022,211033},{441251}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220349}}},
        },
        [81954] = { -- Venomous Journeys
            [questKeys.startedBy] = {{211022,211033},{441252}},
            [questKeys.finishedBy] = {{211022,211033}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220350}}},
        },
        [81955] = { -- A Mind of Metal
            [questKeys.startedBy] = {{211022,211033},{441253}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220352}}},
        },
        [81956] = { -- Conjurer's Codex
            [questKeys.startedBy] = {{211022,211033},{441254}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{220353}}},
        },
        [82062] = { -- Ever After
            [questKeys.startedBy] = {{222530}},
        },
        [82135] = { -- The Price of Hope
            [questKeys.preQuestSingle] = {81885},
        },
        [82208] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{211022,211033}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectivesText] = {"You will need to hand in 25 books to complete this quest, however you can hand 1 in at any time."},
            [questKeys.preQuestSingle] = {79536},
        },
        [82656] = { -- Wild Leather Vest
            [questKeys.exclusiveTo] = {2856},
        },
        [82657] = { -- Wild Leather Vest
            [questKeys.exclusiveTo] = {2849},
        },
        [83934] = { -- Show Me the Money!
            [questKeys.objectives] = {nil,nil,{{226404}}},
            [questKeys.zoneOrSort] = 35, -- Booty Bay
        },
        [84135] = { -- Beach Bot
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 84137,
            [questKeys.zoneOrSort] = 987, -- Land's End Beach
        },
        [84137] = { -- Mechanical Romance
            [questKeys.startedBy_remove] = {nil,{456685}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {84135},
            [questKeys.nextQuestInChain] = 84138,
            [questKeys.zoneOrSort] = 2317, -- South Seas
        },
        [84138] = { -- Frosty Favors
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {84137},
            [questKeys.nextQuestInChain] = 84146,
            [questKeys.zoneOrSort] = 2317, -- South Seas
        },
        [84146] = { -- Red Bag Blues
            [questKeys.finishedBy_remove] = {nil,{457056}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {84138},
            [questKeys.nextQuestInChain] = 84211,
        },
        -- Tier 0.5 (Dungeon Set 2) class hand-ins. Forever replaces Era 8905-9022 with 84147-84210,
        -- plus 97411-97414 (Horde Paladin) and 97447-97450 (Alliance Shaman), given by the new Deliana
        -- (230319) and Mokvar (230317). Items are the Era D1 pieces, as the traces show in game.
        [84147] = { -- An Earnest Proposition (Alliance Druid)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Wildheart Bracers to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16714}}}, -- Winterspring Blood Sample, Wildheart Bracers
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84148] = { -- An Earnest Proposition (Alliance Hunter)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Beaststalker's Bindings to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16681}}}, -- Winterspring Blood Sample, Beaststalker's Bindings
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84149] = { -- An Earnest Proposition (Alliance Mage)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Magister's Bindings to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16683}}}, -- Winterspring Blood Sample, Magister's Bindings
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84150] = { -- An Earnest Proposition (Alliance Paladin)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Lightforge Bracers to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16722}}}, -- Winterspring Blood Sample, Lightforge Bracers
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84151] = { -- An Earnest Proposition (Alliance Priest)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with 1 set of Devout Bracers to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16697}}}, -- Winterspring Blood Sample, Devout Bracers
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84152] = { -- An Earnest Proposition (Alliance Rogue)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Shadowcraft Bracers to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16710}}}, -- Winterspring Blood Sample, Shadowcraft Bracers
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84153] = { -- An Earnest Proposition (Alliance Warlock)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Dreadmist Bracers to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16703}}}, -- Winterspring Blood Sample, Dreadmist Bracers
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84154] = { -- An Earnest Proposition (Alliance Warrior)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Bracers of Valor to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16735}}}, -- Winterspring Blood Sample, Bracers of Valor
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [84155] = { -- An Earnest Proposition (Horde Druid)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Wildheart Bracers to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16714}}}, -- Silithus Venom Sample, Wildheart Bracers
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84156] = { -- An Earnest Proposition (Horde Hunter)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Beaststalker's Bindings to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16681}}}, -- Silithus Venom Sample, Beaststalker's Bindings
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84157] = { -- An Earnest Proposition (Horde Mage)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Magister's Bindings to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16683}}}, -- Silithus Venom Sample, Magister's Bindings
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84158] = { -- An Earnest Proposition (Horde Priest)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Devout Bracers to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16697}}}, -- Silithus Venom Sample, Devout Bracers
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84159] = { -- An Earnest Proposition (Horde Rogue)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Shadowcraft Bracers to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16710}}}, -- Silithus Venom Sample, Shadowcraft Bracers
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84160] = { -- An Earnest Proposition (Horde Shaman)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Bindings of the Elements to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16671}}}, -- Silithus Venom Sample, Bindings of Elements
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84161] = { -- An Earnest Proposition (Horde Warlock)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Dreadmist Bracers to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16703}}}, -- Silithus Venom Sample, Dreadmist Bracers
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84162] = { -- An Earnest Proposition (Horde Warrior)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Bracers of Valor to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16735}}}, -- Silithus Venom Sample, Bracers of Valor
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [84163] = { -- Just Compensation (Alliance Druid)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Bring a Wildheart Belt and a set of Wildheart Gloves Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16716},{16717}}}, -- Wildheart Belt, Wildheart Gloves
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84164] = { -- Just Compensation (Alliance Hunter)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Bring a Beaststalker's Belt and a set of Beaststalker's Gloves to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16680},{16676}}}, -- Beaststalker's Belt, Beaststalker's Gloves
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84165] = { -- Just Compensation (Alliance Mage)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Bring a Magister's Belt and a set of Magister's Gloves to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16685},{16684}}}, -- Magister's Belt, Magister's Gloves
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84166] = { -- Just Compensation (Alliance Paladin)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Bring a Lightforge Belt and a set of Lightforge Gauntlets to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16723},{16724}}}, -- Lightforge Belt, Lightforge Gauntlets
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84167] = { -- Just Compensation (Alliance Priest)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Bring a Devout Belt and a set of Devout Gloves to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16696},{16692}}}, -- Devout Belt, Devout Gloves
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84168] = { -- Just Compensation (Alliance Rogue)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Bring a Shadowcraft Belt and a set of Shadowcraft Gloves to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16713},{16712}}}, -- Shadowcraft Belt, Shadowcraft Gloves
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84169] = { -- Just Compensation (Alliance Warlock)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Bring a Dreadmist Belt and a set of Dreadmist Wraps to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16702},{16705}}}, -- Dreadmist Belt, Dreadmist Wraps
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84170] = { -- Just Compensation (Alliance Warrior)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Bring a Belt of Valor and a set of Gauntlets of Valor to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16736},{16737}}}, -- Belt of Valor, Gauntlets of Valor
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [84171] = { -- Just Compensation (Horde Druid)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Bring a Wildheart Belt and a set of Wildheart Gloves to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16716},{16717}}}, -- Wildheart Belt, Wildheart Gloves
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84172] = { -- Just Compensation (Horde Hunter)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Bring a Beaststalker's Belt and a set of Beaststalker's Gloves to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16680},{16676}}}, -- Beaststalker's Belt, Beaststalker's Gloves
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84173] = { -- Just Compensation (Horde Mage)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Bring a Magister's Belt and a set of Magister's Gloves to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16685},{16684}}}, -- Magister's Belt, Magister's Gloves
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84174] = { -- Just Compensation (Horde Priest)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Bring a Devout Belt and a set of Devout Gloves to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16696},{16692}}}, -- Devout Belt, Devout Gloves
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84175] = { -- Just Compensation (Horde Rogue)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Bring a Shadowcraft Belt and a set of Shadowcraft Gloves to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16713},{16712}}}, -- Shadowcraft Belt, Shadowcraft Gloves
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84176] = { -- Just Compensation (Horde Shaman)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Bring a Cord of the Elements and a set of Gauntlets of the Elements to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16673},{16672}}}, -- Cord of Elements, Gauntlets of Elements
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84177] = { -- Just Compensation (Horde Warlock)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Bring a Dreadmist Belt and a set of Dreadmist Wraps to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16702},{16705}}}, -- Dreadmist Belt, Dreadmist Wraps
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84178] = { -- Just Compensation (Horde Warrior)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Bring a Belt of Valor and a set of Gauntlets of Valor to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16736},{16737}}}, -- Belt of Valor, Gauntlets of Valor
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [84179] = { -- Anthion's Parting Words (Alliance Druid)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Wildheart Boots, a Wildheart Kilt and Wildheart Spaulders."},
            [questKeys.objectives] = {nil,nil,{{16715},{16719},{16718}}}, -- Wildheart Boots, Wildheart Kilt, Wildheart Spaulders
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84180] = { -- Anthion's Parting Words (Alliance Hunter)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Beaststalker's Boots, Beaststalker's Pants and Beaststalker's Mantle."},
            [questKeys.objectives] = {nil,nil,{{16675},{16678},{16679}}}, -- Beaststalker's Boots, Beaststalker's Pants, Beaststalker's Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84181] = { -- Anthion's Parting Words (Alliance Mage)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Magister's Boots, Magister's Leggings and Magister's Mantle."},
            [questKeys.objectives] = {nil,nil,{{16682},{16687},{16689}}}, -- Magister's Boots, Magister's Leggings, Magister's Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84182] = { -- Anthion's Parting Words (Alliance Paladin)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Lightforge Boots, Lightforge Legplates and Lightforge Spaulders."},
            [questKeys.objectives] = {nil,nil,{{16725},{16728},{16729}}}, -- Lightforge Boots, Lightforge Legplates, Lightforge Spaulders
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84183] = { -- Anthion's Parting Words (Alliance Priest)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Devout Sandals, Devout Skirt and Devout Mantle."},
            [questKeys.objectives] = {nil,nil,{{16691},{16694},{16695}}}, -- Devout Sandals, Devout Skirt, Devout Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84184] = { -- Anthion's Parting Words (Alliance Rogue)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Shadowcraft Boots, Shadowcraft Pants and Shadowcraft Spaulders."},
            [questKeys.objectives] = {nil,nil,{{16711},{16709},{16708}}}, -- Shadowcraft Boots, Shadowcraft Pants, Shadowcraft Spaulders
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84185] = { -- Anthion's Parting Words (Alliance Warlock)
            -- Not in traces yet: no Alliance Warlock had reached this step. Same pattern as the other classes, items from Era 8958.
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Dreadmist Sandals, Dreadmist Leggings and Dreadmist Mantle."},
            [questKeys.objectives] = {nil,nil,{{16704},{16699},{16701}}}, -- Dreadmist Sandals, Dreadmist Leggings, Dreadmist Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84186] = { -- Anthion's Parting Words (Alliance Warrior)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Boots of Valor, Legplates of Valor and Spaulders of Valor."},
            [questKeys.objectives] = {nil,nil,{{16734},{16732},{16733}}}, -- Boots of Valor, Legplates of Valor, Spaulders of Valor
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84187] = { -- Anthion's Parting Words (Horde Druid)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Wildheart Boots, a Wildheart Kilt and Wildheart Spaulders."},
            [questKeys.objectives] = {nil,nil,{{16715},{16719},{16718}}}, -- Wildheart Boots, Wildheart Kilt, Wildheart Spaulders
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84188] = { -- Anthion's Parting Words (Horde Hunter)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Beaststalker's Boots, Beaststalker's Pants and Beaststalker's Mantle."},
            [questKeys.objectives] = {nil,nil,{{16675},{16678},{16679}}}, -- Beaststalker's Boots, Beaststalker's Pants, Beaststalker's Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84189] = { -- Anthion's Parting Words (Horde Mage)
            -- Provides the Banner of Provocation like Era 9018 and Wowhead; the other classes get the Top Piece of Lord Valthalak's Amulet.
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Magister's Boots, Magister's Leggings and Magister's Mantle."},
            [questKeys.objectives] = {nil,nil,{{16682},{16687},{16689}}}, -- Magister's Boots, Magister's Leggings, Magister's Mantle
            [questKeys.sourceItemId] = 21986, -- Banner of Provocation
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84190] = { -- Anthion's Parting Words (Horde Priest)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Devout Sandals, Devout Skirt and Devout Mantle."},
            [questKeys.objectives] = {nil,nil,{{16691},{16694},{16695}}}, -- Devout Sandals, Devout Skirt, Devout Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84191] = { -- Anthion's Parting Words (Horde Rogue)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of  Shadowcraft Boots, Shadowcraft Pants and Shadowcraft Spaulders."},
            [questKeys.objectives] = {nil,nil,{{16711},{16709},{16708}}}, -- Shadowcraft Boots, Shadowcraft Pants, Shadowcraft Spaulders
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84192] = { -- Anthion's Parting Words (Horde Shaman)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Boots of Elements, Kilt of Elements and Pauldrons of Elements."},
            [questKeys.objectives] = {nil,nil,{{16670},{16668},{16669}}}, -- Boots of Elements, Kilt of Elements, Pauldrons of Elements
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84193] = { -- Anthion's Parting Words (Horde Warlock)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Dreadmist Sandals, Dreadmist Leggings and Dreadmist Mantle."},
            [questKeys.objectives] = {nil,nil,{{16704},{16699},{16701}}}, -- Dreadmist Sandals, Dreadmist Leggings, Dreadmist Mantle
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84194] = { -- Anthion's Parting Words (Horde Warrior)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgimmar with a set of Boots of Valor, Legplates of Valor and Spaulders of Valor."},
            [questKeys.objectives] = {nil,nil,{{16734},{16732},{16733}}}, -- Boots of Valor, Legplates of Valor, Spaulders of Valor
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [84195] = { -- Saving the Best for Last (Alliance Druid)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Give Deliana your Wildheart Cowl and Wildheart Vest."},
            [questKeys.objectives] = {nil,nil,{{16720},{16706}}}, -- Wildheart Cowl, Wildheart Vest
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84196] = { -- Saving the Best for Last (Alliance Hunter)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Give Deliana your Beaststalker's Cap and Beaststalker's Tunic."},
            [questKeys.objectives] = {nil,nil,{{16677},{16674}}}, -- Beaststalker's Cap, Beaststalker's Tunic
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84197] = { -- Saving the Best for Last (Alliance Mage)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Give Deliana your Magister's Crown and Magister's Robes."},
            [questKeys.objectives] = {nil,nil,{{16686},{16688}}}, -- Magister's Crown, Magister's Robes
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84198] = { -- Saving the Best for Last (Alliance Paladin)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Give Deliana your Lightforge Helm and Lightforge Breastplate."},
            [questKeys.objectives] = {nil,nil,{{16727},{16726}}}, -- Lightforge Helm, Lightforge Breastplate
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84199] = { -- Saving the Best for Last (Alliance Priest)
            -- Not in traces yet: no Alliance Priest had reached this step. Same pattern as the other classes, items from Era 9003.
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Give Deliana your Devout Crown and Devout Robe."},
            [questKeys.objectives] = {nil,nil,{{16693},{16690}}}, -- Devout Crown, Devout Robe
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84200] = { -- Saving the Best for Last (Alliance Rogue)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Give Deliana your Shadowcraft Cap and Shadowcraft Tunic."},
            [questKeys.objectives] = {nil,nil,{{16707},{16721}}}, -- Shadowcraft Cap, Shadowcraft Tunic
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84201] = { -- Saving the Best for Last (Alliance Warlock)
            -- Not in traces yet: no Alliance Warlock had reached this step. Same pattern as the other classes, items from Era 9005.
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Give Deliana your Dreadmist Mask and Dreadmist Robe."},
            [questKeys.objectives] = {nil,nil,{{16698},{16700}}}, -- Dreadmist Mask, Dreadmist Robe
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84202] = { -- Saving the Best for Last (Alliance Warrior)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Give Deliana your Helm of Valor and Breastplate of Valor."},
            [questKeys.objectives] = {nil,nil,{{16731},{16730}}}, -- Helm of Valor, Breastplate of Valor
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [84203] = { -- Saving the Best for Last (Horde Druid)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.objectivesText] = {"Give Mokvar your Wildheart Cowl and Wildheart Vest."},
            [questKeys.objectives] = {nil,nil,{{16720},{16706}}}, -- Wildheart Cowl, Wildheart Vest
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84204] = { -- Saving the Best for Last (Horde Hunter)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.objectivesText] = {"Give Mokvar your Beaststalker's Cap and Beaststalker's Tunic."},
            [questKeys.objectives] = {nil,nil,{{16677},{16674}}}, -- Beaststalker's Cap, Beaststalker's Tunic
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84205] = { -- Saving the Best for Last (Horde Mage)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.objectivesText] = {"Give Mokvar your Magister's Crown and Magister's Robes."},
            [questKeys.objectives] = {nil,nil,{{16686},{16688}}}, -- Magister's Crown, Magister's Robes
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84206] = { -- Saving the Best for Last (Horde Priest)
            -- Not in traces yet: no Horde Priest had reached this step. Same pattern as the other classes, items from Era 9009.
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PRIEST,
            [questKeys.objectivesText] = {"Give Mokvar your Devout Crown and Devout Robe."},
            [questKeys.objectives] = {nil,nil,{{16693},{16690}}}, -- Devout Crown, Devout Robe
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84207] = { -- Saving the Best for Last (Horde Rogue)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.objectivesText] = {"Give Mokvar your Shadowcraft Cap and Shadowcraft Tunic."},
            [questKeys.objectives] = {nil,nil,{{16707},{16721}}}, -- Shadowcraft Cap, Shadowcraft Tunic
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84208] = { -- Saving the Best for Last (Horde Shaman)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Give Mokvar your Coif of Elements and Vest of Elements."},
            [questKeys.objectives] = {nil,nil,{{16667},{16666}}}, -- Coif of Elements, Vest of Elements
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84209] = { -- Saving the Best for Last (Horde Warlock)
            -- Not in traces yet: no Horde Warlock had reached this step. Same pattern as the other classes, items from Era 9012.
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARLOCK,
            [questKeys.objectivesText] = {"Give Mokvar your Dreadmist Mask and Dreadmist Robe."},
            [questKeys.objectives] = {nil,nil,{{16698},{16700}}}, -- Dreadmist Mask, Dreadmist Robe
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84210] = { -- Saving the Best for Last (Horde Warrior)
            -- Not in traces yet: no Horde Warrior had reached this step. Same pattern as the other classes, items from Era 9013.
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.objectivesText] = {"Give Mokvar your Helm of Valor and Breastplate of Valor."},
            [questKeys.objectives] = {nil,nil,{{16731},{16730}}}, -- Helm of Valor, Breastplate of Valor
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [84211] = { -- Poacher's Den
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {84146},
            [questKeys.nextQuestInChain] = 84212,
        },
        [84212] = { -- Bookin' it Back
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {84211},
            [questKeys.nextQuestInChain] = 84213,
        },
        [84213] = { -- Rift Away
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {84212},
            [questKeys.zoneOrSort] = 2317, -- South Seas
            [questKeys.extraObjectives] = {
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Teleport to either Westfall (Alliance) or Tirisfal Glades (Horde)"),0,{{"object", 461155}}},
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Form a proper group and click on the Console"),0,{{"object", 456918}}},
                {nil, Questie.ICON_TYPE_INTERACT, l10n("Summon Harvest Golem V000-A"),0,{{"monster", 228771},{"monster", 228944}}},
            },
            [questKeys.objectives] = {{{212252}}},
        },
        [84318] = { -- Oi!
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [84319] = { -- Oh No Ye Don't!
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {84318},
            [questKeys.zoneOrSort] = sortKeys.PALADIN,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
        },
        [84330] = { -- A Wee Bit O' Necromancy
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [84332] = { -- A Thane's Gratitude
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [84394] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{5497,7825}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectivesText] = {"You will need to hand in 35 books to complete this quest, however you can hand 1 in at any time."},
            [questKeys.preQuestSingle] = {82208},
        },
        [84395] = { -- Undead Potatoes
            [questKeys.name] = "Undead Potatoes",
            [questKeys.startedBy] = {{5497,7825},{463213}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228132}}},
        },
        [84396] = { -- Magma or Lava?
            [questKeys.name] = "Magma or Lava?",
            [questKeys.startedBy] = {{5497,7825},{463206}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228133}}},
        },
        [84397] = { -- Northern Kalimdor - A Comprehensive Guide
            [questKeys.name] = "Northern Kalimdor - A Comprehensive Guide",
            [questKeys.startedBy] = {{5497,7825},{463209}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228134}}},
        },
        [84398] = { -- A Study of the Light
            [questKeys.name] = "A Study of the Light",
            [questKeys.startedBy] = {{5497,7825},{463207}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228135}}},
        },
        [84399] = { -- Ka-Boom!
            [questKeys.name] = "Ka-Boom!",
            [questKeys.startedBy] = {{5497,7825},{463214}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228136}}},
        },
        [84400] = { -- The Knight and the Lady
            [questKeys.name] = "The Knight and the Lady",
            [questKeys.startedBy] = {{5497,7825},{463208}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228138}}},
        },
        [84401] = { -- Scourge: Undead Menace or Misunderstood?
            [questKeys.name] = "Scourge: Undead Menace or Misunderstood?",
            [questKeys.startedBy] = {{5497,7825},{463212}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228140}}},
        },
        [84402] = { -- Necromancy 101
            [questKeys.name] = "Necromancy 101",
            [questKeys.startedBy] = {{5497,7825},{463211}},
            [questKeys.finishedBy] = {{5497,7825}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {nil,nil,{{228141}}},
        },
        [84414] = { -- Send Me On Me Way
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [86577] = { -- A Sampling of Putrescence
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [86611] = { -- Stag Lord's Bauble
            [questKeys.exclusiveTo] = {86612},
        },
        [86612] = { -- Stag Lord's Bauble
            [questKeys.exclusiveTo] = {86611},
        },
        [86615] = { -- Treaty Obligations
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = 348, -- Aerie Peak
        },
        [86620] = { -- Fledgling Rescue
            [questKeys.zoneOrSort] = 348, -- Aerie Peak
        },
        [86746] = { -- The Legashi Threat
            [questKeys.requiredLevel] = 47,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 86747,
            [questKeys.zoneOrSort] = zoneIDs.AZSHARA,
        },
        [86747] = { -- Legashi Horns
            [questKeys.startedBy] = {{235903}},
            [questKeys.requiredLevel] = 47,
            [questKeys.questLevel] = 53,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {86746},
            [questKeys.zoneOrSort] = zoneIDs.AZSHARA,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [86752] = { -- Report to Rageroar
            [questKeys.preQuestSingle] = {86746},
            [questKeys.nextQuestInChain] = 86791,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86758] = { -- Twisting the Knife
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [86776] = { -- Ingredients for the Forge
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
        },
        [86777] = { -- Master Feardred
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86784] = { -- Sticks and Bones
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [86791] = { -- Missing Blackmaw Scouts
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86792] = { -- Thinning Their Forces
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86796] = { -- Later, Satyr
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
            [questKeys.triggerEnd] = {"Help Graal break out of Legashi Stronghold", {[zoneIDs.AZSHARA] = {{62.67,17.89}}}},
        },
        [86797] = { -- Return to Rageroar
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86798] = { -- Timbermaw Reinforcements
            [questKeys.requiredLevel] = 47,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.TIMBERMAW_HOLD,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86799] = { -- Encroaching Corruption
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86804] = { -- An Unlikely Source
            [questKeys.requiredLevel] = 47,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.AZSHARA,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86812] = { -- Transmuted Tincture
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0}, -- TODO might also need First Aid
        },
        [86813] = { -- Potential Panacea
            [questKeys.objectives] = {{{235909,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86814] = { -- Blackmaw Counter-Offensive
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 92065,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Summon Prince Halanox"),0,{{"object", 507825}}}},
        },
        [86925] = { -- Toil and Trouble
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86926] = { -- Felfire Burn, Cauldron Bubble
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [86927] = { -- Running Firewater
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [87288] = { -- Soft Saber Pelts
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 100},{factionIDs.GNOMEREGAN_EXILES, 25},{factionIDs.ALLIANCE, 25},{factionIDs.IRONFORGE, 25},{factionIDs.STORMWIND, 25}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [87295] = { -- Deflective Surface
            [questKeys.requiredLevel] = 46,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = zoneIDs.BLASTED_LANDS,
        },
        [87346] = { -- Chieftain Bloodmaw
            [questKeys.requiredLevel] = 47,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.AZSHARA,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [87494] = { -- Microcrystal Contamination
            [questKeys.startedBy] = {nil,nil,{280459}},
            [questKeys.requiredLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.UN_GORO_CRATER,
        },
        [87760] = { -- Holy Diver
            [questKeys.preQuestGroup] = {4722,4723,4725,4727,4728,4730,4731,4732,4733},
        },
        [88757] = { -- Accessories of the Lost
            [questKeys.preQuestSingle] = {87318},
        },
        [88758] = { -- Sentiments of the Lost
            [questKeys.preQuestSingle] = {88757},
        },
        [88809] = { -- Preserving Eldarath
            [questKeys.preQuestSingle] = {88807},
        },
        [88812] = { -- Reclaiming Ravencrest
            [questKeys.preQuestSingle] = {88807},
        },
        [88813] = { -- The Head of the Serpent
            [questKeys.preQuestGroup] = {88809,88812},
        },
        [88821] = { -- Making Contact
            [questKeys.preQuestSingle] = {88807},
            [questKeys.nextQuestInChain] = 88917,
        },
        [88884] = { -- Highborne Tablets
            [questKeys.preQuestSingle] = {88917},
            [questKeys.nextQuestInChain] = 89037,
        },
        [88917] = { -- Slithering Looters
            [questKeys.preQuestSingle] = {88821},
            [questKeys.nextQuestInChain] = 88884,
        },
        [89001] = { -- Home on the Range
            [questKeys.exclusiveTo] = {91488},
        },
        [89013] = { -- Gettin' Buzzed
            [questKeys.preQuestSingle] = {89001,91488},
            [questKeys.exclusiveTo] = {91608},
        },
        [89015] = { -- Deadliest Catch
            [questKeys.preQuestSingle] = {89228,91610},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
        },
        [89037] = { -- Murloc Thieves
            [questKeys.preQuestSingle] = {88884},
            [questKeys.nextQuestInChain] = 89038,
        },
        [89038] = { -- A Monumental Task
            [questKeys.preQuestSingle] = {89037},
            [questKeys.nextQuestInChain] = 89053,
        },
        [89053] = { -- Your Final Reward
            [questKeys.preQuestSingle] = {89038},
            [questKeys.nextQuestInChain] = 89470,
        },
        [89228] = { -- Winter Frontier Fishery
            [questKeys.preQuestSingle] = {89001,91488},
            [questKeys.exclusiveTo] = {91610},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.nextQuestInChain] = 89015,
        },
        [89470] = { -- Ill Tidings
            [questKeys.preQuestSingle] = {89053},
        },
        [90487] = { -- Ancient Allies
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestGroup] = {93747,95611},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [90647] = { -- The Staff of the Mountain
            [questKeys.preQuestGroup] = {92317,92335,92500},
        },
        [90750] = { -- More Work?
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {92449,95026},
            [questKeys.nextQuestInChain] = 95218,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [90789] = { -- Scalebeard
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.MAGE,
            [questKeys.zoneOrSort] = sortKeys.MAGE,
        },
        [90813] = { -- Pay Dirt!
            [questKeys.startedBy] = {nil,nil,{243203}},
        },
        [90854] = { -- Leather for Inclement Weather
            [questKeys.preQuestSingle] = {92449,95026},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 225},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [90865] = { -- Eyes of the Watchers
            [questKeys.preQuestSingle] = {91881,94782},
        },
        [90902] = { -- Rediscovering the Light
            [questKeys.preQuestSingle] = {364},
            [questKeys.objectives] = {{{259377,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [91208] = { -- Coming to Terms
            [questKeys.preQuestSingle] = {90902},
        },
        [91209] = { -- Continue Your Training
            [questKeys.preQuestSingle] = {},
            [questKeys.objectives] = {{{246152,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [91285] = { -- Murlocs at the Gates
            [questKeys.nextQuestInChain] = 91294,
        },
        [91294] = { -- Touring the Grounds
            [questKeys.preQuestSingle] = {91285},
            [questKeys.objectives] = {{{246389,nil,Questie.ICON_TYPE_TALK},{246393,nil,Questie.ICON_TYPE_TALK},{246394,nil,Questie.ICON_TYPE_TALK},{246378,nil,Questie.ICON_TYPE_TALK}}},
        },
        [91316] = { -- Making Repairs
            [questKeys.preQuestSingle] = {91294},
        },
        [91317] = { -- The Tarnished
            [questKeys.preQuestSingle] = {91294},
            [questKeys.objectives] = {nil,nil,{{270435}},nil,{{{259434},259434},{{259433},259433}}},
        },
        [91488] = { -- Home on the Range
            [questKeys.exclusiveTo] = {89001},
        },
        [91497] = { -- Seals of the Sin'dorei
            [questKeys.preQuestSingle] = {3505},
            [questKeys.nextQuestInChain] = 91500,
        },
        [91500] = { -- An Explosive Gambit
            [questKeys.preQuestSingle] = {91497},
            [questKeys.nextQuestInChain] = 91531,
        },
        [91531] = { -- Revenge Exacted
            [questKeys.preQuestSingle] = {91500},
        },
        [91538] = { -- Sin'dorei Tome of Summoning
            [questKeys.preQuestSingle] = {},
            [questKeys.nextQuestInChain] = 91547,
            [questKeys.availableStartingWith] = 91500,
        },
        [91547] = { -- Sin'dorei Tome of Summoning
            [questKeys.preQuestSingle] = {91538},
            [questKeys.nextQuestInChain] = 91548,
        },
        [91548] = { -- Vek'zol
            [questKeys.preQuestSingle] = {91547},
        },
        [91569] = { -- Blue Gold
            [questKeys.nextQuestInChain] = 91685,
        },
        [91607] = { -- Pay Dirt!
            [questKeys.startedBy] = {nil,nil,{246888}},
        },
        [91608] = { -- Gettin' Buzzed
            [questKeys.preQuestSingle] = {89001,91488},
            [questKeys.exclusiveTo] = {89013},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Shoot the Wasp Nest"),0,{{"object", 525441}}}},
        },
        [91610] = { -- Winter Frontier Fishery
            [questKeys.preQuestSingle] = {89001,91488},
            [questKeys.exclusiveTo] = {89228},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.nextQuestInChain] = 91611,
        },
        [91685] = { -- Ley of the Land
            [questKeys.preQuestSingle] = {91569},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_INTERACT, l10n("Summon Celegosa"),0,{{"monster", 247984}}}},
        },
        [91688] = { -- To the Summit of Eternity
            [questKeys.preQuestGroup] = {92449,92591},
            [questKeys.exclusiveTo] = {95248},
        },
        [91696] = { -- Open Season
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {91698},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.triggerEnd] = {"Escort the Furbolg family out of Deadwood Den", {[zoneIDs.MOUNT_HYJAL] = {{23.97,63.75}}}},
        },
        [91697] = { -- Meet the Elders
            [questKeys.preQuestSingle] = {93831},
            [questKeys.nextQuestInChain] = 93826,
        },
        [91698] = { -- Barkskin Breakout
            [questKeys.nextQuestInChain] = 91696,
            [questKeys.reputationReward] = {{2747,5}},
            [questKeys.preQuestSingle] = {93952},
        },
        [91723] = { -- Delicate Instruments
            [questKeys.nextQuestInChain] = 91724,
        },
        [91724] = { -- Delicate Instruments
            [questKeys.preQuestSingle] = {91723},
        },
        [91734] = { -- Remote Contact
            [questKeys.exclusiveTo] = {91735,91737},
        },
        [91735] = { -- Remote Contact
            [questKeys.exclusiveTo] = {91734,91737},
        },
        [91736] = { -- Applejack Still
            [questKeys.startedBy] = {nil,{562131}},
            [questKeys.finishedBy] = {nil,{562131}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 1,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [91737] = { -- Remote Contact
            [questKeys.exclusiveTo] = {91734,91735},
        },
        [91741] = { -- Nibbled-On Book
            [questKeys.nextQuestInChain] = 92124,
        },
        [91743] = { -- Rascally Rodents
            [questKeys.preQuestSingle] = {92124},
            [questKeys.nextQuestInChain] = 91745,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [91745] = { -- Mining Consultant
            [questKeys.preQuestSingle] = {91743},
            [questKeys.nextQuestInChain] = 91752,
        },
        [91751] = { -- Rough Wolf Pelts
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
        },
        [91752] = { -- The Big Picture
            [questKeys.preQuestSingle] = {91745},
            [questKeys.nextQuestInChain] = 91758,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [91753] = { -- An Enchanting Lesson
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredSourceItems] = {247883},
        },
        [91754] = { -- Rub Some Dirt In It
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [91758] = { -- Follow That Kobold!
            [questKeys.preQuestSingle] = {91752},
            [questKeys.nextQuestInChain] = 91772,
        },
        [91770] = { -- Bark Bite
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestGroup] = {91754,91755},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.objectives] = {{{248366,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [91772] = { -- Shhh! We're Hunting Kobolds
            [questKeys.preQuestSingle] = {91758},
            [questKeys.objectives] = {nil,{{563442}}},
            [questKeys.nextQuestInChain] = 91775,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [91775] = { -- Book Return
            [questKeys.preQuestSingle] = {91772},
            [questKeys.nextQuestInChain] = 91777,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [91777] = { -- Rare Books
            [questKeys.preQuestSingle] = {91775},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [91858] = { -- Diplomatic Incident
            [questKeys.nextQuestInChain] = 91859,
        },
        [91859] = { -- A Curious Pair
            [questKeys.preQuestSingle] = {91858},
            [questKeys.nextQuestInChain] = 91860,
        },
        [91860] = { -- A Grim Fate
            [questKeys.preQuestSingle] = {91859},
            [questKeys.nextQuestInChain] = 91861,
            [questKeys.finishedBy] = {nil,{566037}}, -- Charred Remains on Fenris Isle
            [questKeys.objectives] = {nil,{{566037}}},
        },
        [91861] = { -- Into Fenris Keep
            [questKeys.preQuestSingle] = {91860},
            [questKeys.nextQuestInChain] = 91862,
            [questKeys.startedBy] = {nil,{566037}}, -- Charred Remains
        },
        [91862] = { -- Lumina Windsinger
            [questKeys.preQuestSingle] = {91861},
            [questKeys.nextQuestInChain] = 96204,
        },
        [91877] = { -- Demon Hunter's Hunter
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.AZSHARA,
        },
        [91881] = { -- The Western Post
            [questKeys.preQuestSingle] = {95316},
            [questKeys.exclusiveTo] = {94782},
        },
        [91882] = { -- The Grand Alliance
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = zoneIDs.BLASTED_LANDS,
        },
        [91899] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248765}}},
        },
        [91900] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248766}}},
        },
        [91901] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248767}}},
        },
        [91902] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248768}}},
        },
        [91903] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248769}}},
        },
        [91904] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248770}}},
        },
        [91905] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248771}}},
        },
        [91906] = { -- A Sealed Crate
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248772}}},
        },
        [91907] = { -- A Sealed Crate
            [questKeys.name] = "A Sealed Crate",
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.objectives] = {nil,nil,{{248773}}},
        },
        [91920] = { -- Wild Eyes
            [questKeys.preQuestSingle] = {430},
            [questKeys.nextQuestInChain] = 91921,
        },
        [91921] = { -- Return to Quinn (Again)
            [questKeys.preQuestSingle] = {91920},
            [questKeys.nextQuestInChain] = 425,
        },
        [91952] = { -- The Source of the Corruption
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.FELWOOD,
        },
        [92008] = { -- Premiere Parts
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 92009,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92009] = { -- Crate Expectations
            [questKeys.preQuestSingle] = {92008},
            [questKeys.nextQuestInChain] = 92011,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{249235,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [92011] = { -- Rubble Rummage
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {92009},
            [questKeys.nextQuestInChain] = 92328,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92014] = { -- Fox Hole
            [questKeys.preQuestSingle] = {92015},
        },
        [92015] = { -- Area Denial Skunks
            [questKeys.nextQuestInChain] = 92014,
        },
        [92016] = { -- Rootwork
            [questKeys.preQuestSingle] = {92017},
        },
        [92020] = { -- Hol'anyee's Big Book of Big Lizards
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.UN_GORO_CRATER,
            [questKeys.sourceItemId] = 275903,
        },
        [92064] = { -- Tree Free
            [questKeys.preQuestSingle] = {92702},
            [questKeys.nextQuestInChain] = 96559,
        },
        [92065] = { -- Blackmaw Reclamation
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
            [questKeys.preQuestSingle] = {86814},
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [92066] = { -- The Twin Bears
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0},
        },
        [92067] = { -- Feeding Time!
            [questKeys.startedBy] = {{249717}},
            [questKeys.finishedBy] = {{249717}},
            [questKeys.requiredLevel] = 45,
            [questKeys.questLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [92069] = { -- Claws That Rend, Tusks that Gore
            [questKeys.requiredLevel] = 45,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
        },
        [92070] = { -- A Lost Memento
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
            [questKeys.requiredMinRep] = {factionIDs.TIMBERMAW_HOLD, 0}, -- TODO could be a prequestsingle. dropped while on quests 92066 92065
        },
        [92094] = { -- Rocket Gnomes
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [92100] = { -- Anywhere But Here
            [questKeys.nextQuestInChain] = 96550,
        },
        [92101] = { -- Lifted by Legacy
            [questKeys.preQuestSingle] = {96550},
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF + raceIDs.ORC + raceIDs.TAUREN + raceIDs.TROLL + raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 92102,
        },
        [92102] = { -- Praise
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF + raceIDs.ORC + raceIDs.TAUREN + raceIDs.TROLL + raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 93567,
        },
        [92109] = { -- My First Alchemy Set
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.nextQuestInChain] = 92110,
            [questKeys.objectives] = {nil,nil,{{3371},{2447},{765}}},
        },
        [92110] = { -- My First Real Potion
            [questKeys.preQuestSingle] = {92109},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
        },
        [92111] = { -- Of Friend and Fur
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {93952},
            [questKeys.nextQuestInChain] = 93831,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92124] = { -- Book Inventory
            [questKeys.preQuestSingle] = {91741},
            [questKeys.nextQuestInChain] = 91743,
        },
        [92147] = { -- Highfeather Helper
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92169] = { -- Paying Back the Pact
            [questKeys.preQuestSingle] = {90647},
            [questKeys.nextQuestInChain] = 92833,
            [questKeys.objectives] = {nil,nil,nil,nil,{{{264570,264508,249551,275173,275174},264508},{{264570,264508,249551,275173,275174},264508,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [92171] = { -- Taking to New Heights
            [questKeys.preQuestSingle] = {93773},
            [questKeys.nextQuestInChain] = 92500,
        },
        [92189] = { -- Back to the Grind
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [92317] = { -- Stolen Life
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96939},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92328] = { -- Siegecraft
            [questKeys.preQuestSingle] = {92011},
            [questKeys.nextQuestInChain] = 92329,
            [questKeys.objectives] = {nil,nil,nil,nil,{{{250812,250856},250812,nil,Questie.ICON_TYPE_INTERACT},{{250783,250819},250783,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Use it"), 0, {{"object", 572897}}}},
        },
        [92329] = { -- Drum Up Trouble
            [questKeys.preQuestSingle] = {92328},
            [questKeys.objectives] = {{{251488}}},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Summon Ghansurok"), 0, {{"object", 573818}}}},
        },
        [92335] = { -- Ashes of the Legion Ascent
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96964},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92343] = { -- Get to the Roots of It
            [questKeys.preQuestSingle] = {92345,92346},
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
        },
        [92344] = { -- Get to the Roots of It
            [questKeys.preQuestSingle] = {92345,92346},
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
        },
        [92345] = { -- Beneath Nordrassil
            [questKeys.nextQuestInChain] = 92344,
            [questKeys.exclusiveTo] = {92346},
        },
        [92346] = { -- Beneath Nordrassil
            [questKeys.nextQuestInChain] = 92343,
            [questKeys.exclusiveTo] = {92345},
        },
        [92401] = { -- A Frightened Request
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.triggerEnd] = {"Investigate the disappearance of Edward Heartweaver in the Ruins of Lordaeron.",{[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}}},
        },
        [92415] = { -- Remember That I Love You
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.nextQuestInChain] = 95161,
        },
        [92421] = { -- Light's Justice
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [92422] = { -- The Wrath of Rath'mael
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.preQuestSingle] = {99156},
        },
        [92432] = { -- An Alarming Request
            [questKeys.nextQuestInChain] = 92458,
        },
        [92434] = { -- Blood in the Streets
            [questKeys.preQuestSingle] = {545},
            [questKeys.nextQuestInChain] = 96984,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{269127,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [92446] = { -- Head Scratcher
            [questKeys.preQuestSingle] = {92609},
        },
        [92449] = { -- Blight No More
            [questKeys.exclusiveTo] = {95026},
        },
        [92457] = { -- Starving Arcane
            [questKeys.preQuestSingle] = {92432},
        },
        [92458] = { -- Heart of Disruption
            [questKeys.preQuestSingle] = {92432},
            [questKeys.exclusiveTo] = {96984},
            [questKeys.nextQuestInChain] = 92459,
        },
        [92459] = { -- Friend of the Kirin Tor
            [questKeys.preQuestSingle] = {92458,96984},
        },
        [92460] = { -- Coming of Age
            [questKeys.nextQuestInChain] = 92461,
        },
        [92461] = { -- Harmony in Balance
            [questKeys.preQuestSingle] = {92460},
        },
        [92462] = { -- Infestation Investigation
            [questKeys.preQuestSingle] = {92460},
            [questKeys.nextQuestInChain] = 92463,
            [questKeys.requiredLevel] = 1,
        },
        [92463] = { -- The Cirrusfly Queen
            [questKeys.preQuestSingle] = {92462},
            -- [questKeys.requiredLevel] = 1, -- this should also be level 1
        },
        [92464] = { -- Elemental Unrest
            [questKeys.availableUntilCompleted] = 92465,
        },
        [92465] = { -- Agitators
            [questKeys.objectives] = {{{251160},{251143}}},
            [questKeys.nextQuestInChain] = 92469,
        },
        [92466] = { -- Call of Earth
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.nextQuestInChain] = 92467,
            [questKeys.exclusiveTo] = {1516,1519,94373},
        },
        [92467] = { -- Call of Earth
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {1516,1519,92466,94373},
            [questKeys.nextQuestInChain] = 92468,
            [questKeys.exclusiveTo] = {1517,1520,94374},
        },
        [92468] = { -- Call of Earth
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {1517,1520,92467,94374},
            [questKeys.exclusiveTo] = {1518,1521,94375},
        },
        [92469] = { -- Return to Rorian
            [questKeys.preQuestSingle] = {92465},
        },
        [92470] = { -- Foul Matriarch
            [questKeys.preQuestSingle] = {92471},
            [questKeys.nextQuestInChain] = 92472,
        },
        [92471] = { -- Aetheen of the Gales
            [questKeys.nextQuestInChain] = 92470,
        },
        [92472] = { -- The Next Step
            [questKeys.preQuestSingle] = {92470},
        },
        [92473] = { -- Aggressive Encroachment
            [questKeys.preQuestSingle] = {92471},
        },
        [92474] = { -- Falling With Style
            [questKeys.objectives] = {nil,nil,nil,nil,nil,{{1259416}}},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [92479] = { -- A Scribbled Letter
            [questKeys.preQuestSingle] = {7},
        },
        [92481] = { -- A Student of the Arcane
            [questKeys.preQuestSingle] = {92461},
        },
        [92482] = { -- The Way of the Hunter
            [questKeys.preQuestSingle] = {92461},
        },
        [92483] = { -- At Home in the Shadows
            [questKeys.preQuestSingle] = {92461},
        },
        [92484] = { -- Embracing the Elements
            [questKeys.preQuestSingle] = {92461},
        },
        [92485] = { -- A Student of Nature
            [questKeys.preQuestSingle] = {92461},
        },
        [92500] = { -- A Bit of the Sky
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {92171},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92514] = { -- Welcome to Shen'dar Village
            [questKeys.objectives] = {{{251902,nil,Questie.ICON_TYPE_TALK},{254089,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.nextQuestInChain] = 0,
        },
        [92515] = { -- The Problem With Prideclaws
            [questKeys.preQuestSingle] = {92514,93461},
        },
        [92516] = { -- Hippogryph Harrassment
            [questKeys.preQuestSingle] = {92514,93461},
        },
        [92519] = { -- Ward Restocking
            [questKeys.preQuestSingle] = {97539},
        },
        [92517] = { -- The Criminal Element
            [questKeys.preQuestSingle] = {92514,93461},
            [questKeys.nextQuestInChain] = 93036,
        },
        [92519] = { -- Ward Restocking
            [questKeys.preQuestSingle] = {97539},
        },
        [92528] = { -- Among the Faithful
            [questKeys.preQuestSingle] = {92529},
            [questKeys.objectives] = {{{254128,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.nextQuestInChain] = 92550,
        },
        [92529] = { -- Falaath Village
            [questKeys.preQuestSingle] = {93036},
            [questKeys.nextQuestInChain] = 92528,
        },
        [92532] = { -- The Warrior's Path
            [questKeys.preQuestSingle] = {92461},
        },
        [92544] = { -- Al'Aketh Thugs
            [questKeys.objectives] = {{{251145},{251448},{256935}}},
        },
        [92550] = { -- Havoc in the Highlands
            [questKeys.preQuestSingle] = {92528},
        },
        [92551] = { -- Stolen Supplies
            [questKeys.preQuestSingle] = {92528},
        },
        [92553] = { -- Restocking the Larders
            [questKeys.preQuestSingle] = {92514,93461},
        },
        [92579] = { -- To Valanaar
            [questKeys.finishedBy] = {{252383}},
            [questKeys.preQuestGroup] = {92550,93927}, -- 92551 not needed
            [questKeys.nextQuestInChain] = 92700,
        },
        [92592] = { -- Final Death
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Summon the Scourge Reanimator"), 0, {{"object", 532061}}}},
        },
        [92593] = { -- Avalanche of Corruption
            [questKeys.preQuestSingle] = {96992},
        },
        [92594] = { -- Kindling, Kinda
            [questKeys.requiredLevel] = 54,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92595] = { -- The Windshapers
            [questKeys.nextQuestInChain] = 94411,
            [questKeys.availableStartingWith] = 92514, -- available even after abandoning 92514, but this is next best thing
            [questKeys.objectives] = {{{251902,nil,Questie.ICON_TYPE_TALK}}},
        },
        [92596] = { -- The High Order
            [questKeys.nextQuestInChain] = 94413,
            [questKeys.availableStartingWith] = 93461, -- available even after abandoning 93461, but this is next best thing
            [questKeys.objectives] = {{{251903,nil,Questie.ICON_TYPE_TALK}}},
        },
        [92597] = { -- Reading the Ley Lines
            [questKeys.preQuestSingle] = {92461},
            [questKeys.objectives] = {nil,{{460002}}},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [92598] = { -- The Gift of Skysight
            [questKeys.objectives] = {nil,{{460001}}},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [92609] = { -- Feathers in Flight
            [questKeys.exclusiveTo] = {95027},
        },
        [92612] = { -- Aid from Moonglade
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {96131},
            [questKeys.nextQuestInChain] = 96209,
            [questKeys.zoneOrSort] = zoneIDs.MOONGLADE,
        },
        [92640] = { -- Desperate Times
            [questKeys.preQuestSingle] = {94568},
            [questKeys.nextQuestInChain] = 93065,
            [questKeys.objectives] = {{{252383,nil,Questie.ICON_TYPE_TALK},{251968,nil,Questie.ICON_TYPE_TALK},{252475,nil,Questie.ICON_TYPE_TALK}}},
        },
        [92642] = { -- Disrupting Logistics
            [questKeys.preQuestSingle] = {93320},
        },
        [92643] = { -- The Turncoat
            [questKeys.preQuestSingle] = {92881},
            [questKeys.nextQuestInChain] = 92644,
            [questKeys.objectives] = {{{255013,nil,Questie.ICON_TYPE_EVENT},{253372,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [92644] = { -- Unfortunate News
            [questKeys.preQuestSingle] = {92643},
            [questKeys.nextQuestInChain] = 94568,
        },
        [92645] = { -- Breaking the Breaker
            [questKeys.preQuestSingle] = {93320},
        },
        [92646] = { -- Confront Lorthuna
            [questKeys.preQuestSingle] = {93958},
            [questKeys.nextQuestInChain] = 93836,
            [questKeys.objectives] = {},
            [questKeys.triggerEnd] = {"Confront Lorthuna", {[zoneIDs.ZEPHRAS_ISLE] = {{74.87,53.02}}}},
            [questKeys.extraObjectives] = {
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Take the portal"), 0, {{"object", 586726}}},
                {nil, Questie.ICON_TYPE_TALK, l10n("Start the fight"), 0, {{"monster", 253849}}},
            },
            [questKeys.exclusiveTo] = {93835},
        },
        [92679] = { -- Blood Tithe
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{252800,nil,Questie.ICON_TYPE_INTERACT},{252448,nil,Questie.ICON_TYPE_EVENT}}}, -- 2nd objective is Optional
            [questKeys.nextQuestInChain] = 0,
        },
        [92682] = { -- Make Yourself Useful
            [questKeys.preQuestSingle] = {92679},
        },
        [92683] = { -- Flutterfly Dust
            [questKeys.preQuestSingle] = {92679},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_INTERACT,l10n("Use the Flutterfly Swatter"),0,{{"monster",251622}}}},
        },
        [92684] = { -- Ornery Ornery Galestriders
            [questKeys.preQuestSingle] = {92679},
        },
        [92685] = { -- The Hills Have Eyes
            [questKeys.preQuestGroup] = {92682,92683,92684},
            [questKeys.nextQuestInChain] = 92693,
        },
        [92693] = { -- Standing Our Ground
            [questKeys.preQuestSingle] = {92685},
            [questKeys.nextQuestInChain] = 92703,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{252800,nil,Questie.ICON_TYPE_TALK},{252863,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [92698] = { -- What Is My Purpose?
            [questKeys.preQuestSingle] = {92679},
        },
        [92699] = { -- The Supreme Magister
            [questKeys.preQuestSingle] = {92701},
        },
        [92700] = { -- The Grand Skyseer
            [questKeys.preQuestSingle] = {92579},
        },
        [92701] = { -- To Valanaar
            [questKeys.preQuestGroup] = {92550,93927}, -- 92551 not needed
            [questKeys.nextQuestInChain] = 92699,
        },
        [92702] = { -- Branch Out
            [questKeys.nextQuestInChain] = 92064,
        },
        [92703] = { -- Deliver the News
            [questKeys.preQuestSingle] = {92693},
        },
        [92708] = { -- A Grand Adventure
            [questKeys.preQuestSingle] = {92700},
            [questKeys.objectives] = {{{251968,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [92709] = { -- A Grand Adventure
            [questKeys.preQuestSingle] = {92699},
            [questKeys.objectives] = {{{252475,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [92727] = { -- The Missing Scholar
            [questKeys.preQuestSingle] = {92699},
            [questKeys.nextQuestInChain] = 92849,
        },
        [92741] = { -- Unwelcome Visitors
            [questKeys.preQuestSingle] = {92699},
        },
        [92743] = { -- A Conqueror's Crown
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
            [questKeys.preQuestSingle] = {1369},
            [questKeys.nextQuestInChain] = 92841,
        },
        [92745] = { -- The State of the Mines
            [questKeys.preQuestGroup] = {92742,92744},
            [questKeys.nextQuestInChain] = 92747,
            [questKeys.objectives] = {{{1236},{1426}}},
        },
        [92747] = { -- Moonbrook Espionage
            [questKeys.preQuestSingle] = {92745},
            [questKeys.nextQuestInChain] = 92748,
        },
        [92748] = { -- Moonbrook Espionage
            [questKeys.preQuestSingle] = {92747},
        },
        [92749] = { -- A Dynamite Plan
            [questKeys.preQuestSingle] = {92748},
        },
        [92750] = { -- Detonation at a Distance
            [questKeys.preQuestSingle] = {92748},
            [questKeys.nextQuestInChain] = 92751,
        },
        [92751] = { -- Detonation at a Distance
            [questKeys.preQuestSingle] = {92750},
        },
        [92752] = { -- Explosive Consultation
            [questKeys.preQuestGroup] = {92749,92751},
            [questKeys.nextQuestInChain] = 92753,
        },
        [92753] = { -- Destruction in Deadmines
            [questKeys.preQuestSingle] = {92752},
            [questKeys.objectives] = {{{253370,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.nextQuestInChain] = 92819,
        },
        [92754] = { -- A New Need for Shadow Protection
            [questKeys.preQuestSingle] = {1369},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92755] = { -- Mysterious Mysticism
            [questKeys.preQuestSingle] = {1370},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [92811] = { -- Economic Warfare
            [questKeys.preQuestSingle] = {93226,94872},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.reputationReward] = {{factionIDs.MAGRAM_CLAN_CENTAUR,750},{factionIDs.GELKIS_CLAN_CENTAUR,-3750}},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 0},
            [questKeys.requiredMaxRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 42000},
        },
        [92812] = { -- Economic Warfare
            [questKeys.preQuestSingle] = {93227,94873},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.reputationReward] = {{factionIDs.GELKIS_CLAN_CENTAUR,750},{factionIDs.MAGRAM_CLAN_CENTAUR,-3750}},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 0},
            [questKeys.requiredMaxRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 42000},
        },
        [92814] = { -- I Need a Tailor
            [questKeys.preQuestSingle] = {1370},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [92817] = { -- Leather Technique
            [questKeys.preQuestSingle] = {1370},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [92818] = { -- Big, No, MASSIVE Iron Axes
            [questKeys.preQuestSingle] = {1369},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92819] = { -- Destruction in Deadmines
            [questKeys.preQuestSingle] = {92753},
            [questKeys.objectives] = {nil,{{581792}}},
        },
        [92833] = { -- Ve'han's Fall
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {92169},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [92834] = { -- Avenged Tenfold
            [questKeys.preQuestSingle] = {92840},
        },
        [92840] = { -- Catching Wind
            [questKeys.preQuestSingle] = {99260},
            [questKeys.objectives] = {nil,{{697118}}},
            [questKeys.nextQuestInChain] = 0,
        },
        [92841] = { -- Valley of Bones
            [questKeys.preQuestSingle] = {92743},
            [questKeys.nextQuestInChain] = 92844,
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92842] = { -- A Cousin Abroad
            [questKeys.requiredLevel] = 55,
            [questKeys.exclusiveTo] = {97319},
            [questKeys.zoneOrSort] = zoneIDs.WESTERN_PLAGUELANDS,
        },
        [92844] = { -- Mountain of Bones
            [questKeys.preQuestSingle] = {92841},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92846] = { -- Outcast Necromancers
            [questKeys.preQuestSingle] = {92841},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92847] = { -- Corrupting Tears
            [questKeys.preQuestGroup] = {92844,92846},
            [questKeys.nextQuestInChain] = 92873,
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92849] = { -- The Missing Scholar
            [questKeys.preQuestSingle] = {92727},
            [questKeys.nextQuestInChain] = 92850,
            [questKeys.objectives] = {{{253002,nil,Questie.ICON_TYPE_INTERACT}},{{581820}}},
        },
        [92850] = { -- The Missing Scholar
            [questKeys.finishedBy] = {{253285}},
            [questKeys.preQuestSingle] = {92849},
            [questKeys.nextQuestInChain] = 99260,
        },
        [92859] = { -- Shroud of the Winter Wilds
            [questKeys.requiredLevel] = 55,
            [questKeys.zoneOrSort] = zoneIDs.WINTERSPRING,
            [questKeys.nextQuestInChain] = 98462,
        },
        [92860] = { -- In Service of Zephras
            [questKeys.preQuestSingle] = {92840},
            [questKeys.nextQuestInChain] = 93320,
        },
        [92867] = { -- Ground to Keep
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [92871] = { -- In Service of Zephras
            [questKeys.preQuestSingle] = {93746},
            [questKeys.nextQuestInChain] = 93320,
        },
        [92873] = { -- Proof of Concept
            [questKeys.preQuestSingle] = {92847},
            [questKeys.nextQuestInChain] = 92894,
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
            [questKeys.extraObjectives] = {{{[zoneIDs.DESOLACE]={{68.47,84.71}}},Questie.ICON_TYPE_INTERACT,l10n("Use the Rudimentary Necromancy Staff"), 0}},
        },
        [92880] = { -- Return to Valanaar
            [questKeys.preQuestGroup] = {92642,92645},
            [questKeys.nextQuestInChain] = 92881,
        },
        [92881] = { -- The High Elder's Request
            [questKeys.preQuestSingle] = {92880},
            [questKeys.nextQuestInChain] = 92643,
        },
        [92893] = { -- No Mercy for the Weak
            [questKeys.preQuestSingle] = {92873},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92894] = { -- Bone Raising
            [questKeys.preQuestSingle] = {92873},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [92910] = { -- Harvesting the Harvesters
            [questKeys.nextQuestInChain] = 92911,
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
        },
        [92911] = { -- Harvesting the Harvesters
            [questKeys.preQuestSingle] = {92910},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.objectives] = {nil,nil,{{255007},{4363},{4405}}},
        },
        [92914] = { -- Strange Pylons
            [questKeys.nextQuestInChain] = 96010,
            [questKeys.objectives] = {nil,{{577959},{577960}}},
        },
        [92947] = { -- Making Our Move
            [questKeys.preQuestSingle] = {93065},
            [questKeys.nextQuestInChain] = 93958,
            [questKeys.objectives] = {{{252762},{252763},{252765},{253576,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [92959] = { -- The Dying Ancients
            [questKeys.preQuestSingle] = {91770},
            [questKeys.objectives] = {{{248709,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [92960] = { -- Siphoned Ephemeral Essence
            [questKeys.requiredLevel] = 54,
            [questKeys.nextQuestInChain] = 96003,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93016] = { -- A Brief History Lesson
            [questKeys.requiredLevel] = 35,
            [questKeys.preQuestSingle] = {96018},
            [questKeys.nextQuestInChain] = 93394,
            [questKeys.zoneOrSort] = zoneIDs.SHEN_DRALAS,
        },
        [93034] = { -- Valley of Bones
            [questKeys.preQuestSingle] = {1373},
            [questKeys.nextQuestInChain] = 93035,
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93035] = { -- Ravaging Ravagers
            [questKeys.preQuestSingle] = {93034},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93036] = { -- Infiltrating the Cult
            [questKeys.preQuestSingle] = {92517},
            [questKeys.nextQuestInChain] = 92529,
        },
        [93037] = { -- Outing Outcasts
            [questKeys.preQuestSingle] = {93034},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93041] = { -- Facing the Truth
            [questKeys.preQuestGroup] = {93035,93037},
            [questKeys.nextQuestInChain] = 93044,
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93044] = { -- A Cleansing Cry
            [questKeys.preQuestSingle] = {93041},
            [questKeys.nextQuestInChain] = 93045,
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93045] = { -- Test Your Theory
            [questKeys.preQuestSingle] = {93044},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{587339}},{{256061}},{92,9000}},
            [questKeys.requiredSourceItems] = {256058},
        },
        [93058] = { -- Saving Our Own
            [questKeys.preQuestSingle] = {93045},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
            [questKeys.objectives] = {{{253431,nil,Questie.ICON_TYPE_EVENT}},nil,nil,{92,9000}},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_OBJECT,l10n("Unlock the Ball and Chain"),0,{{"monster",254762}}}},
        },
        [93062] = { -- Bone Burying
            [questKeys.preQuestSingle] = {93045},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93065] = { -- Prepare for Battle
            [questKeys.preQuestSingle] = {92640},
            [questKeys.nextQuestInChain] = 92947,
            [questKeys.objectives] = {{{253844,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [93066] = { -- Bristleback Retreat
            [questKeys.preQuestGroup] = {92893,92894},
            [questKeys.nextQuestInChain] = 93072,
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [93072] = { -- Long-Term Solutions
            [questKeys.preQuestSingle] = {93066},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [93089] = { -- What Comes Next
            [questKeys.preQuestSingle] = {94369},
            [questKeys.nextQuestInChain] = 94946,
        },
        [93090] = { -- What Comes Next
            [questKeys.preQuestSingle] = {93836},
            [questKeys.nextQuestInChain] = 95349,
        },
        [93122] = { -- Checking Things Out
            [questKeys.preQuestGroup] = {93058,93062},
            [questKeys.nextQuestInChain] = 93128,
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
            [questKeys.triggerEnd] = {},
            [questKeys.extraObjectives] = {
                {{[zoneIDs.SHEN_DRALAS] = {{60.93,54.66}}}, Questie.ICON_TYPE_EVENT, nil, 1},
                {{[zoneIDs.SHEN_DRALAS] = {{35.23,75.41}}}, Questie.ICON_TYPE_EVENT, nil, 2},
            },
        },
        [93125] = { -- Going Home
            [questKeys.preQuestGroup] = {93058,93062}, -- might be available earlier
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
            [questKeys.triggerEnd] = {"Escort Rokren out of the Outcast Hideaway", {[zoneIDs.SHEN_DRALAS] = {{48.61,47.62}}}},
        },
        [93127] = { -- Summit Sentries
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {93407},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.objectives] = {nil,{{651979},{651987},{651986}}},
        },
        [93128] = { -- Khan Jehn
            [questKeys.preQuestSingle] = {93122},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 3000},
        },
        [93129] = { -- Threat of Starvation
            [questKeys.preQuestSingle] = {93066},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [93159] = { -- The Strange Hermit
            [questKeys.objectives] = {{{251684,nil,Questie.ICON_TYPE_TALK}}},
        },
        [93160] = { -- The Forest's Bounty
            [questKeys.preQuestSingle] = {93159},
        },
        [93161] = { -- The Ancient Hilt
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = -1,
            [questKeys.zoneOrSort] = zoneIDs.ZEPHRAS_ISLE,
            [questKeys.nextQuestInChain] = 97029,
        },
        [93162] = { -- Head of the Obliterator
            [questKeys.startedBy] = {nil,{441909}},
            [questKeys.finishedBy] = {nil,{441909}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 40,
            [questKeys.objectives] = {nil,nil,{{221257},{221256},{221259},{221258}}},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.zoneOrSort] = zoneIDs.SEARING_GORGE,
        },
        [93165] = { -- Mercy Falls on Deaf Ears
            [questKeys.preQuestSingle] = {94484,94493},
            [questKeys.nextQuestInChain] = 93459,
        },
        [93172] = { -- Free the Hollows
            [questKeys.preQuestSingle] = {93159},
            [questKeys.objectives] = {{{251676}}},
        },
        [93176] = { -- My Little Friends
            [questKeys.objectives] = {nil,nil,{{213566,nil,Questie.ICON_TYPE_INTERACT},{213568,nil,Questie.ICON_TYPE_INTERACT},{213567,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredSourceItems] = {213562,213563},
        },
        [93188] = { -- Return to Orgrul
            [questKeys.preQuestGroup] = {93072,93129},
            [questKeys.nextQuestInChain] = 93196,
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
        },
        [93196] = { -- Khan Jehn
            [questKeys.preQuestSingle] = {93188},
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 3000},
            [questKeys.objectives] = {{{254357,nil,Questie.ICON_TYPE_INTERACT}},nil,nil,{93,9000}},
        },
        [93197] = { -- Mending Communications
            [questKeys.requiredLevel] = 56,
            [questKeys.nextQuestInChain] = 93406,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93224] = { -- Carved Centaur Totems
            [questKeys.exclusiveTo] = {93225},
        },
        [93225] = { -- Carved Centaur Totems
            [questKeys.exclusiveTo] = {93224},
        },
        [93226] = { -- Buying Friendship: Magram
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 0},
            [questKeys.preQuestSingle] = {93224,93225},
            [questKeys.exclusiveTo] = {93227,94872,94873},
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.MAGRAM_CLAN_CENTAUR,0}},
            [questKeys.nextQuestInChain] = 92811,
        },
        [93227] = { -- Buying Friendship: Gelkis
            [questKeys.startedBy] = {{5396,253140}},
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 0},
            [questKeys.preQuestSingle] = {93224,93225},
            [questKeys.exclusiveTo] = {93226,94872,94873},
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.GELKIS_CLAN_CENTAUR,0}},
            [questKeys.nextQuestInChain] = 92812,
        },
        [93269] = { -- Top of the Post
            [questKeys.requiredLevel] = 56,
            [questKeys.preQuestSingle] = {93406},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93314] = { -- The Gods of the Summit
            [questKeys.startedBy] = {{278025}},
            [questKeys.finishedBy] = {{278025}},
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 99600,
            [questKeys.objectives] = {{{257638},{250077},{250074}}},
        },
        [93318] = { -- WANTED: Vulgara the Insatiable
            [questKeys.preQuestSingle] = {92514,93461},
        },
        [93319] = { -- Pilfered Windstones
            [questKeys.preQuestSingle] = {92514,93461},
        },
        [93320] = { -- Tower Defense
            [questKeys.preQuestSingle] = {92860,92871},
        },
        [93341] = { -- Forlorn Gardens
            [questKeys.preQuestSingle] = {93394},
        },
        [93362] = { -- What They've Done to My Peonies
            [questKeys.preQuestSingle] = {93341},
        },
        [93383] = { -- Contents Under Pressure
            [questKeys.preQuestSingle] = {96559},
        },
        [93394] = { -- Meeting the Magister
            [questKeys.preQuestSingle] = {93016},
        },
        [93404] = { -- Rot and Regret
            [questKeys.preQuestSingle] = {93594},
            [questKeys.nextQuestInChain] = 93601,
            [questKeys.objectives] = {{{254674,nil,Questie.ICON_TYPE_INTERACT}},nil,{{258296}}},
        },
        [93406] = { -- Unfrozen Deliveries
            [questKeys.preQuestSingle] = {93197},
        },
        [93407] = { -- A Thorn in the Paw
            [questKeys.requiredLevel] = 57,
            [questKeys.nextQuestInChain] = 93547,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93422] = { -- Blackthorne Blackout
            [questKeys.preQuestGroup] = {92533,93127},
        },
        [93429] = { -- Blood of My Blood
            [questKeys.objectives] = {nil,nil,nil,nil,{{{759,760,761,762,763,1106},759}}},
        },
        [93443] = { -- Lost Shipping Crate
            [questKeys.exclusiveTo] = {94841,94895,94930},
        },
        [93444] = { -- Bait the Beast
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{652140}},{{274162}}},
            [questKeys.requiredSourceItems] = {274151},
            [questKeys.preQuestGroup] = {92329,92533,93407},
            [questKeys.nextQuestInChain] = 96301,
        },
        [93450] = { -- Phantasmal Problems
            [questKeys.preQuestSingle] = {93394},
            [questKeys.nextQuestInChain] = 93546,
            [questKeys.requiredSourceItems] = {258734},
            [questKeys.extraObjectives] = {{{[zoneIDs.SHEN_DRALAS]={{41.4,78.62}}},Questie.ICON_TYPE_EVENT,l10n("With the Unfinished Master Sword in your inventory, jump down"), 0}},
        },
        [93459] = { -- More Al'Aketh Ears
            [questKeys.preQuestSingle] = {93165},
            [questKeys.objectivesText] = {}, -- turn in only quest, no objectivesText for these
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [93461] = { -- Welcome to Shen'dar Village
            [questKeys.objectives] = {{{251903,nil,Questie.ICON_TYPE_TALK},{254089,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.nextQuestInChain] = 0,
        },
        [93464] = { -- The Visiting Mage
            [questKeys.preQuestSingle] = {1389},
            [questKeys.nextQuestInChain] = 93465,
        },
        [93465] = { -- Notes on Draenethyst
            [questKeys.preQuestSingle] = {93464},
            [questKeys.nextQuestInChain] = 93678,
            [questKeys.requiredSourceItems] = {259357},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Use the Burning Keystone"), 0, {{"object", 613843}}}},
        },
        [93510] = { -- Wake Memories
            [questKeys.preQuestSingle] = {96550},
            [questKeys.requiredRaces] = raceIDs.HUMAN + raceIDs.DWARF + raceIDs.GNOME + raceIDs.UNDEAD + raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{255305,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.nextQuestInChain] = 93551,
        },
        [93521] = { -- Challenger of the Gods
            [questKeys.preQuestSingle] = {},
            [questKeys.preQuestGroup] = {},
            [questKeys.availableStartingWith] = 92833, -- you can take the quest after you complete objective for 92833
        },
        [93546] = { -- Spectral Iron Ore
            [questKeys.preQuestSingle] = {93450},
            [questKeys.nextQuestInChain] = 96060,
        },
        [93547] = { -- A Thorny Solution
            [questKeys.preQuestSingle] = {93407},
            [questKeys.objectives] = {nil,{{613773},{659199},{659200}}},
        },
        [93551] = { -- Praise
            [questKeys.requiredRaces] = raceIDs.HUMAN + raceIDs.DWARF + raceIDs.GNOME + raceIDs.UNDEAD + raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 93567,
        },
        [93552] = { -- Harvesting Windstones
            [questKeys.preQuestSingle] = {92461},
        },
        [93567] = { -- Ends Meet
            [questKeys.requiredLevel] = 56,
            [questKeys.preQuestSingle] = {92102,93551},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{265375,nil,Questie.ICON_TYPE_TALK}}},
        },
        [93568] = { -- Partially Digested Collar
            [questKeys.startedBy] = {nil,nil,{259461}},
            [questKeys.requiredLevel] = 35,
            [questKeys.zoneOrSort] = zoneIDs.SHEN_DRALAS,
        },
        [93572] = { -- To Serve The Draenei
            [questKeys.requiredLevel] = 45,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {93685},
            [questKeys.nextQuestInChain] = 93686,
            [questKeys.zoneOrSort] = zoneIDs.BLASTED_LANDS,
            [questKeys.triggerEnd] = {"Protect the draenei refugees as they pass through Kum'isha's rift", {[zoneIDs.BLASTED_LANDS] = {{51.99,35.6}}}},
        },
        [93574] = { -- Corpsefeeder's Carapace
            [questKeys.startedBy] = {nil,nil,{259893}},
        },
        [93584] = { -- Cult Closure
            [questKeys.requiredLevel] = 56,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.nextQuestInChain] = 96303,
        },
        [93585] = { -- This Light of Mine
            [questKeys.triggerEnd] = {"Confront Lorthuna", {[zoneIDs.SWAMP_OF_SORROWS] = {{26,31.5}}}},
        },
        [93594] = { -- Word of the Woods
            [questKeys.preQuestSingle] = {93341},
            [questKeys.nextQuestInChain] = 93404,
        },
        [93601] = { -- Passing the Blame
            [questKeys.requiredLevel] = 35,
            [questKeys.preQuestSingle] = {93404},
            [questKeys.nextQuestInChain] = 93604,
            [questKeys.zoneOrSort] = zoneIDs.SHEN_DRALAS,
        },
        [93604] = { -- Agamaggan's Blood
            [questKeys.preQuestSingle] = {93601},
            [questKeys.nextQuestInChain] = 93606,
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Use the Cauldron"), 0, {{"object", 614524}}}},
        },
        [93606] = { -- Not on Squealing Terms
            [questKeys.preQuestSingle] = {93604},
            [questKeys.nextQuestInChain] = 93609,
            [questKeys.requiredSourceItems] = {260245},
        },
        [93609] = { -- Forlorn Necklace
            [questKeys.startedBy] = {nil,nil,{260247}},
            [questKeys.preQuestSingle] = {93606},
        },
        [93617] = { -- Prey and Predator
            [questKeys.requiredLevel] = 54,
            [questKeys.preQuestSingle] = {96978},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93644] = { -- Tattered Journal
            [questKeys.startedBy] = {nil,nil,{260347}},
            [questKeys.requiredLevel] = 35,
            [questKeys.zoneOrSort] = zoneIDs.SHEN_DRALAS,
        },
        [93678] = { -- Abridged Notes on Draenethyst
            [questKeys.preQuestSingle] = {93465},
            [questKeys.nextQuestInChain] = 93679,
        },
        [93679] = { -- Visions of Another
            [questKeys.requiredLevel] = 45,
            [questKeys.preQuestSingle] = {93678},
            [questKeys.nextQuestInChain] = 93684,
            [questKeys.zoneOrSort] = zoneIDs.SWAMP_OF_SORROWS,
            [questKeys.triggerEnd] = {"Watch Onku's vision with Magtoor", {[zoneIDs.SWAMP_OF_SORROWS] = {{24.69,31.48}}}},
        },
        [93684] = { -- The Found One
            [questKeys.requiredLevel] = 45,
            [questKeys.preQuestSingle] = {93679},
            [questKeys.nextQuestInChain] = 93685,
            [questKeys.zoneOrSort] = zoneIDs.BLASTED_LANDS,
        },
        [93685] = { -- To Serve Kum'isha
            [questKeys.requiredLevel] = 45,
            [questKeys.preQuestSingle] = {93684},
            [questKeys.nextQuestInChain] = 93572,
            [questKeys.zoneOrSort] = zoneIDs.BLASTED_LANDS,
        },
        [93686] = { -- Kum'isha's Endeavors
            [questKeys.requiredLevel] = 45,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {93572},
            [questKeys.zoneOrSort] = zoneIDs.BLASTED_LANDS,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [93735] = { -- The Broken Construct
            [questKeys.preQuestSingle] = {92700},
            [questKeys.nextQuestInChain] = 93737,
        },
        [93736] = { -- Unwelcome Spirits
            [questKeys.preQuestSingle] = {92700},
        },
        [93737] = { -- The Broken Construct
            [questKeys.preQuestSingle] = {93735},
            [questKeys.nextQuestInChain] = 93738,
            [questKeys.objectives] = {{{256083,nil,Questie.ICON_TYPE_EVENT}},nil,{{260881},{260883},{260880}}},
        },
        [93738] = { -- The Broken Construct
            [questKeys.preQuestSingle] = {93737},
            [questKeys.nextQuestInChain] = 93746,
        },
        [93739] = { -- Exploring the Horde
            [questKeys.preQuestSingle] = {95350},
            [questKeys.objectives] = {{{3230,nil,Questie.ICON_TYPE_TALK},{10540,nil,Questie.ICON_TYPE_TALK},{3057,nil,Questie.ICON_TYPE_TALK},{10181,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.requiredSourceItems] = {285357},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [93740] = { -- Blood for Blood
            [questKeys.preQuestSingle] = {93746},
        },
        [93746] = { -- A Firm Response
            [questKeys.preQuestSingle] = {93738},
            [questKeys.objectives] = {{{256247,nil,Questie.ICON_TYPE_TALK}}},
        },
        [93747] = { -- Violence Into Verdure
            [questKeys.preQuestSingle] = {95568},
            [questKeys.objectives] = {nil,{{642327},{642498},{642501}}},
        },
        [93759] = { -- The Bounty of Nature
            [questKeys.preQuestGroup] = {94479,95568,95569},
        },
        [93773] = { -- The Pact
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95006},
            [questKeys.nextQuestInChain] = 96930,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93791] = { -- Speak with Belann
            [questKeys.nextQuestInChain] = 93797,
        },
        [93797] = { -- Boughs in the Wind
            [questKeys.preQuestSingle] = {93791},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [93825] = { -- Barkbound Blessings
            [questKeys.preQuestSingle] = {91697},
        },
        [93826] = { -- Deal Dread to Deadwood
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {91697},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93827] = { -- Windswept Wards
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {91697},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93828] = { -- Herbs of the Hollow
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,0}, -- doesn't seem to have prequest
            [questKeys.objectives] = {nil,{{617129}}},
        },
        [93830] = { -- Water of Hyjal
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,0}, -- doesn't seem to have prequest
        },
        [93831] = { -- Sweetpaw Jam
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {92111},
            [questKeys.nextQuestInChain] = 91697,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [93832] = { -- Shatter the Stonewatchers
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,3000},
        },
        [93833] = { -- Wicked Wisdom
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,0}, -- doesn't seem to have prequest
        },
        [93834] = { -- Burrow Beetles
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,0}, -- doesn't seem to have prequest
        },
        [93835] = { -- Confront Lorthuna
            [questKeys.preQuestSingle] = {93958},
            [questKeys.nextQuestInChain] = 94369,
            [questKeys.objectives] = {},
            [questKeys.triggerEnd] = {"Confront Lorthuna", {[zoneIDs.ZEPHRAS_ISLE] = {{74.87,53.02}}}},
            [questKeys.extraObjectives] = {
                {nil, Questie.ICON_TYPE_OBJECT, l10n("Take the portal"), 0, {{"object", 586726}}},
                {nil, Questie.ICON_TYPE_TALK, l10n("Start the fight"), 0, {{"monster", 253847}}},
            },
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.exclusiveTo] = {92646},
        },
        [93836] = { -- The Fate of Zephras
            [questKeys.preQuestSingle] = {92646},
            [questKeys.nextQuestInChain] = 93090,
            [questKeys.objectives] = {{{252476,nil,Questie.ICON_TYPE_TALK}}},
        },
        [93848] = { -- Work Well Done
            [questKeys.preQuestSingle] = {92833},
        },
        [93862] = { -- Crate Return
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.startedBy] = {{256386,256390}},
            [questKeys.finishedBy] = {{256386,256390}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [93925] = { -- Beads for Brerufa
            [questKeys.requiredLevel] = 54,
            [questKeys.questLevel] = 57,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {93952},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [93926] = { -- The Western Watch
            [questKeys.preQuestSingle] = {92528},
            [questKeys.nextQuestInChain] = 93927,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{252155,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [93927] = { -- A Last Request
            [questKeys.preQuestSingle] = {93926},
            [questKeys.objectives] = {{{256966}},nil,{{254871},{263415},{263418}}}, -- double whammy
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [93948] = { -- Deliver the Signet
            [questKeys.finishedBy] = {{252476}},
            [questKeys.preQuestGroup] = {92550,93927}, -- 92551 not needed
            [questKeys.nextQuestInChain] = 93949,
        },
        [93949] = { -- Bugged
            [questKeys.preQuestSingle] = {93948},
            [questKeys.objectives] = {{{251727}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [93951] = { -- A Little Beauty
            [questKeys.preQuestSingle] = {92514,93461},
        },
        [93958] = { -- The Inner Sanctum
            [questKeys.preQuestSingle] = {92947},
        },
        [93963] = { -- Exploring the Alliance
            [questKeys.preQuestSingle] = {94947},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{275491,nil,Questie.ICON_TYPE_TALK},{7937,nil,Questie.ICON_TYPE_TALK},{2784,nil,Questie.ICON_TYPE_TALK},{7999,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.requiredSourceItems] = {285356},
            [questKeys.reputationReward] = {{factionIDs.ALLIANCE, 100}, {factionIDs.GNOMEREGAN_EXILES, 175}, {factionIDs.STORMWIND, 175}, {factionIDs.DARNASSUS, 175}, {factionIDs.IRONFORGE, 175}, {factionIDs.KIRIN_TOR_FOREVER, 100}},
        },
        [93976] = { -- The Goblin Trader
            [questKeys.preQuestSingle] = {93788},
            [questKeys.nextQuestInChain] = 95288,
        },
        [94003] = { -- The Skybreaker Bulwark
            [questKeys.requiredClasses] = classIDs.WARRIOR,
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94004] = { -- Craftsman's Writ: Elixir of Ogre's Strength
            [questKeys.startedBy] = {nil,nil,{264011}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94006] = { -- The Great Ursera Spirit
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.nextQuestInChain] = 94638,
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94007] = { -- Taming the Beast
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94013] = { -- Taming the Beast
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.preQuestSingle] = {94979},
            [questKeys.nextQuestInChain] = 94050,
            [questKeys.objectives] = {{{250874,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.exclusiveTo] = {6063},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94050] = { -- Training the Beast
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.preQuestSingle] = {94013},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94212] = { -- Craftsman's Writ: Elixir of Wisdom
            [questKeys.startedBy] = {nil,nil,{264012}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94213] = { -- Craftsman's Writ: Lesser Mana Potion
            [questKeys.startedBy] = {nil,nil,{264013}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94214] = { -- Craftsman's Writ: Shadow Protection Potion
            [questKeys.startedBy] = {nil,nil,{264014}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94215] = { -- Craftsman's Writ: Free Action Potion
            [questKeys.startedBy] = {nil,nil,{264015}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94216] = { -- Craftsman's Writ: Elixir of Lesser Agility
            [questKeys.startedBy] = {nil,nil,{264016}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94217] = { -- Craftsman's Writ: Lesser Troll's Blood Elixir
            [questKeys.startedBy] = {nil,nil,{264017}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94218] = { -- Craftsman's Writ: Elixir of Defense
            [questKeys.startedBy] = {nil,nil,{264018}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94219] = { -- Craftsman's Writ: Draught of Water Breathing
            [questKeys.startedBy] = {nil,nil,{264019}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94220] = { -- Craftsman's Writ: Pearl-Handled Dagger
            [questKeys.startedBy] = {nil,nil,{264020}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94221] = { -- Craftsman's Writ: Golden Rod
            [questKeys.startedBy] = {nil,nil,{264021}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94222] = { -- Craftsman's Writ: Iridescent Hammer
            [questKeys.startedBy] = {nil,nil,{264022}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94223] = { -- Craftsman's Writ: Silver Skeleton Key
            [questKeys.startedBy] = {nil,nil,{264023}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94224] = { -- Craftsman's Writ: Heavy Bronze Mace
            [questKeys.startedBy] = {nil,nil,{264024}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94225] = { -- Craftsman's Writ: Rough Bronze Leggings
            [questKeys.startedBy] = {nil,nil,{264025}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94226] = { -- Craftsman's Writ: Green Iron Gauntlets
            [questKeys.startedBy] = {nil,nil,{264026}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94227] = { -- Craftsman's Writ: Big Bronze Knife
            [questKeys.startedBy] = {nil,nil,{264027}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94228] = { -- Craftsman's Writ: Green Iron Boots
            [questKeys.startedBy] = {nil,nil,{264028}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94229] = { -- Craftsman's Writ: Ornate Spyglass
            [questKeys.startedBy] = {nil,nil,{264029}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94230] = { -- Craftsman's Writ: Explosive Sheep
            [questKeys.startedBy] = {nil,nil,{264030}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94231] = { -- Craftsman's Writ: Moonsight Rifle
            [questKeys.startedBy] = {nil,nil,{264031}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94232] = { -- Craftsman's Writ: Minor Recombobulator
            [questKeys.startedBy] = {nil,nil,{264032}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94233] = { -- Craftsman's Writ: Practice Lock
            [questKeys.startedBy] = {nil,nil,{264033}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94234] = { -- Craftsman's Writ: Shadow Goggles
            [questKeys.startedBy] = {nil,nil,{264034}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94235] = { -- Craftsman's Writ: Gnomish Universal Remote
            [questKeys.startedBy] = {nil,nil,{264035}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94236] = { -- Craftsman's Writ: Big Bronze Bomb
            [questKeys.startedBy] = {nil,nil,{264036}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94237] = { -- Craftsman's Writ: Crafted Solid Shot
            [questKeys.startedBy] = {nil,nil,{264037}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94238] = { -- Craftsman's Writ: Heavy Leather Ball
            [questKeys.startedBy] = {nil,nil,{264038}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94239] = { -- Craftsman's Writ: Fine Leather Pants
            [questKeys.startedBy] = {nil,nil,{264039}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94240] = { -- Craftsman's Writ: Herbalist's Gloves
            [questKeys.startedBy] = {nil,nil,{264040}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94241] = { -- Craftsman's Writ: Dark Leather Tunic
            [questKeys.startedBy] = {nil,nil,{264041}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94242] = { -- Craftsman's Writ: Pilferer's Gloves
            [questKeys.startedBy] = {nil,nil,{264042}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94243] = { -- Craftsman's Writ: Heavy Quiver
            [questKeys.startedBy] = {nil,nil,{264043}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94244] = { -- Craftsman's Writ: Dark Leather Shoulders
            [questKeys.startedBy] = {nil,nil,{264044}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94245] = { -- Craftsman's Writ: Barbaric Gloves
            [questKeys.startedBy] = {nil,nil,{264045}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94246] = { -- Craftsman's Writ: Red Whelp Gloves
            [questKeys.startedBy] = {nil,nil,{264046}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94247] = { -- Craftsman's Writ: Lesser Wizard's Robe
            [questKeys.startedBy] = {nil,nil,{264047}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94248] = { -- Craftsman's Writ: Blue Overalls
            [questKeys.startedBy] = {nil,nil,{264048}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94249] = { -- Craftsman's Writ: Azure Silk Hood
            [questKeys.startedBy] = {nil,nil,{264049}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94250] = { -- Craftsman's Writ: Small Silk Pack
            [questKeys.startedBy] = {nil,nil,{264050}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94251] = { -- Craftsman's Writ: Phoenix Pants
            [questKeys.startedBy] = {nil,nil,{264051}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94252] = { -- Craftsman's Writ: Red Woolen Boots
            [questKeys.startedBy] = {nil,nil,{264052}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94253] = { -- Craftsman's Writ: Colorful Kilt
            [questKeys.startedBy] = {nil,nil,{264053}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94254] = { -- Craftsman's Writ: Greater Adept's Robe
            [questKeys.startedBy] = {nil,nil,{264054}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94255] = { -- Craftsman's Writ: Spider Silk Slippers
            [questKeys.startedBy] = {nil,nil,{264055}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 10,
        },
        [94256] = { -- Craftsman's Writ: Frost Protection Potion
            [questKeys.startedBy] = {nil,nil,{264056}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94257] = { -- Craftsman's Writ: Lesser Invisibility Potion
            [questKeys.startedBy] = {nil,nil,{264057}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94258] = { -- Craftsman's Writ: Lesser Stoneshield Potion
            [questKeys.startedBy] = {nil,nil,{264058}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94259] = { -- Craftsman's Writ: Nature Protection Potion
            [questKeys.startedBy] = {nil,nil,{264059}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94260] = { -- Craftsman's Writ: Catseye Draught
            [questKeys.startedBy] = {nil,nil,{264060}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94261] = { -- Craftsman's Writ: Great Rage Potion
            [questKeys.startedBy] = {nil,nil,{264061}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94262] = { -- Craftsman's Writ: Mana Potion
            [questKeys.startedBy] = {nil,nil,{264062}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94263] = { -- Craftsman's Writ: Fire Protection Potion
            [questKeys.startedBy] = {nil,nil,{264063}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94264] = { -- Craftsman's Writ: Shadow Oil
            [questKeys.startedBy] = {nil,nil,{264064}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94265] = { -- Craftsman's Writ: Goblin Rocket Fuel
            [questKeys.startedBy] = {nil,nil,{264065}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94266] = { -- Craftsman's Writ: Elixir of Agility
            [questKeys.startedBy] = {nil,nil,{264066}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94267] = { -- Craftsman's Writ: Wildvine Potion
            [questKeys.startedBy] = {nil,nil,{264067}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94268] = { -- Craftsman's Writ: Steel Plate Helm
            [questKeys.startedBy] = {nil,nil,{264068}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94269] = { -- Craftsman's Writ: Inlaid Mithril Cylinder
            [questKeys.startedBy] = {nil,nil,{264069}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94270] = { -- Craftsman's Writ: Steel Weapon Chain
            [questKeys.startedBy] = {nil,nil,{264070}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94271] = { -- Craftsman's Writ: Ornate Mithril Shoulders
            [questKeys.startedBy] = {nil,nil,{264071}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94272] = { -- Craftsman's Writ: Blue Glittering Axe
            [questKeys.startedBy] = {nil,nil,{264072}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94273] = { -- Craftsman's Writ: Moonsteel Broadsword
            [questKeys.startedBy] = {nil,nil,{264073}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94274] = { -- Craftsman's Writ: Golden Scale Coif
            [questKeys.startedBy] = {nil,nil,{264074}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94275] = { -- Craftsman's Writ: Solid Sharpening Stone
            [questKeys.startedBy] = {nil,nil,{264075}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94276] = { -- Craftsman's Writ: Wicked Mithril Blade
            [questKeys.startedBy] = {nil,nil,{264076}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94277] = { -- Craftsman's Writ: Truesilver Rod
            [questKeys.startedBy] = {nil,nil,{264077}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94278] = { -- Craftsman's Writ: Golden Scale Gauntlets
            [questKeys.startedBy] = {nil,nil,{264078}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94279] = { -- Craftsman's Writ: Heavy Mithril Axe
            [questKeys.startedBy] = {nil,nil,{264079}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94280] = { -- Craftsman's Writ: Mechanical Dragonling
            [questKeys.startedBy] = {nil,nil,{264080}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94281] = { -- Craftsman's Writ: Advanced Target Dummy
            [questKeys.startedBy] = {nil,nil,{264081}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94282] = { -- Craftsman's Writ: Craftsman's Monocle
            [questKeys.startedBy] = {nil,nil,{264082}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94283] = { -- Craftsman's Writ: Goblin Land Mine
            [questKeys.startedBy] = {nil,nil,{264083}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94284] = { -- Craftsman's Writ: Catseye Ultra Goggles
            [questKeys.startedBy] = {nil,nil,{264084}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94285] = { -- Craftsman's Writ: Unstable Trigger
            [questKeys.startedBy] = {nil,nil,{264085}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94286] = { -- Craftsman's Writ: Flash Bomb
            [questKeys.startedBy] = {nil,nil,{264086}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94287] = { -- Craftsman's Writ: Fire Goggles
            [questKeys.startedBy] = {nil,nil,{264087}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94288] = { -- Craftsman's Writ: Mithril Frag Bomb
            [questKeys.startedBy] = {nil,nil,{264088}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94289] = { -- Craftsman's Writ: Gyromatic Micro-Adjuster
            [questKeys.startedBy] = {nil,nil,{264089}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94290] = { -- Craftsman's Writ: Mechanical Repair Kit
            [questKeys.startedBy] = {nil,nil,{264090}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94291] = { -- Craftsman's Writ: Dark Iron Bomb
            [questKeys.startedBy] = {nil,nil,{264091}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94292] = { -- Craftsman's Writ: Comfortable Leather Hat
            [questKeys.startedBy] = {nil,nil,{264092}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94293] = { -- Craftsman's Writ: Guardian Cloak
            [questKeys.startedBy] = {nil,nil,{264093}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94294] = { -- Craftsman's Writ: Dusky Bracers
            [questKeys.startedBy] = {nil,nil,{264094}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94295] = { -- Craftsman's Writ: Wild Leather Helmet
            [questKeys.startedBy] = {nil,nil,{264095}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94296] = { -- Craftsman's Writ: Wild Leather Shoulders
            [questKeys.startedBy] = {nil,nil,{264096}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94297] = { -- Craftsman's Writ: Quickdraw Quiver
            [questKeys.startedBy] = {nil,nil,{264097}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94298] = { -- Craftsman's Writ: Swift Boots
            [questKeys.startedBy] = {nil,nil,{264098}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94299] = { -- Craftsman's Writ: Nightscape Shoulders
            [questKeys.startedBy] = {nil,nil,{264099}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94300] = { -- Craftsman's Writ: Big Voodoo Mask
            [questKeys.startedBy] = {nil,nil,{264100}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94301] = { -- Craftsman's Writ: Big Voodoo Robe
            [questKeys.startedBy] = {nil,nil,{264101}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94302] = { -- Craftsman's Writ: Turtle Scale Breastplate
            [questKeys.startedBy] = {nil,nil,{264102}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94303] = { -- Craftsman's Writ: Thick Leather Ammo Pouch
            [questKeys.startedBy] = {nil,nil,{264103}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94304] = { -- Craftsman's Writ: Mageweave Bag
            [questKeys.startedBy] = {nil,nil,{264104}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94305] = { -- Craftsman's Writ: Shadoweave Gloves
            [questKeys.startedBy] = {nil,nil,{264105}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94306] = { -- Craftsman's Writ: Crimson Silk Robe
            [questKeys.startedBy] = {nil,nil,{264106}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94307] = { -- Craftsman's Writ: Shadoweave Robe
            [questKeys.startedBy] = {nil,nil,{264107}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94308] = { -- Craftsman's Writ: Enchanted Mageweave Pouch
            [questKeys.startedBy] = {nil,nil,{264108}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94309] = { -- Craftsman's Writ: Star Belt
            [questKeys.startedBy] = {nil,nil,{264109}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94310] = { -- Craftsman's Writ: Black Mageweave Vest
            [questKeys.startedBy] = {nil,nil,{264110}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94311] = { -- Craftsman's Writ: Red Mageweave Pants
            [questKeys.startedBy] = {nil,nil,{264111}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94312] = { -- Craftsman's Writ: Orange Martial Shirt
            [questKeys.startedBy] = {nil,nil,{264112}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94313] = { -- Craftsman's Writ: White Bandit Mask
            [questKeys.startedBy] = {nil,nil,{264113}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94314] = { -- Craftsman's Writ: Cindercloth Robe
            [questKeys.startedBy] = {nil,nil,{264114}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94315] = { -- Craftsman's Writ: Earthen Silk Belt
            [questKeys.startedBy] = {nil,nil,{264115}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 20,
        },
        [94316] = { -- Craftsman's Writ: Potion of Demonslaying
            [questKeys.startedBy] = {nil,nil,{264116}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94317] = { -- Craftsman's Writ: Dreamless Sleep Potion
            [questKeys.startedBy] = {nil,nil,{264117}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94318] = { -- Craftsman's Writ: Greater Fire Protection Potion
            [questKeys.startedBy] = {nil,nil,{264118}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94319] = { -- Craftsman's Writ: Draught of Detect Demon
            [questKeys.startedBy] = {nil,nil,{264119}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94320] = { -- Craftsman's Writ: Gift of Arthas
            [questKeys.startedBy] = {nil,nil,{264120}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94321] = { -- Craftsman's Writ: Flask of Chromatic Resistance
            [questKeys.startedBy] = {nil,nil,{264121}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94322] = { -- Craftsman's Writ: Limited Invulnerability Potion
            [questKeys.startedBy] = {nil,nil,{264122}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94323] = { -- Craftsman's Writ: Major Rejuvenation Potion
            [questKeys.startedBy] = {nil,nil,{264123}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94324] = { -- Craftsman's Writ: Distilled Firewater
            [questKeys.startedBy] = {nil,nil,{264124}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94325] = { -- Craftsman's Writ: Radiant Circlet
            [questKeys.startedBy] = {nil,nil,{264125}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94326] = { -- Craftsman's Writ: Radiant Belt
            [questKeys.startedBy] = {nil,nil,{264126}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94327] = { -- Craftsman's Writ: Orcish War Leggings
            [questKeys.startedBy] = {nil,nil,{264127}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94328] = { -- Craftsman's Writ: Mithril Spurs
            [questKeys.startedBy] = {nil,nil,{264128}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94329] = { -- Craftsman's Writ: Imperial Plate Chest
            [questKeys.startedBy] = {nil,nil,{264129}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94330] = { -- Craftsman's Writ: Darkrune Gauntlets
            [questKeys.startedBy] = {nil,nil,{264130}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94331] = { -- Craftsman's Writ: Huge Thorium Battleaxe
            [questKeys.startedBy] = {nil,nil,{264131}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94332] = { -- Craftsman's Writ: Arcanite Skeleton Key
            [questKeys.startedBy] = {nil,nil,{264132}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94333] = { -- Craftsman's Writ: Ebon Shiv
            [questKeys.startedBy] = {nil,nil,{264133}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94334] = { -- Craftsman's Writ: Masterwork Target Dummy
            [questKeys.startedBy] = {nil,nil,{264134}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94335] = { -- Craftsman's Writ: Green Lens
            [questKeys.startedBy] = {nil,nil,{264135}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94336] = { -- Craftsman's Writ: Lifelike Mechanical Toad
            [questKeys.startedBy] = {nil,nil,{264136}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94337] = { -- Craftsman's Writ: Gnomish Alarm-O-Bot
            [questKeys.startedBy] = {nil,nil,{264137}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94338] = { -- Craftsman's Writ: Goblin Jumper Cables XL
            [questKeys.startedBy] = {nil,nil,{264138}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94339] = { -- Craftsman's Writ: Field Repair Bot 74A
            [questKeys.startedBy] = {nil,nil,{264139}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94340] = { -- Craftsman's Writ: Truesilver Transformer
            [questKeys.startedBy] = {nil,nil,{264140}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94341] = { -- Craftsman's Writ: Sniper Scope
            [questKeys.startedBy] = {nil,nil,{264141}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94342] = { -- Craftsman's Writ: Tranquil Mechanical Yeti
            [questKeys.startedBy] = {nil,nil,{264142}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94343] = { -- Craftsman's Writ: Wicked Leather Pants
            [questKeys.startedBy] = {nil,nil,{264143}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94344] = { -- Craftsman's Writ: Gordok Ogre Suit
            [questKeys.startedBy] = {nil,nil,{264144}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94345] = { -- Craftsman's Writ: Volcanic Breastplate
            [questKeys.startedBy] = {nil,nil,{264145}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94346] = { -- Craftsman's Writ: Runic Leather Headband
            [questKeys.startedBy] = {nil,nil,{264146}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94347] = { -- Craftsman's Writ: Wicked Leather Bracers
            [questKeys.startedBy] = {nil,nil,{264147}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94348] = { -- Craftsman's Writ: Chimeric Vest
            [questKeys.startedBy] = {nil,nil,{264148}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94349] = { -- Craftsman's Writ: Heavy Scorpid Helm
            [questKeys.startedBy] = {nil,nil,{264149}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94350] = { -- Craftsman's Writ: Runic Leather Bracers
            [questKeys.startedBy] = {nil,nil,{264150}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94351] = { -- Craftsman's Writ: Frostsaber Boots
            [questKeys.startedBy] = {nil,nil,{264151}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94352] = { -- Craftsman's Writ: Wizardweave Turban
            [questKeys.startedBy] = {nil,nil,{264152}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94353] = { -- Craftsman's Writ: Runecloth Bag
            [questKeys.startedBy] = {nil,nil,{264153}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94354] = { -- Craftsman's Writ: Runecloth Boots
            [questKeys.startedBy] = {nil,nil,{264154}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94355] = { -- Craftsman's Writ: Tuxedo Jacket
            [questKeys.startedBy] = {nil,nil,{264155}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94356] = { -- Craftsman's Writ: Felcloth Boots
            [questKeys.startedBy] = {nil,nil,{264156}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94357] = { -- Craftsman's Writ: Cenarion Herb Bag
            [questKeys.startedBy] = {nil,nil,{264157}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94358] = { -- Craftsman's Writ: Shadoweave Mask
            [questKeys.startedBy] = {nil,nil,{264158}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94359] = { -- Craftsman's Writ: Ghostweave Vest
            [questKeys.startedBy] = {nil,nil,{264159}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94360] = { -- Craftsman's Writ: Soul Pouch
            [questKeys.startedBy] = {nil,nil,{264160}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredLevel] = 35,
        },
        [94369] = { -- The Fate of Zephras
            [questKeys.preQuestSingle] = {93835},
            [questKeys.nextQuestInChain] = 93089,
            [questKeys.objectives] = {{{252476,nil,Questie.ICON_TYPE_TALK}}},
        },
        [94373] = { -- Call of Earth
            [questKeys.nextQuestInChain] = 94374,
            [questKeys.exclusiveTo] = {1516,1519,92466},
        },
        [94374] = { -- Call of Earth
            [questKeys.preQuestSingle] = {1516,1519,92466,94373},
            [questKeys.nextQuestInChain] = 94375,
            [questKeys.exclusiveTo] = {1517,1520,92467},
        },
        [94375] = { -- Call of Earth
            [questKeys.preQuestSingle] = {1517,1520,92467,94374},
            [questKeys.startedBy_add] = {{257446}},
            [questKeys.exclusiveTo] = {1518,1521,92468},
        },
        [94399] = { -- Ravasaur Provisions
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [94400] = { -- Silithid Intrusion
            [questKeys.name] = "Silithid Intrusion",
            [questKeys.startedBy] = {{11701}},
            [questKeys.finishedBy] = {{11701}},
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Mor'vek wants you to slay 5 Gorishi Wasps and 5 Gorishi Tunnelers."},
            [questKeys.objectives] = {{{6551},{6555}}},
            [questKeys.zoneOrSort] = zoneIDs.UN_GORO_CRATER,
            [questKeys.reputationReward] = {{factionIDs.RAVASAUR_TRAINERS, 50}},
            [questKeys.requiredMinRep] = {factionIDs.RAVASAUR_TRAINERS, 1500},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [94401] = { -- Stomping Giants
            [questKeys.name] = "Stomping Giants",
            [questKeys.startedBy] = {{11701}},
            [questKeys.finishedBy] = {{11701}},
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Mor'vek wants you to kill 8 Stegodons in Terror Run."},
            [questKeys.objectives] = {nil,nil,nil,nil,{{{6501,6502,6503,6504,261955},6501}}},
            [questKeys.zoneOrSort] = zoneIDs.UN_GORO_CRATER,
            [questKeys.reputationReward] = {{factionIDs.RAVASAUR_TRAINERS, 50}},
            [questKeys.requiredMinRep] = {factionIDs.RAVASAUR_TRAINERS, 9000},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [94411] = { -- Meddlesome Mages
            [questKeys.preQuestSingle] = {92595},
            [questKeys.objectives] = {{{257521}}},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [94413] = { -- A Magical Affront
            [questKeys.preQuestSingle] = {92596},
            [questKeys.objectives] = {{{257532}}},
        },
        [94414] = { -- The Anchors of Zephras
            [questKeys.objectives] = {{{257554,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [94427] = { -- A Lesson in Divinity
            [questKeys.nextQuestInChain] = 94434,
        },
        [94434] = { -- A Lesson in Divinity
            [questKeys.preQuestSingle] = {94427},
            [questKeys.nextQuestInChain] = 94435,
        },
        [94435] = { -- A Lesson in Divinity
            [questKeys.preQuestSingle] = {94434},
            [questKeys.nextQuestInChain] = 94436,
        },
        [94436] = { -- A Lesson in Divinity
            [questKeys.preQuestSingle] = {94435},
            [questKeys.nextQuestInChain] = 94438,
        },
        [94438] = { -- A Lesson in Divinity
            [questKeys.preQuestSingle] = {94436},
            [questKeys.requiredSourceItems] = {6866},
            [questKeys.nextQuestInChain] = 94440,
        },
        [94440] = { -- A Lesson in Divinity
            [questKeys.preQuestSingle] = {94438},
            [questKeys.objectivesText] = {"Retrieve the Scarlet Crusade Attack Plans from the Scarlet Crusaders at Venomweb Vale, and return to Deathguard Billmuth at Bandarion Keep."},
            [questKeys.nextQuestInChain] = 94441,
        },
        [94441] = { -- A Lesson in Divinity
            [questKeys.preQuestSingle] = {94440},
        },
        [94465] = { -- Call of Fire
            [questKeys.nextQuestInChain] = 94466,
        },
        [94466] = { -- Call of Fire
            [questKeys.preQuestSingle] = {94465},
            [questKeys.nextQuestInChain] = 94467,
        },
        [94467] = { -- Call of Fire
            [questKeys.preQuestSingle] = {94466},
            [questKeys.nextQuestInChain] = 94468,
        },
        [94468] = { -- Call of Fire
            [questKeys.preQuestSingle] = {94467},
        },
        [94472] = { -- Earth Sapta
            [questKeys.preQuestSingle] = {94373},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.availableUntilCompleted] = 94374,
        },
        [94473] = { -- Fire Sapta
            [questKeys.preQuestSingle] = {94466},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.availableUntilCompleted] = 94467,
        },
        [94479] = { -- One Person's Trash
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 96796,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [94480] = { -- A Gift From Our Enemies
            [questKeys.preQuestSingle] = {93787},
            [questKeys.nextQuestInChain] = 94481,
        },
        [94481] = { -- A Serving of Strength
            [questKeys.preQuestSingle] = {94480},
            [questKeys.objectives] = {{{256749,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [94483] = { -- Show Them How It's Done
            [questKeys.preQuestGroup] = {93786,93787},
        },
        [94484] = { -- Unnerving Silence
            [questKeys.exclusiveTo] = {94493},
        },
        [94485] = { -- Tears of the Lady
            [questKeys.preQuestSingle] = {94484,94493},
        },
        [94486] = { -- Feathers for Binding
            [questKeys.preQuestSingle] = {94484,94493},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [94487] = { -- Unwanted and Unworthy
            [questKeys.preQuestSingle] = {94484,94493},
        },
        [94488] = { -- The Ties That Bind
            [questKeys.preQuestGroup] = {94485,94486,94487},
        },
        [94489] = { -- The Wounds of Betrayal
            [questKeys.preQuestGroup] = {94485,94486,94487},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{258130,nil,Questie.ICON_TYPE_TALK}},nil,nil,nil,{{{258134,258137,258138,258275,258277,258288,258289},258134,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [94490] = { -- Ripped Missive
            [questKeys.preQuestGroup] = {94485,94486,94487},
            [questKeys.nextQuestInChain] = 94491,
        },
        [94491] = { -- The Fate of the Den
            [questKeys.preQuestSingle] = {94490},
        },
        [94493] = { -- A Sacrifice in Vain
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.exclusiveTo] = {94484},
        },
        [94494] = { -- Call of Water
            [questKeys.nextQuestInChain] = 94495,
        },
        [94495] = { -- Call of Water
            [questKeys.preQuestSingle] = {94494},
            [questKeys.nextQuestInChain] = 94497,
        },
        [94497] = { -- Call of Water
            [questKeys.preQuestSingle] = {94495},
            [questKeys.nextQuestInChain] = 94499,
        },
        [94499] = { -- Call of Water
            [questKeys.preQuestSingle] = {94497},
            [questKeys.nextQuestInChain] = 94500,
        },
        [94500] = { -- Call of Water
            [questKeys.preQuestSingle] = {94499},
            [questKeys.nextQuestInChain] = 94501,
        },
        [94501] = { -- Call of Water
            [questKeys.preQuestSingle] = {94500},
            [questKeys.nextQuestInChain] = 94502,
        },
        [94502] = { -- Call of Water
            [questKeys.preQuestSingle] = {94501},
            [questKeys.nextQuestInChain] = 94503,
        },
        [94503] = { -- Call of Water
            [questKeys.preQuestSingle] = {94502},
            [questKeys.nextQuestInChain] = 94505,
        },
        [94504] = { -- Barkskin Beginnings
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.BARKSKIN_BURROW,0}},
        },
        [94505] = { -- Call of Water
            [questKeys.preQuestSingle] = {94503},
        },
        [94532] = { -- Gnoll Infestation
            [questKeys.preQuestSingle] = {96109},
            [questKeys.exclusiveTo] = {94678},
        },
        [94533] = { -- Snargl's Snout
            [questKeys.preQuestSingle] = {96109},
            [questKeys.exclusiveTo] = {94679},
        },
        [94535] = { -- Bristle Hills Bandits
            [questKeys.preQuestSingle] = {96109},
        },
        [94556] = { -- Jom-jom's Escape
            [questKeys.triggerEnd] = {"Help Jom-Jom reach Bolder'ok", {[zoneIDs.RIVERGLADES] = {{64.57,14.84}}}},
        },
        [94568] = { -- The Cult's True Plans
            [questKeys.preQuestSingle] = {92644},
            [questKeys.nextQuestInChain] = 92640,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{252476,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [94613] = { -- My Kingdom for a Horse
            [questKeys.nextQuestInChain] = 94615,
        },
        [94615] = { -- Foal Play
            [questKeys.preQuestSingle] = {94613},
            [questKeys.nextQuestInChain] = 94617,
        },
        [94616] = { -- Water Sapta
            [questKeys.preQuestSingle] = {94501},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.availableUntilCompleted] = 94502,
        },
        [94617] = { -- Coyote Huntin'
            [questKeys.preQuestSingle] = {94615},
        },
        [94618] = { -- Wheeler's Fleeing Steeds
            [questKeys.preQuestSingle] = {94615},
            [questKeys.nextQuestInChain] = 94992,
        },
        [94638] = { -- Strength and Mercy
            [questKeys.requiredClasses] = classIDs.DRUID,
            [questKeys.preQuestSingle] = {94006},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94668] = { -- Bloodmaster's Ring
            [questKeys.preQuestGroup] = {95424,95425},
            [questKeys.nextQuestInChain] = 94669,
        },
        [94669] = { -- Pay to Play
            [questKeys.preQuestSingle] = {94668},
            [questKeys.nextQuestInChain] = 94670,
        },
        [94670] = { -- Bloodmaster's Ring
            [questKeys.preQuestSingle] = {94669},
            [questKeys.nextQuestInChain] = 94739,
            [questKeys.objectives] = {{{257056}}},
        },
        [94672] = { -- Encroaching Twilight
            [questKeys.preQuestSingle] = {94483},
        },
        [94678] = { -- Gnoll Infestation
            [questKeys.exclusiveTo] = {94532},
        },
        [94679] = { -- Snargl's Snout
            [questKeys.exclusiveTo] = {94533},
        },
        [94680] = { -- Twilight Missives
            [questKeys.preQuestSingle] = {94483},
        },
        [94727] = { -- Digging for Answers
            [questKeys.preQuestGroup] = {94672,94680},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{260931,nil,Questie.ICON_TYPE_TALK}}},
        },
        [94733] = { -- Our Ogre Friend
            [questKeys.preQuestSingle] = {94964},
            [questKeys.nextQuestInChain] = 94734,
        },
        [94734] = { -- A Boar's Delight
            [questKeys.preQuestSingle] = {94733},
            [questKeys.nextQuestInChain] = 94737,
        },
        [94737] = { -- A Treat for a Friend
            [questKeys.preQuestSingle] = {94734},
            [questKeys.nextQuestInChain] = 94965,
        },
        [94739] = { -- Bloodmaster's Ring
            [questKeys.preQuestSingle] = {94670},
            [questKeys.nextQuestInChain] = 94962,
            [questKeys.objectives] = {{{258491}}},
        },
        [94744] = { -- The Wayward Warrior
            [questKeys.preQuestSingle] = {95428},
        },
        [94745] = { -- Carving a Path
            [questKeys.preQuestSingle] = {94744},
        },
        [94748] = { -- Break Their Chains
            [questKeys.preQuestSingle] = {94744},
            [questKeys.requiredSourceItems] = {265821},
            [questKeys.objectives] = {{{257450,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_OBJECT,l10n("Open the cage"),0,{{"object",620625}}}},
        },
        [94768] = { -- Bring Me His Head
            [questKeys.preQuestGroup] = {94745,94748},
        },
        [94773] = { -- Divine Grace
            [questKeys.exclusiveTo] = {94774,94775,94776,94777,94778,94779},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94774] = { -- Divine Grace
            [questKeys.exclusiveTo] = {94773,94775,94776,94777,94778,94779},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94775] = { -- Divine Grace
            [questKeys.exclusiveTo] = {94773,94774,94776,94777,94778,94779},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94776] = { -- Divine Grace
            [questKeys.exclusiveTo] = {94773,94774,94775,94777,94778,94779},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94777] = { -- Divine Grace
            [questKeys.exclusiveTo] = {94773,94774,94775,94776,94778,94779},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94778] = { -- Divine Grace
            [questKeys.startedBy] = {{11406}},
            [questKeys.finishedBy] = {{376}},
            [questKeys.exclusiveTo] = {94773,94774,94775,94776,94777,94779},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94779] = { -- Divine Grace
            -- [questKeys.startedBy] = {{11406}}, -- TODO who the F starts this
            [questKeys.exclusiveTo] = {94773,94774,94775,94776,94777,94778},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
        },
        [94782] = { -- The Western Post
            [questKeys.preQuestSingle] = {95316},
            [questKeys.exclusiveTo] = {91881},
        },
        [94789] = { -- Call of Air
            [questKeys.nextQuestInChain] = 96264,
        },
        [94792] = { -- Taming the Beast
            [questKeys.objectives] = {{{524,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.nextQuestInChain] = 94863,
            [questKeys.availableUntilCompleted] = 94013,
        },
        [94793] = { -- Training the Beast
            [questKeys.preQuestSingle] = {94864},
        },
        [94817] = { -- Confounding Flash
            [questKeys.exclusiveTo] = {94821,94822,94823,94824,94825,94826},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94818] = { -- Contingency Plan
            [questKeys.exclusiveTo] = {94819,94820},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94819] = { -- Contingency Plan
            [questKeys.exclusiveTo] = {94818,94820},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94820] = { -- Contingency Plan
            [questKeys.exclusiveTo] = {94818,94819},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94821] = { -- Confounding Flash
            [questKeys.exclusiveTo] = {94817,94822,94823,94824,94825,94826},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94822] = { -- Confounding Flash
            [questKeys.exclusiveTo] = {94817,94821,94823,94824,94825,94826},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94823] = { -- Confounding Flash
            [questKeys.exclusiveTo] = {94817,94821,94822,94824,94825,94826},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94824] = { -- Confounding Flash
            [questKeys.exclusiveTo] = {94817,94821,94822,94823,94825,94826},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94825] = { -- Confounding Flash
            -- [questKeys.startedBy] = {{11406}}, -- TODO who the F starts this
            -- [questKeys.finishedBy] = {{11406}}, -- TODO who the F ends this
            [questKeys.exclusiveTo] = {94817,94821,94822,94823,94824,94826},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94826] = { -- Confounding Flash
            -- [questKeys.startedBy] = {{11406}}, -- TODO who the F starts this
            -- [questKeys.finishedBy] = {{11406}}, -- TODO who the F ends this
            [questKeys.exclusiveTo] = {94817,94821,94822,94823,94824,94825},
            [questKeys.requiredRaces] = raceIDs.GNOME,
        },
        [94829] = { -- What We Lost
            [questKeys.objectives] = {nil,{{621813}}},
            [questKeys.requiredSourceItems] = {266148},
            [questKeys.nextQuestInChain] = 94858,
        },
        [94832] = { -- Belle's Ring
            [questKeys.preQuestSingle] = {95218},
            [questKeys.nextQuestInChain] = 96077,
        },
        [94841] = { -- Lost Shipping Crate
            [questKeys.exclusiveTo] = {93443,94895,94930},
        },
        [94842] = { -- Unsavory Plant Food
            [questKeys.nextQuestInChain] = 94843,
        },
        [94843] = { -- From Seed to Sprout
            [questKeys.objectives] = {nil,{{621767}}},
            [questKeys.preQuestSingle] = {94842},
        },
        [94857] = { -- If a Tree Falls, and No One Hears...
            [questKeys.nextQuestInChain] = 94861,
        },
        [94858] = { -- All That's Left
            [questKeys.preQuestSingle] = {94829},
        },
        [94859] = { -- Saturated Power
            [questKeys.name] = "Saturated Power",
            [questKeys.requiredLevel] = 60,
        },
        [94861] = { -- Helping Hands
            [questKeys.objectives] = {{{258935,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.preQuestSingle] = {94857},
        },
        [94862] = { -- Whispers of Power
            [questKeys.name] = "Whispers of Power",
            [questKeys.requiredLevel] = 60,
        },
        [94863] = { -- Taming the Beast
            [questKeys.preQuestSingle] = {94792},
            [questKeys.objectives] = {{{1922,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.nextQuestInChain] = 94864,
        },
        [94864] = { -- Taming the Beast
            [questKeys.preQuestSingle] = {94863},
            [questKeys.objectives] = {{{822,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.nextQuestInChain] = 94793,
        },
        [94872] = { -- Buying Friendship: Magram
            [questKeys.requiredMinRep] = {factionIDs.MAGRAM_CLAN_CENTAUR, 0},
            [questKeys.preQuestSingle] = {93224,93225},
            [questKeys.exclusiveTo] = {93226,93227,94873},
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.MAGRAM_CLAN_CENTAUR,0}},
            [questKeys.nextQuestInChain] = 92811,
        },
        [94873] = { -- Buying Friendship: Gelkis
            [questKeys.requiredMinRep] = {factionIDs.GELKIS_CLAN_CENTAUR, 0},
            [questKeys.preQuestSingle] = {93224,93225},
            [questKeys.exclusiveTo] = {93226,93227,94872},
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.GELKIS_CLAN_CENTAUR,0}},
            [questKeys.nextQuestInChain] = 92812,
        },
        [94874] = { -- Communing with Dreamers
            [questKeys.name] = "Communing with Dreamers",
            [questKeys.requiredLevel] = 60,
        },
        [94877] = { -- Saving Sunnyglade
            [questKeys.nextQuestInChain] = 95329,
        },
        [94884] = { -- An Unsettling Discovery
            [questKeys.preQuestSingle] = {95562},
        },
        [94885] = { -- Field Marshal's Log
            [questKeys.nextQuestInChain] = 94887,
        },
        [94886] = { -- The Western Front
            [questKeys.preQuestSingle] = {94879},
        },
        [94887] = { -- Saving Marshal Ryan
            [questKeys.preQuestSingle] = {94885},
            [questKeys.nextQuestInChain] = 94892,
        },
        [94888] = { -- No Soldier Left Behind
            [questKeys.preQuestSingle] = {94886},
            [questKeys.requiredSourceItems] = {265821},
        },
        [94889] = { -- Carving a Path
            [questKeys.preQuestSingle] = {94886},
        },
        [94890] = { -- Bring Me His Head
            [questKeys.preQuestGroup] = {94888,94889},
            [questKeys.nextQuestInChain] = 94891,
        },
        [94891] = { -- News to Farholde
            [questKeys.preQuestSingle] = {94890},
        },
        [94892] = { -- Dying Wish
            [questKeys.preQuestSingle] = {94887},
            [questKeys.nextQuestInChain] = 94893,
        },
        [94893] = { -- Delivering Closure
            [questKeys.preQuestSingle] = {94892},
        },
        [94894] = { -- The Twilight Threat
            [questKeys.preQuestSingle] = {94891},
        },
        [94895] = { -- Lost Shipping Crate
            [questKeys.exclusiveTo] = {93443,94841,94930},
        },
        [94896] = { -- Aid For The Refugees
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [94897] = { -- The Fate of a Loved One
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [94907] = { -- A Small Favor
            [questKeys.preQuestSingle] = {94881},
            [questKeys.nextQuestInChain] = 94984,
        },
        [94915] = { -- Undying Leaves
            [questKeys.name] = "Undying Leaves",
            [questKeys.requiredLevel] = 60,
        },
        [94916] = { -- Sharing Knowledge
            [questKeys.name] = "Sharing Knowledge",
            [questKeys.requiredLevel] = 60,
        },
        [94922] = { -- The Bookworm
            [questKeys.name] = "The Bookworm",
            [questKeys.requiredLevel] = 60,
        },
        [94925] = { -- A Fur Trade
            [questKeys.nextQuestInChain] = 94928,
        },
        [94927] = { -- Dunston Checks Out
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.triggerEnd] = {"Pedestal examined",{[zoneIDs.RIVERGLADES]={{66.96,29.74}}}},
            [questKeys.preQuestSingle] = {96126},
        },
        [94928] = { -- A Few Furs for Friz
            [questKeys.preQuestSingle] = {94925},
            [questKeys.nextQuestInChain] = 95288,
        },
        [94929] = { -- Deliver the Second Shipment
            [questKeys.preQuestSingle] = {1398},
        },
        [94930] = { -- Lost Shipping Crate
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.exclusiveTo] = {93443,94841,94895},
        },
        [94946] = { -- The Magical City of Dalaran
            [questKeys.preQuestSingle] = {93089},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [94947] = { -- Welcome to Azeroth
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 93963,
            [questKeys.objectives] = {nil,{{631299}}},
        },
        [94961] = { -- Biting the Hand
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 94963,
        },
        [94962] = { -- Bloodmaster's Ring
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {94739},
            [questKeys.nextQuestInChain] = 94964,
            [questKeys.objectives] = {{{255892}}},
        },
        [94963] = { -- Biting the Hand
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {94961},
            [questKeys.triggerEnd] = {"Help Fuzzle escape Sunnyglade.", {[zoneIDs.RIVERGLADES] = {{41.62,47.73}}}},
        },
        [94964] = { -- Bloodmaster's Ring
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {94962},
            [questKeys.nextQuestInChain] = 94733,
            [questKeys.objectives] = {{{258626}}},
        },
        [94965] = { -- Bloodmaster's Ring
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {94737},
            [questKeys.nextQuestInChain] = 95063,
            [questKeys.objectives] = {{{258595}}},
        },
        [94968] = { -- Eye of Mugg
            [questKeys.preQuestSingle] = {95278},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94969] = { -- Krol'dok No More!
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94971] = { -- A Paladin's Steed
            [questKeys.requiredRaces] = raceIDs.UNDEAD,
        },
        [94972] = { -- Tome of Twilight
            [questKeys.preQuestSingle] = {95278},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94973] = { -- Krol'dok Moulding
            [questKeys.nextQuestInChain] = 94974,
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94974] = { -- Key Ingredients
            [questKeys.preQuestSingle] = {94973},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94975] = { -- A Token of Vengeance
            [questKeys.preQuestSingle] = {94768},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94978] = { -- Taming the Beast
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.nextQuestInChain] = 94979,
            [questKeys.objectives] = {{{254588,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94979] = { -- Taming the Beast
            [questKeys.requiredClasses] = classIDs.HUNTER,
            [questKeys.preQuestSingle] = {94978},
            [questKeys.nextQuestInChain] = 94013,
            [questKeys.objectives] = {{{251707,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
        },
        [94980] = { -- Krol'dok Moulding
            [questKeys.nextQuestInChain] = 94981,
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94981] = { -- Key Ingredients
            [questKeys.preQuestSingle] = {94980},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94982] = { -- Eye of Mugg
            [questKeys.preQuestSingle] = {94890},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94983] = { -- Twilight Mementos
            [questKeys.preQuestSingle] = {94890},
            [questKeys.nextQuestInChain] = 94997,
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94984] = { -- Tome of Twilight
            [questKeys.preQuestSingle] = {94907},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94992] = { -- Rescue Roundup
            [questKeys.triggerEnd] = {"Escort the lost horse to Wheeler's Grange", {[zoneIDs.RIVERGLADES] = {{55.08,72.95}}}},
            [questKeys.preQuestSingle] = {94618},
        },
        [94997] = { -- Lingering Essence
            [questKeys.preQuestSingle] = {94983},
            [questKeys.nextQuestInChain] = 94998,
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [94998] = { -- Curios of Curiosity
            [questKeys.preQuestSingle] = {94997},
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [95006] = { -- Stolen Power
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96209},
            [questKeys.nextQuestInChain] = 93773,
            [questKeys.zoneOrSort] = 2361, -- Nighthaven
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{216289,nil,Questie.ICON_TYPE_TALK}}},
        },
        [95013] = { -- The Book Thief
            [questKeys.name] = "The Book Thief",
            [questKeys.requiredLevel] = 60,
        },
        [95026] = { -- Blight No More
            [questKeys.exclusiveTo] = {92449},
        },
        [95027] = { -- Feathers in Flight
            [questKeys.exclusiveTo] = {92609},
        },
        [95034] = { -- The Debt
            [questKeys.preQuestSingle] = {96204},
            [questKeys.nextQuestInChain] = 95036,
            [questKeys.objectives] = {{{259620,nil,Questie.ICON_TYPE_TALK}}},
        },
        [95035] = { -- Where the Water Runs Green
            [questKeys.name] = "Where the Water Runs Green",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95036] = { -- A Moon-Kissed Blade
            [questKeys.requiredRaces] = raceIDs.UNDEAD,
            [questKeys.preQuestSingle] = {95034},
            [questKeys.nextQuestInChain] = 95111,
            [questKeys.objectives] = {nil,nil,{{267454,nil,Questie.ICON_TYPE_TALK},{6994},{267361},{272448}}},
            [questKeys.childQuests] = {95042},
        },
        [95042] = { -- Seeking the Kor Gem
            [questKeys.parentQuest] = 95036,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [95056] = { -- Krol'dok No More!
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [95063] = { -- Bloodmaster's Ring
            [questKeys.preQuestSingle] = {94965},
            [questKeys.objectives] = {{{257059}}},
        },
        [95064] = { -- Preventative Measures
            [questKeys.preQuestSingle] = {94924},
        },
        [95065] = { -- Fishin' Time
            [questKeys.objectives] = {nil,nil,{{6529},{6530}}},
        },
        [95066] = { -- The Rog'mar Situation
            [questKeys.preQuestGroup] = {95064,95426},
        },
        [95073] = { -- The Cloud of Darkness
            [questKeys.name] = "The Cloud of Darkness",
            [questKeys.requiredLevel] = 60,
        },
        [95087] = { -- A Fungus Among Them
            [questKeys.name] = "A Fungus Among Them",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95107] = { -- Deeproar Down
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,3000},
        },
        [95108] = { -- Mystic Mix
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,3000},
            [questKeys.objectives] = {{{259876}},{{630780},{630760}}},
        },
        [95111] = { -- An Underrated Talent
            [questKeys.preQuestSingle] = {95036},
            [questKeys.nextQuestInChain] = 95125,
        },
        [95122] = { -- Unchecked Expansion
            [questKeys.preQuestSingle] = {95119},
        },
        [95123] = { -- A Blast Ye Scurvy Dogs!
            [questKeys.preQuestSingle] = {95119},
        },
        [95124] = { -- Admiral Lamora
            [questKeys.preQuestSingle] = {95123},
            [questKeys.requiredSourceItems] = {268520},
        },
        [95125] = { -- Ott's Masterwork
            [questKeys.preQuestSingle] = {95111},
            [questKeys.nextQuestInChain] = 95126,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{3539,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [95126] = { -- The Moonsilver Blade
            [questKeys.preQuestSingle] = {95125},
            [questKeys.nextQuestInChain] = 95140,
        },
        [95140] = { -- Old Fire-Eye
            [questKeys.preQuestSingle] = {95126},
            [questKeys.objectives] = {{{259897}},nil,{{268484}}},
        },
        [95147] = { -- The Lost Scout
            [questKeys.nextQuestInChain] = 95148,
        },
        [95148] = { -- Southern Watch Gnoll Report
            [questKeys.preQuestSingle] = {95147},
        },
        [95156] = { -- Stuff 'Em and Stick 'Em
            [questKeys.nextQuestInChain] = 95184,
        },
        [95153] = { -- 
            [questKeys.requiredLevel] = 60,
        },
        [95157] = { -- 
            [questKeys.requiredLevel] = 60,
        },
        [95159] = { -- 
            [questKeys.requiredLevel] = 60,
        },
        [95160] = { -- A Ritual Candle
            [questKeys.name] = "A Ritual Candle",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95161] = { -- Remember That I Love You
            [questKeys.preQuestSingle] = {92415},
        },
        [95162] = { -- Paletusk Harvesting
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [95163] = { -- Drive Them Back
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectives] = {{{258331,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [95165] = { -- See Ya, Scallywags!
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95123},
            [questKeys.objectives] = {nil,{{629425},{629426},{629427}}},
        },
        [95183] = { -- Step One: Rock
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.nextQuestInChain] = 96026,
            [questKeys.preQuestGroup] = {95424,95425},
        },
        [95184] = { -- The Sharpest of Blades
            [questKeys.preQuestSingle] = {95156},
        },
        [95189] = { -- Crest of Lordaeron
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.exclusiveTo] = {95204},
        },
        [95194] = { -- Our Man in Theramore
            [questKeys.objectives] = {{{260146,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.nextQuestInChain] = 95196,
        },
        [95195] = { -- Bloodied Insignia
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
        },
        [95196] = { -- Watch Yer Back
            [questKeys.preQuestSingle] = {95194},
            [questKeys.nextQuestInChain] = 95198,
        },
        [95198] = { -- The Return of the King?
            [questKeys.preQuestSingle] = {95196},
            [questKeys.nextQuestInChain] = 95262,
        },
        [95204] = { -- Crest of Lordaeron
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.exclusiveTo] = {95189},
        },
        [95212] = { -- Never Saddle on Quality
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [95213] = { -- Stolen Blasting Powder
            [questKeys.nextQuestInChain] = 95214,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [95214] = { -- Stolen Blasting Powder
            [questKeys.preQuestSingle] = {95213},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [95216] = { -- The New Plague
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.preQuestSingle] = {451},
        },
        [95217] = { -- The Quarry's Smith
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [95218] = { -- More of the Same
            [questKeys.preQuestSingle] = {90750},
            [questKeys.nextQuestInChain] = 94832,
        },
        [95248] = { -- To the Summit of Eternity
            [questKeys.preQuestGroup] = {92592,94782,95026},
            [questKeys.exclusiveTo] = {91688},
        },
        [95249] = { -- Make a Deal
            [questKeys.name] = "Make a Deal",
            [questKeys.requiredLevel] = 60,
        },
        [95250] = { -- Abominable Creatures
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
        },
        [95260] = { -- Terrors From the Deep
            [questKeys.requiredLevel] = 38,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 95261,
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95261] = { -- It Takes Guts
            [questKeys.preQuestSingle] = {95260},
            [questKeys.nextQuestInChain] = 95267,
        },
        [95262] = { -- The Secret Prison
            [questKeys.finishedBy] = {nil,{630604}},
            [questKeys.preQuestSingle] = {95198},
            [questKeys.objectives] = {{{255702},{264770,nil,Questie.ICON_TYPE_TALK}}}, -- TODO it could also be 264845
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.nextQuestInChain] = 95263,
        },
        [95263] = { -- Somber News
            [questKeys.startedBy] = {nil,{630604}},
            [questKeys.preQuestSingle] = {95262},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
        },
        [95264] = { -- Shaw Needs To Know
            [questKeys.preQuestSingle] = {95263},
        },
        [95267] = { -- The Monster Surfaces
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95261},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_OBJECT,l10n("Use the Big Ball o' Bait"),0,{{"object",630533}}}},
        },
        [95273] = { -- Water of Hyjal
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,3000},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{265026}}},
        },
        [95278] = { -- It Is Time, Brother...
            [questKeys.preQuestSingle] = {94768},
            [questKeys.nextQuestInChain] = 94968,
        },
        [95283] = { -- The Missing Kor'kron
            [questKeys.availableUntilCompleted] = 95284,
        },
        [95284] = { -- The Elite of the Elite
            [questKeys.nextQuestInChain] = 95285,
        },
        [95285] = { -- Right Place, Wrong Time
            [questKeys.preQuestSingle] = {95284},
            [questKeys.nextQuestInChain] = 95309,
        },
        [95288] = { -- Smuggler's Paradise
            [questKeys.nextQuestInChain] = 95293,
            [questKeys.preQuestSingle] = {93976,94928},
        },
        [95293] = { -- Smuggler's Special
            [questKeys.preQuestSingle] = {95288},
            [questKeys.nextQuestInChain] = 95294,
        },
        [95294] = { -- Smuggler's Bargain
            [questKeys.preQuestSingle] = {95293},
            [questKeys.nextQuestInChain] = 95296,
        },
        [95295] = { -- I Know a Guy
            [questKeys.preQuestSingle] = {95294},
            [questKeys.nextQuestInChain] = 95322,
        },
        [95296] = { -- Shipping and Handling
            [questKeys.requiredLevel] = 36,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95294},
            [questKeys.nextQuestInChain] = 95383,
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95309] = { -- No Orc Left Behind
            [questKeys.preQuestSingle] = {95285},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.objectives] = {{{257016}}},
            [questKeys.finishedBy] = {{260386}},
            [questKeys.nextQuestInChain] = 95454,
        },
        [95312] = { -- Coming to Collect
            [questKeys.requiredLevel] = 36,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95383},
            [questKeys.nextQuestInChain] = 95321,
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95314] = { -- That Shadowvale Green Elixir
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [95316] = { -- The Experimental Method
            [questKeys.preQuestGroup] = {95380,96262},
            [questKeys.objectives] = {{{263806,nil,Questie.ICON_TYPE_EVENT},{263808,nil,Questie.ICON_TYPE_EVENT},{263807,nil,Questie.ICON_TYPE_EVENT},{264352,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [95318] = { -- Taste of Ash
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95320},
            [questKeys.nextQuestInChain] = 95319,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [95319] = { -- Crystalline Collection
            [questKeys.preQuestSingle] = {95318},
        },
        [95320] = { -- A Curious Question
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.nextQuestInChain] = 95318,
        },
        [95321] = { -- Tazzik's Dues
            [questKeys.preQuestSingle] = {95312},
            [questKeys.nextQuestInChain] = 95472,
        },
        [95322] = { -- Get the Goods
            [questKeys.preQuestSingle] = {95295},
            [questKeys.nextQuestInChain] = 95325,
            [questKeys.objectives] = {nil,{{639870}}},
        },
        [95325] = { -- We've Been Robbed!
            [questKeys.preQuestSingle] = {95322},
            [questKeys.nextQuestInChain] = 95326,
        },
        [95326] = { -- The Big Payback
            [questKeys.preQuestSingle] = {95325},
            [questKeys.nextQuestInChain] = 95327,
        },
        [95327] = { -- All's Well That Ends Well
            [questKeys.requiredLevel] = 36,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95326},
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95329] = { -- Out in the Field
            [questKeys.preQuestSingle] = {94877},
        },
        [95349] = { -- The Earthen Ring
            [questKeys.preQuestSingle] = {93090},
        },
        [95350] = { -- Welcome to Azeroth
            [questKeys.nextQuestInChain] = 93739,
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [95356] = { -- Letter of Recommendation: Alchemy
            [questKeys.name] = "Letter of Recommendation: Alchemy",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95357] = { -- Letter of Recommendation: Blacksmithing
            [questKeys.name] = "Letter of Recommendation: Blacksmithing",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [95358] = { -- Letter of Recommendation: Enchanting
            [questKeys.name] = "Letter of Recommendation: Enchanting",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95359] = { -- Letter of Recommendation: Engineering
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 300},
        },
        [95366] = { -- Prove Your Work: Alchemy
            [questKeys.name] = "Prove Your Work: Alchemy",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95367] = { -- Prove Your Work: Blacksmithing
            [questKeys.name] = "Prove Your Work: Blacksmithing",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95368] = { -- Prove Your Work: Enchanting
            [questKeys.name] = "Prove Your Work: Enchanting",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95369] = { -- Prove Your Work: Engineering
            [questKeys.name] = "Prove Your Work: Engineering",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95370] = { -- Prove Your Work: Leatherworking
            [questKeys.name] = "Prove Your Work: Leatherworking",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95371] = { -- Prove Your Work: Tailoring
            [questKeys.name] = "Prove Your Work: Tailoring",
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95374] = { -- Hexxed Cloth
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.LEGENDARY,
        },
        [95378] = { -- The Hydra's Head
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95319},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [95379] = { -- A Revenge So Sweet
            [questKeys.preQuestSingle] = {95319},
        },
        [95380] = { -- A Prolific Source
            [questKeys.preQuestSingle] = {95317},
        },
        [95383] = { -- Shipping and Handling
            [questKeys.requiredLevel] = 36,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95296},
            [questKeys.nextQuestInChain] = 95312,
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95384] = { -- Partial Mystical Notes
            [questKeys.startedBy] = {nil,nil,{213127}},
        },
        [95385] = { -- Torn Mystical Scroll
            [questKeys.startedBy] = {nil,nil,{217161}},
            [questKeys.requiredLevel] = 35,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.STRANGLETHORN_VALE,
        },
        [95417] = { -- The Purple Ones
            [questKeys.preQuestSingle] = {94727},
            [questKeys.nextQuestInChain] = 95601,
        },
        [95418] = { -- Spread the Word
            [questKeys.preQuestSingle] = {95427},
            [questKeys.nextQuestInChain] = 95420,
        },
        [95420] = { -- Land of Giants
            [questKeys.preQuestSingle] = {95418},
        },
        [95424] = { -- Might Makes Right
            [questKeys.preQuestSingle] = {95420},
        },
        [95425] = { -- Unworthy Champion
            [questKeys.preQuestSingle] = {95420},
        },
        [95426] = { -- Rog'mar Supplies
            [questKeys.preQuestSingle] = {94924},
        },
        [95427] = { -- Twilight No More!
            [questKeys.preQuestGroup] = {95601,95602},
            [questKeys.nextQuestInChain] = 95418,
        },
        [95428] = { -- Clugfist's Decree
            [questKeys.preQuestGroup] = {95424,95425},
            [questKeys.nextQuestInChain] = 94744,
        },
        [95431] = { -- Rumblings of Discontent
            [questKeys.preQuestSingle] = {94744},
            [questKeys.nextQuestInChain] = 95432,
        },
        [95432] = { -- Rise Up!
            [questKeys.preQuestSingle] = {95431},
            [questKeys.nextQuestInChain] = 95433,
            [questKeys.objectives] = {{{260995,nil,Questie.ICON_TYPE_TALK}}},
        },
        [95433] = { -- Death to the Executioner
            [questKeys.preQuestSingle] = {95432},
        },
        [95454] = { -- The Honor of the Kor'kron
            [questKeys.startedBy] = {{260386}},
            [questKeys.finishedBy] = {nil,{630604}},
            [questKeys.preQuestSingle] = {95309},
            [questKeys.objectives] = {{{255702}},{{630604}}},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.nextQuestInChain] = 96369,
        },
        [95472] = { -- Consolation Prize
            [questKeys.requiredLevel] = 36,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {95321},
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95483] = { -- Thrall Needs to Know
            [questKeys.startedBy] = {{260386,264663}},
            [questKeys.preQuestSingle] = {96369},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
        },
        [95494] = { -- Bruised Pride and Lion Hides
            [questKeys.nextQuestInChain] = 0,
        },
        [95495] = { -- The Hermit Tanner
            [questKeys.preQuestGroup] = {95494,95507},
            [questKeys.nextQuestInChain] = 95621,
        },
        [95507] = { -- Vrang's Game
            [questKeys.nextQuestInChain] = 0,
        },
        [95508] = { -- Unwelcome Guests
            [questKeys.preQuestSingle] = {95621},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{261367}}},
        },
        [95511] = { -- Your First Feline Friend
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {97074},
            [questKeys.exclusiveTo] = {96982,96989,96994,96996,96997,97017,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{261529,nil,Questie.ICON_TYPE_INTERACT},{261578,nil,Questie.ICON_TYPE_INTERACT},{261579,nil,Questie.ICON_TYPE_INTERACT},{265472,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [95534] = { -- Strahnbrad Mystery
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{217305}}},
            [questKeys.extraObjectives] = {{{[zoneIDs.ALTERAC_MOUNTAINS] = {{60.1,45.58}}}, Questie.ICON_TYPE_EVENT, l10n("Ignite the bellows using fire abilities")}},
        },
        [95561] = { -- Apple of My Eye
            [questKeys.preQuestSingle] = {94877},
            [questKeys.nextQuestInChain] = 95913,
        },
        [95562] = { -- Cut Off the Heads
            [questKeys.preQuestGroup] = {95642,95643},
            [questKeys.nextQuestInChain] = 94884,
        },
        [95568] = { -- Seeds for a New Season
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [95569] = { -- Hope for Hatchlings
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [95599] = { -- The Old Key
            [questKeys.startedBy] = {nil,nil,{221497}},
        },
        [95601] = { -- The Purple Ones
            [questKeys.preQuestSingle] = {95417},
        },
        [95602] = { -- Sickening Lights
            [questKeys.preQuestSingle] = {94727},
            [questKeys.objectives] = {{{262006,nil,Questie.ICON_TYPE_OBJECT}}},
        },
        [95603] = { -- Bats in the Belfry
            [questKeys.nextQuestInChain] = 95613,
        },
        [95611] = { -- Rites of Respect
            [questKeys.preQuestSingle] = {93759},
            [questKeys.objectives] = {nil,{{642518}}},
        },
        [95613] = { -- Keeping the Light On
            [questKeys.preQuestSingle] = {95603},
            [questKeys.nextQuestInChain] = 95615,
        },
        [95615] = { -- In Memoriam
            [questKeys.objectives] = {nil,{{642517}}},
            [questKeys.preQuestSingle] = {95613},
        },
        [95621] = { -- Trouble in the Valley
            [questKeys.preQuestSingle] = {95495},
            [questKeys.nextQuestInChain] = 95508,
        },
        [95642] = { -- Abominable Magics
            [questKeys.objectives] = {nil,nil,nil,nil,{{{261711,262006,262169},261711,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_SLAY,l10n("Kill Twilight's Hammer cultists"),0,{{"monster",261711},{"monster",262169}}}},
        },
        [95646] = { -- Horrors in the Highland
            [questKeys.preQuestSingle] = {275},
        },
        [95647] = { -- Lost in the Thicket Things
            [questKeys.finishedBy] = {{262681}},
            [questKeys.objectives] = {{{262681,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.nextQuestInChain] = 95809,
            [questKeys.breadcrumbs] = {95737},
        },
        [95663] = { -- Dragonmaw Rumors
            [questKeys.nextQuestInChain] = 95682,
        },
        [95664] = { -- Elder Knowledge
            [questKeys.nextQuestInChain] = 98823,
        },
        [95682] = { -- Open the Maw
            [questKeys.objectives] = {{{275045},{275044}},nil,{{284844}}},
            [questKeys.preQuestSingle] = {95663},
        },
        [95737] = { -- Seeking Caitlin
            [questKeys.breadcrumbForQuestId] = 95647,
            [questKeys.nextQuestInChain] = 95647,
        },
        [95748] = { -- The Gurubashi Legends of Old
            [questKeys.preQuestSingle] = {629},
        },
        [95766] = { -- Fine Feathered Friend
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {91770},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [95769] = { -- Threading a Solution
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.TAILORING, 225},
        },
        [95770] = { -- Locating the Lost City
            [questKeys.preQuestSingle] = {95748},
        },
        [95771] = { -- A Taste of Darkness
            [questKeys.startedBy_add] = {{205153}},
            [questKeys.finishedBy_add] = {{205153}},
            [questKeys.requiredLevel] = 6,
            [questKeys.questLevel] = 10,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.zoneOrSort] = zoneIDs.ELWYNN_FOREST,
        },
        [95772] = { -- Songblade Search
            [questKeys.finishedBy] = {{262465}},
            [questKeys.nextQuestInChain] = 95795,
        },
        [95773] = { -- Enemies in the Water
            [questKeys.preQuestSingle] = {95748},
        },
        [95774] = { -- Her Name Is Olgra
            [questKeys.preQuestSingle] = {4921},
        },
        [95775] = { -- The Drowned City
            [questKeys.preQuestSingle] = {95770},
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [95776] = { -- The Only Good Brinescale...
            [questKeys.preQuestGroup] = {95770,95773},
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [95786] = { -- An Acquaintance in Southshore
            [questKeys.preQuestSingle] = {205},
        },
        [95787] = { -- Take Two With Water
            [questKeys.preQuestSingle] = {95786},
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [95788] = { -- Magics of the Drowned City
            [questKeys.preQuestSingle] = {95786},
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [95789] = { -- Shady Saltseers
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [95790] = { -- Digestible Research
            [questKeys.zoneOrSort] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [95791] = { -- The Saltseer Captain
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [95792] = { -- Clear 'em Out
            [questKeys.requiredLevel] = 36,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.RIVERGLADES,
        },
        [95793] = { -- Stemming the Demon Tide
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [95795] = { -- Fallen in the Fen
            [questKeys.startedBy] = {{262465}},
            [questKeys.preQuestSingle] = {95772},
        },
        [95798] = { -- The Web of Magic
            [questKeys.preQuestSingle] = {95788},
        },
        [95799] = { -- Findings for the Explorer's League
            [questKeys.preQuestSingle] = {95787},
        },
        [95803] = { -- A Token of Good Faith
            [questKeys.preQuestSingle] = {91317}, -- 91316 is not needed
        },
        [95805] = { -- Grace of An'she and Mu'sha
            [questKeys.preQuestSingle] = {755},
        },
        [95809] = { -- Heartwoven
            [questKeys.startedBy] = {{262681}},
            [questKeys.preQuestSingle] = {95647},
        },
        [95810] = { -- Lost Relic Carry
            [questKeys.nextQuestInChain] = 98824,
        },
        [95816] = { -- Sign Me Up!
            [questKeys.name] = "Sign Me Up!",
            [questKeys.startedBy] = {nil,nil,{270888}},
            [questKeys.finishedBy] = {{256391}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Bring the completed form to Elaine Compton in Redridge Mountains."},
            [questKeys.objectives] = {nil,nil,{{270897}}},
            [questKeys.sourceItemId] = 270896,
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
            [questKeys.requiredMinRep] = {factionIDs.AZEROTH_COMMERCE_AUTHORITY, 9000},
            [questKeys.nextQuestInChain] = 95817,
        },
        [95817] = { -- Rotgath Stonebeard
            [questKeys.startedBy] = {{256391}},
            [questKeys.finishedBy] = {{10276}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Meet Rotgath Stonebeard near the Great Forge in Ironforge."},
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.preQuestSingle] = {95816},
            [questKeys.nextQuestInChain] = 95818,
        },
        [95818] = { -- A Quick Craft
            [questKeys.name] = "A Quick Craft",
            [questKeys.startedBy] = {{10276}},
            [questKeys.finishedBy] = {{10276}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Bring the requested materials to Rotgath Stonebeard near the Great Forge in Ironforge."}, -- TODO check if turn in only
            [questKeys.objectives] = {nil,nil,{{3860},{4234},{3821}}},
            [questKeys.preQuestSingle] = {95817},
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [95819] = { -- Sign Me Up!
            [questKeys.name] = "Sign Me Up!",
            [questKeys.startedBy] = {nil,nil,{270887}},
            [questKeys.finishedBy] = {{256388}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Bring the completed form to Jornah in The Barrens."},
            [questKeys.objectives] = {nil,nil,{{270897}}},
            [questKeys.sourceItemId] = 270896,
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
            [questKeys.requiredMinRep] = {factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS, 9000},
            [questKeys.nextQuestInChain] = 95820,
        },
        [95820] = { -- Karolek
            [questKeys.name] = "Karolek",
            [questKeys.startedBy] = {{256388}},
            [questKeys.finishedBy] = {{3365}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Meet Karolek at the Kodohide Leatherworkers shop in Orgrimmar."},
            [questKeys.preQuestSingle] = {95819},
            [questKeys.nextQuestInChain] = 95821,
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [95821] = { -- A Quick Craft
            [questKeys.name] = "A Quick Craft",
            [questKeys.startedBy] = {{3365}},
            [questKeys.finishedBy] = {{3365}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Bring the requested materials to Karolek in the Kodohide Leatherworkers shop in Orgrimmar."}, -- TODO check if turn in only
            [questKeys.objectives] = {nil,nil,{{4234},{3860},{3821}}},
            [questKeys.preQuestSingle] = {95820},
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [95883] = { -- The Tortured Soul
            [questKeys.preQuestSingle] = {95884},
            [questKeys.nextQuestInChain] = 95885,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [95884] = { -- The Offering Stone
            [questKeys.nextQuestInChain] = 95883,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [95885] = { -- The Offering of Blood
            [questKeys.preQuestSingle] = {95883},
            [questKeys.objectives] = {{{212753}},{{645153}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [95913] = { -- Fit for a Princess
            [questKeys.preQuestSingle] = {95561},
            [questKeys.nextQuestInChain] = 95961,
        },
        [95924] = { -- Panic at the Digsite
            [questKeys.zoneOrSort] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [95925] = { -- Mapping the Way Forward
            [questKeys.zoneOrSort] = zoneIDs.THE_SHAPERS_TERRACE,
            [questKeys.objectives] = {{{263458,nil,Questie.ICON_TYPE_EVENT},{263277,nil,Questie.ICON_TYPE_EVENT},{263461,nil,Questie.ICON_TYPE_EVENT},{263460,nil,Questie.ICON_TYPE_EVENT},{263462,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [95926] = { -- The Dark Crystal
            [questKeys.zoneOrSort] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [95928] = { -- Crystalline Elements
            [questKeys.zoneOrSort] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [95935] = { -- Hail the Dragonslayer
            [questKeys.startedBy] = {nil,nil,{271612}},
        },
        [95936] = { -- Hail the Dragonslayer
            [questKeys.startedBy] = {nil,nil,{271613}},
        },
        [95943] = { -- Foreman's Plight
            [questKeys.nextQuestInChain] = 96009,
        },
        [95951] = { -- Fetch 'n' Fletch
            [questKeys.nextQuestInChain] = 95955,
            [questKeys.requiredSourceItems] = {271629},
        },
        [95955] = { -- Stick 'Em
            [questKeys.preQuestSingle] = {95951},
            [questKeys.objectives] = {{{259046,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [95957] = { -- Drink Up!
            [questKeys.preQuestSingle] = {95988},
            [questKeys.nextQuestInChain] = 95975,
        },
        [95961] = { -- Stepped Out
            [questKeys.preQuestSingle] = {95913},
        },
        [95975] = { -- Her World
            [questKeys.preQuestSingle] = {95957},
        },
        [95981] = { -- Watching the Roads
            [questKeys.preQuestSingle] = {482},
        },
        [95983] = { -- A Feast for Buzzards
            [questKeys.nextQuestInChain] = 95984,
        },
        [95984] = { -- Song of the Strider
            [questKeys.preQuestSingle] = {95983},
            [questKeys.nextQuestInChain] = 95986,
        },
        [95986] = { -- King of the Wild Plains
            [questKeys.preQuestSingle] = {95984},
        },
        [95988] = { -- Goes Down Smooth
            [questKeys.preQuestSingle] = {95961},
            [questKeys.nextQuestInChain] = 95957,
        },
        [95998] = { -- The Great Outdoors
            [questKeys.breadcrumbs] = {96627},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {96101,96604,96605,96606,96607,96608},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [95999] = { -- WANTED: Incinerator Gar'im
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96003] = { -- Drawing Down the Malevolent
            [questKeys.preQuestSingle] = {92960},
            [questKeys.nextQuestInChain] = 96025,
        },
        [96009] = { -- High Stakes
            [questKeys.preQuestSingle] = {95943},
        },
        [96010] = { -- Fragments of the Pylons
            [questKeys.preQuestSingle] = {92914},
            [questKeys.nextQuestInChain] = 96018,
        },
        [96015] = { -- A Miner Problem
            [questKeys.preQuestSingle] = {94886},
        },
        [96016] = { -- The Tempest's Weapons
            [questKeys.preQuestSingle] = {79366,96135},
            [questKeys.exclusiveTo] = {79442},
        },
        [96018] = { -- Powering the Pylons
            [questKeys.preQuestSingle] = {96010},
            [questKeys.nextQuestInChain] = 93016,
            [questKeys.objectives] = {nil,{{577959},{577960}},{{255662}}},
            [questKeys.requiredSourceItems] = {255667},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_EVENT, l10n("Gather Coalesced Mana Crystals by standing near it"), 0, {{"monster", 264149}}}},
        },
        [96025] = { -- As the Crow Flies
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96003},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96026] = { -- Step Two: More Rock
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {95183},
        },
        [96031] = { -- Camping 101: Leatherworking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{1466,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97906,97922,97934,97946,97958,97969},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96044] = { -- Camping 101: Blacksmithing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{1241,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97900,97916,97928,97939,97952,97964},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96045] = { -- Camping 101: Alchemy
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{1246,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97899,97915,97927,97938,97951,97963},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96046] = { -- Camping 101: Mining
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{5392,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97907,97923,97935,97948,97959,97970},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96047] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{2326,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97903,97919,97931,97942,97955,97965},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96050] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{1700,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97904,97920,97932,97943,97956,97967},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96055] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{5137,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97905,97921,97933,97944,97957,97968},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96056] = { -- Camping 101: Skinning
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{6291,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97908,97924,97936,97949,97960,97971},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96057] = { -- Camping 101: Tailoring
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1263425, -- Faction Banner
            [questKeys.objectives] = {{{1703,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96102,97925,97937,97950,97961,97972,97973},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96058] = { -- Camping 101: Engineering
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{1702,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97902,97918,97930,97941,97954,98285,98287},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96059] = { -- Camping 101: Enchanting
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{11065,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {97901,97917,97929,97940,97953,98284,98286},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96060] = { -- Tempered Expectations
            [questKeys.preQuestSingle] = {93546},
            [questKeys.objectives] = {nil,nil,nil,nil,{{{255174,255207,263681},255174}}},
        },
        [96063] = { -- Gaseous Gold
            [questKeys.nextQuestInChain] = 96067,
        },
        [96067] = { -- Rock 'em and Sock 'em
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96063},
            [questKeys.objectives] = {{{263369}}},
        },
        [96075] = { -- In Demand - Blackrock Legal Records
            [questKeys.exclusiveTo] = {96076,96087,96088},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.questFlags] = questFlags.WEEKLY,
            [questKeys.zoneOrSort] = zoneIDs.BOOTY_BAY,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [96076] = { -- In Demand - Ancient Elven Curiosities
            [questKeys.exclusiveTo] = {96075,96087,96088},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.questFlags] = questFlags.WEEKLY,
            [questKeys.zoneOrSort] = zoneIDs.BOOTY_BAY,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [96077] = { -- Belle's Ring
            [questKeys.preQuestSingle] = {94832},
        },
        [96078] = { -- A Tale Spun Around the Fire
            [questKeys.preQuestSingle] = {95775},
        },
        [96081] = { -- Wound Dressings
            [questKeys.preQuestSingle] = {94877},
            [questKeys.nextQuestInChain] = 96082,
        },
        [96082] = { -- Doctor's Orderly
            [questKeys.preQuestSingle] = {96081},
            [questKeys.nextQuestInChain] = 96083,
        },
        [96083] = { -- Clerical Quarantine
            [questKeys.preQuestSingle] = {96082},
            [questKeys.nextQuestInChain] = 96084,
        },
        [96084] = { -- Something's in the Water
            [questKeys.preQuestSingle] = {96083},
            [questKeys.nextQuestInChain] = 96085,
        },
        [96085] = { -- Upstream Contamination
            [questKeys.objectives] = {{{263615}}},
            [questKeys.preQuestSingle] = {96084},
        },
        [96087] = { -- In Demand - Plague Records
            [questKeys.name] = "In Demand - Plague Records",
            [questKeys.startedBy] = {{227853}},
            [questKeys.finishedBy] = {{227853}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.objectivesText] = {"Acquire Headmaster's Records from Darkmaster Gandling, Grain Shipment Orders from Baron Rivendare, and Dathrohan's Correspondence from Grand Crusader Saidan Dathrohan, and bring them to Pix Xizzix in Booty Bay."},
            [questKeys.objectives] = {nil, nil, {{272023}, {272024}, {272025}}},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.BOOTY_BAY,
            [questKeys.exclusiveTo] = {96075,96076,96088},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.questFlags] = questFlags.WEEKLY,
        },
        [96088] = { -- In Demand - Titan Relics
            [questKeys.name] = "In Demand - Titan Relics",
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.BOOTY_BAY,
            [questKeys.exclusiveTo] = {96075,96076,96087},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.questFlags] = questFlags.WEEKLY,
        },
        [96101] = { -- The Great Outdoors
            [questKeys.breadcrumbs] = {96638},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {95998,96604,96605,96606,96607,96608},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96102] = { -- Camping 101: Tailoring
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1229504, -- Faction Banner
            [questKeys.objectives] = {{{2855,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,97925,97937,97950,97961,97972,97973},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96103] = { -- A Feast for Buzzards
            [questKeys.nextQuestInChain] = 96104,
        },
        [96104] = { -- Song of the Strider
            [questKeys.preQuestSingle] = {96103},
            [questKeys.nextQuestInChain] = 96105,
        },
        [96105] = { -- King of the Wild Plains
            [questKeys.preQuestSingle] = {96104},
        },
        [96107] = { -- Feathers for Fletching
            [questKeys.nextQuestInChain] = 96108,
        },
        [96108] = { -- Poison Tips
            [questKeys.preQuestSingle] = {96107},
            [questKeys.nextQuestInChain] = 96109,
        },
        [96109] = { -- A Hunter's Quiver
            [questKeys.preQuestSingle] = {96108},
        },
        [96125] = { -- In Need of Relief
            [questKeys.preQuestGroup] = {94924,94925},
            [questKeys.nextQuestInChain] = 96126,
        },
        [96126] = { -- An Ogre's Captive
            [questKeys.preQuestSingle] = {96125},
            [questKeys.nextQuestInChain] = 94927,
        },
        [96130] = { -- Chakuyak
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {757},
        },
        [96131] = { -- An Oldstone But An Old Friend
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96321},
            [questKeys.nextQuestInChain] = 92612,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96135] = { -- Heed My Call
            [questKeys.preQuestSingle] = {79358},
            [questKeys.exclusiveTo] = {79366},
            [questKeys.nextQuestInChain] = 96016,
        },
        [96136] = { -- Call of Air
            [questKeys.exclusiveTo] = {1531,1532},
            [questKeys.nextQuestInChain] = 79360,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
        },
        [96137] = { -- Ira's Dagger 
            [questKeys.startedBy] = {nil,nil,{281143}},
        },
        [96139] = { -- The Valor Family
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96145] = { -- Past Wing and Claw
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96204] = { -- The Windshaper's Wrath
            [questKeys.preQuestSingle] = {91862},
            [questKeys.nextQuestInChain] = 95034,
            [questKeys.objectives] = {{{248755,nil,Questie.ICON_TYPE_EVENT}}}, -- Escort Lumina out of Fenris Keep
            [questKeys.triggerEnd] = {"Escort Lumina Windsinger to safety", {[zoneIDs.SILVERPINE_FOREST] = {{65.7,29.7}}}},
        },
        [96209] = { -- The Ancient, Orokai
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {92612},
            [questKeys.nextQuestInChain] = 95006,
            [questKeys.zoneOrSort] = 2361, -- Nighthaven
        },
        [96222] = { -- Khan Hratha
            [questKeys.objectives] = {nil, nil, {{6077}}},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Use the War Horn Mouthpiece to summon Khan Hratha"), 0, {{"object", 138497}}}},
            [questKeys.requiredSourceItems] = {6074},
        },
        [96243] = { -- Call of Earth
            [questKeys.requiredLevel] = 4,
            [questKeys.questLevel] = 4,
            [questKeys.availableUntilCompleted] = 94373,
            [questKeys.requiredRaces] = raceIDs.DWARF,
        },
        [96246] = { -- Blackmaw Pouches
            [questKeys.preQuestSingle] = {97327},
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [96255] = { -- Amalgamated Marrow
            [questKeys.preQuestSingle] = {96435},
            [questKeys.nextQuestInChain] = 96322,
        },
        [96259] = { -- Defending the Dead
            [questKeys.nextQuestInChain] = 96261,
        },
        [96261] = { -- The Broodmother
            [questKeys.preQuestSingle] = {96259},
        },
        [96262] = { -- Prickly Pinecones
            [questKeys.preQuestSingle] = {95317},
        },
        [96264] = { -- Elemental Aid
            [questKeys.preQuestSingle] = {94789},
            [questKeys.nextQuestInChain] = 79358,
        },
        [96265] = { -- Secret of the Barrow Deeps
            [questKeys.requiredLevel] = 60,
            [questKeys.nextQuestInChain] = 96266,
        },
        [96266] = { -- Secret of the Barrow Deeps
            [questKeys.requiredLevel] = 60,
            [questKeys.preQuestSingle] = {96265},
            [questKeys.nextQuestInChain] = 97252,
        },
        [96296] = { -- Fetid Corruption
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96301] = { -- Power Wash
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.preQuestSingle] = {93444},
            [questKeys.triggerEnd] = {"Well of Eternity entered with the chimaera heart",{[zoneIDs.MOUNT_HYJAL] = {{74.03,36.51}}}},
        },
        [96302] = { -- Arch Absolution
            [questKeys.requiredLevel] = 56,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {92017},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96303] = { -- Memory Mist
            [questKeys.preQuestSingle] = {93584},
            [questKeys.objectives] = {{{264715,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [96321] = { -- The Dying God
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 96131,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.sourceItemId] = 273845,
        },
        [96322] = { -- A Revenge Now Bitter
            [questKeys.objectives] = {{{263757,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.preQuestGroup] = {96255,95379},
        },
        [96332] = { -- A Little Payback
            [questKeys.preQuestSingle] = {95285},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.objectives] = {{{255995},{255373}},nil,{{273883}}},
        },
        [96334] = { -- Blood Red Bandanas
            [questKeys.preQuestSingle] = {95285},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
        },
        [96335] = { -- The Man in the Iron Chains
            [questKeys.startedBy] = {{264770}},
            [questKeys.finishedBy] = {{264770}}, -- TODO it could also be 264845
            [questKeys.requiredLevel] = 48,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.objectives] = {nil,nil,{{274029}}},
            [questKeys.nextQuestInChain] = 96337,
        },
        [96337] = { -- More Valuable Than Gold
            [questKeys.startedBy] = {{264770,264845}},
            [questKeys.preQuestSingle] = {96335},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.objectives] = {nil,{{653847}}},
        },
        [96339] = { -- Legacy Reward: Replica Ironforge Air Rifle
            [questKeys.requiredLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96344] = { -- Friendly Advice
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.preQuestSingle] = {96351},
            [questKeys.nextQuestInChain] = 96366,
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,3000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96351] = { -- Skill Issue
            [questKeys.requiredLevel] = 60,
            [questKeys.nextQuestInChain] = 96344,
            [questKeys.triggerEnd] = {"0/1 Armorcrafting Skill to 300", {[zoneIDs.MOUNT_HYJAL] = {{71.07,51.16}}}},
        },
        [96366] = { -- Honorable Mentions
            [questKeys.name] = "Honorable Mentions",
            [questKeys.startedBy] = {{264797}},
            [questKeys.finishedBy] = {{264797}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.preQuestSingle] = {96344},
            [questKeys.objectivesText] = {"Speak with Aisarra Nightmeadow to choose which slot of armor you wish to focus your crafting efforts toward."},
            [questKeys.objectives] = {{{264797,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,9000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96369] = { -- Bad News for Folkar
            [questKeys.startedBy] = {nil,{630604}},
            [questKeys.finishedBy] = {{260386}},
            [questKeys.preQuestSingle] = {95454},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.nextQuestInChain] = 95483,
        },
        [96376] = { -- State Secrets
            [questKeys.exclusiveTo] = {96377,96379},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.preQuestSingle] = {96337},
        },
        [96377] = { -- State Secrets
            [questKeys.exclusiveTo] = {96376,96379},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.preQuestSingle] = {96337},
        },
        [96379] = { -- State Secrets
            [questKeys.requiredLevel] = 48,
            [questKeys.questLevel] = 53,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.exclusiveTo] = {96376,96377},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
            [questKeys.preQuestSingle] = {96337},
        },
        [96381] = { -- A Bit of Wet Work
            [questKeys.preQuestSingle] = {95198},
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
        },
        [96383] = { -- Legacy Reward: Spectral Bear Cub
            [questKeys.requiredLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96390] = { -- Nip 'Em in the Bud
            [questKeys.preQuestSingle] = {96392},
        },
        [96391] = { -- Underground Map
            [questKeys.nextQuestInChain] = 96393,
        },
        [96392] = { -- Farsen's Watch
            [questKeys.breadcrumbs] = {96408},
            [questKeys.objectives] = {{{264936,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.nextQuestInChain] = 96390,
        },
        [96393] = { -- Old Ironforge Incursion
            [questKeys.preQuestSingle] = {96391}, -- check if it also needs 96390. check if 96391 drops without preq
        },
        [96395] = { -- An Ancient Grudge
            [questKeys.startedBy] = {{265002}},
            [questKeys.finishedBy] = {{265002}},
            [questKeys.requiredLevel] = 10,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.objectives] = {{{261306}}},
            [questKeys.zoneOrSort] = zoneIDs.THE_HALL_OF_THANES,
        },
        [96404] = { -- A Useful Concoction
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 300},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,3000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.nextQuestInChain] = 96405,
        },
        [96405] = { -- Another Useful Concoction
            [questKeys.startedBy_add] = {{264797}},
            [questKeys.finishedBy_add] = {{264797}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 300},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,9000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.preQuestSingle] = {96404},
        },
        [96408] = { -- A Visitor to Dun Morogh
            [questKeys.breadcrumbForQuestId] = 96392,
            [questKeys.nextQuestInChain] = 96392,
        },
        [96414] = { -- Choice Ammunition
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 300},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,3000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.nextQuestInChain] = 96415,
        },
        [96415] = { -- Your Aim is Always True
            [questKeys.name] = "Your Aim is Always True",
            [questKeys.startedBy_add] = {{264797}},
            [questKeys.finishedBy_add] = {{264797}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 300},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,9000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.preQuestSingle] = {96414},
        },
        [96422] = { -- Dust to Dust
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 300},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,3000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.nextQuestInChain] = 96423,
        },
        [96423] = { -- Essence to Essence
            [questKeys.startedBy_add] = {{264797}},
            [questKeys.finishedBy_add] = {{264797}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 300},
            [questKeys.requiredMinRep] = {factionIDs.GUARDIANS_OF_HYJAL_FOREVER,9000},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.preQuestSingle] = {96422},
        },
        [96435] = { -- A Fitting End
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{652449}}},
            [questKeys.preQuestSingle] = {95378},
            [questKeys.nextQuestInChain] = 96255,
        },
        [96494] = { -- Gathering Storm
            [questKeys.preQuestSingle] = {92593},
        },
        [96529] = { -- A Shaw Deal
            [questKeys.preQuestSingle] = {96494},
        },
        [96550] = { -- Battle Recall
            [questKeys.preQuestSingle] = {92100},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{255038,nil,Questie.ICON_TYPE_TALK}}},
        },
        [96558] = { -- Soldier's Solace
            [questKeys.requiredLevel] = 56,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {93567},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {{{255691}}},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_OBJECT,l10n("Open the Battle Cache"),0,{{"object",613848}}}},
            [questKeys.nextQuestInChain] = 96561,
        },
        [96559] = { -- Supply Drop
            [questKeys.preQuestSingle] = {92064},
            [questKeys.nextQuestInChain] = 93383,
        },
        [96561] = { -- Last Wishes
            [questKeys.requiredLevel] = 56,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96601] = { -- CLUCK! CLUCK!
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = sortKeys.SPECIAL,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [96602] = { -- More Unstable Magic
            [questKeys.preQuestSingle] = {96603},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.requiredMaxRep] = {factionIDs.KIRIN_TOR_FOREVER, 9000},
        },
        [96603] = { -- Unstable Magic
            [questKeys.nextQuestInChain] = 96602,
        },
        [96604] = { -- The Great Outdoors
            [questKeys.breadcrumbs] = {96652},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {95998,96101,96605,96606,96607,96608},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96605] = { -- The Great Outdoors
            [questKeys.breadcrumbs] = {96659},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {95998,96101,96604,96606,96607,96608},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96606] = { -- The Great Outdoors
            [questKeys.breadcrumbs] = {96630},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {95998,96101,96604,96605,96607,96608},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96607] = { -- The Great Outdoors
            [questKeys.breadcrumbs] = {96656},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {95998,96101,96604,96605,96606,96608},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96608] = { -- The Great Outdoors
            [questKeys.startedBy] = {{265813}},
            [questKeys.breadcrumbs] = {96628},
            [questKeys.objectives] = {nil,{{529161},{529161}}},
            [questKeys.exclusiveTo] = {95998,96101,96604,96605,96606,96607},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96616] = { -- Herbs for the Bruised and Weary
            [questKeys.nextQuestInChain] = 96622,
        },
        [96622] = { -- A Rest Without Pain
            [questKeys.preQuestSingle] = {96616},
            [questKeys.objectives] = {{{265862,nil,Questie.ICON_TYPE_TALK},{265895,nil,Questie.ICON_TYPE_TALK}}},
        },
        [96626] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{1430,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96629,96634,96646,96655,96658,96661},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96627] = { -- The Adventurer
            [questKeys.preQuestSingle] = {21},
            [questKeys.breadcrumbForQuestId] = 95998,
            [questKeys.nextQuestInChain] = 95998,
            [questKeys.exclusiveTo] = {96628,96630,96638,96652,96656,96659},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96628] = { -- The Adventurer
            [questKeys.preQuestSingle] = {282},
            [questKeys.breadcrumbForQuestId] = 96608,
            [questKeys.nextQuestInChain] = 96608,
            [questKeys.exclusiveTo] = {96627,96630,96638,96652,96656,96659},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96629] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{1699,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96626,96634,96646,96655,96658,96661},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96630] = { -- The Adventurer
            [questKeys.preQuestSingle] = {921},
            [questKeys.breadcrumbForQuestId] = 96606,
            [questKeys.nextQuestInChain] = 96606,
            [questKeys.exclusiveTo] = {96627,96628,96638,96652,96656,96659},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96634] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{6286,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96626,96629,96646,96655,96658,96661},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [96638] = { -- The Adventurer
            [questKeys.preQuestSingle] = {92470},
            [questKeys.breadcrumbForQuestId] = 96101,
            [questKeys.nextQuestInChain] = 96101,
            [questKeys.exclusiveTo] = {96627,96628,96630,96652,96656,96659},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [96646] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{251905,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96626,96629,96634,96655,96658,96661},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [96652] = { -- The Adventurer
            [questKeys.preQuestSingle] = {794},
            [questKeys.breadcrumbForQuestId] = 96604,
            [questKeys.nextQuestInChain] = 96604,
            [questKeys.exclusiveTo] = {96627,96628,96630,96638,96656,96659},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96655] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{3191,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96626,96629,96634,96646,96658,96661},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96656] = { -- The Adventurer
            [questKeys.preQuestSingle] = {382},
            [questKeys.breadcrumbForQuestId] = 96607,
            [questKeys.nextQuestInChain] = 96607,
            [questKeys.exclusiveTo] = {96627,96628,96630,96638,96652,96659},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96658] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{265944,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96626,96629,96634,96646,96655,96661},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96659] = { -- The Adventurer
            [questKeys.preQuestSingle] = {757},
            [questKeys.breadcrumbForQuestId] = 96605,
            [questKeys.nextQuestInChain] = 96605,
            [questKeys.exclusiveTo] = {96627,96628,96630,96638,96652,96656},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96661] = { -- Camping 101: Cooking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.objectives] = {{{3067,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.exclusiveTo] = {96626,96629,96634,96646,96655,96658},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96666] = { -- Burrow Bonding
            [questKeys.requiredMinRep] = {factionIDs.BARKSKIN_BURROW,0}, -- doesn't seem to have prequest
        },
        [96676] = { -- Unsealing Blackthorne Pact
            [questKeys.preQuestSingle] = {96529},
        },
        [96770] = { -- The Witch Doctor's Head
            [questKeys.zoneOrSort] = zoneIDs.ZUL_FARRAK,
        },
        [96771] = { -- Vengeance of the Highborne
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [96772] = { -- The Dragon's Journal
            [questKeys.zoneOrSort] = zoneIDs.ALCAZ_PRISON,
        },
        [96774] = { -- Ancient Gurubashi Idol
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [96775] = { -- Zum'rah's Head
            [questKeys.zoneOrSort] = zoneIDs.ZUL_FARRAK,
        },
        [96779] = { -- Syndicate Sabotage
            [questKeys.preQuestSingle] = {6681},
        },
        [96781] = { -- What's the Big Idea?
            [questKeys.preQuestSingle] = {6681},
            [questKeys.nextQuestInChain] = 96782,
        },
        [96782] = { -- Covert Extraction
            [questKeys.preQuestSingle] = {96781},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [96783] = { -- A Way In
            [questKeys.preQuestSingle] = {6681},
            [questKeys.nextQuestInChain] = 96784,
        },
        [96784] = { -- Master of Disguise
            [questKeys.preQuestSingle] = {96783},
            [questKeys.nextQuestInChain] = 96785,
        },
        [96785] = { -- Ain't No Telling
            [questKeys.preQuestSingle] = {96784},
            [questKeys.nextQuestInChain] = 96786,
        },
        [96786] = { -- The Syndicate Sting
            [questKeys.preQuestSingle] = {96785},
        },
        [96796] = { -- Woods Workshop
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {94479},
            [questKeys.sourceItemId] = 272977,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96797] = { -- The Orphan
            [questKeys.nextQuestInChain] = 96798,
        },
        [96798] = { -- Into the Darkness
            [questKeys.preQuestSingle] = {96797},
            [questKeys.nextQuestInChain] = 96811,
        },
        [96799] = { -- A Heavy Responsibility
            [questKeys.preQuestSingle] = {96811},
            [questKeys.nextQuestInChain] = 96812,
        },
        [96811] = { -- Escaping the Shadows
            [questKeys.preQuestSingle] = {96798},
            [questKeys.nextQuestInChain] = 96799,
        },
        [96812] = { -- Thicker Than Water
            [questKeys.preQuestSingle] = {96799},
        },
        [96830] = { -- Farsight Guided
            [questKeys.requiredLevel] = 54,
            [questKeys.exclusiveTo] = {96833},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96833] = { -- Venom Maws
            [questKeys.requiredLevel] = 54,
            [questKeys.exclusiveTo] = {96830},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96873] = { -- A Pain in the Neck
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
        },
        [96874] = { -- This Is Spinal Axe
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
        },
        [96875] = { -- Beasts of Thunder Ridge
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.objectives] = {nil,nil,{{275720},{4231}}},
        },
        [96896] = { -- A Righteous Cause
            [questKeys.preQuestSingle] = {96899},
            [questKeys.nextQuestInChain] = 98545,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [96897] = { -- The Cult of the Damned
            [questKeys.preQuestSingle] = {96895},
        },
        [96898] = { -- Remnants of War
            [questKeys.preQuestSingle] = {96895},
        },
        [96899] = { -- Bandarion Keep
            [questKeys.preQuestGroup] = {96897,96898},
            [questKeys.nextQuestInChain] = 96896,
        },
        [96912] = { -- Field of Honor: Week 1
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.GADGETZAN,
            [questKeys.nextQuestInChain] = 96913,
        },
        [96913] = { -- Field of Honor: Week 2
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.WARSONG_GULCH,
            [questKeys.nextQuestInChain] = 96914,
        },
        [96914] = { -- Field of Honor: Week 3
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.WARSONG_GULCH,
            [questKeys.nextQuestInChain] = 96915,
        },
        [96915] = { -- Field of Honor: Week 4
            [questKeys.name] = "Field of Honor: Week 4",
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.startedBy] = {{267525}},
            [questKeys.finishedBy] = {{267525}},
            [questKeys.objectivesText] = {"Complete 3 Arathi Basin battles."},
            [questKeys.zoneOrSort] = zoneIDs.ARATHI_BASIN,
            [questKeys.nextQuestInChain] = 96916,
        },
        [96916] = { -- Field of Honor: Week 5
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.ARATHI_BASIN,
            [questKeys.preQuestSingle] = {96915},
            [questKeys.nextQuestInChain] = 96917,
        },
        [96917] = { -- Field of Honor: Week 6
            [questKeys.name] = "Field of Honor: Week 6",
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.preQuestSingle] = {96916},
            [questKeys.nextQuestInChain] = 96918,
        },
        [96918] = { -- Field of Honor: Week 7
            [questKeys.name] = "Field of Honor: Week 7",
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.preQuestSingle] = {96917},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.nextQuestInChain] = 96919,
        },
        [96919] = { -- Field of Honor: Week 8
            [questKeys.name] = "Field of Honor: Week 8",
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.preQuestSingle] = {96918},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96930] = { -- The Capricious Corvid
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {93773},
            [questKeys.nextQuestInChain] = 96931,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96931] = { -- Heading Up the Mountain
            [questKeys.preQuestSingle] = {96930},
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_OBJECT,l10n("Call Jereman"),0,{{"object",707086}}}},
        },
        [96939] = { -- The Balance of Life and Death
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96931},
            [questKeys.nextQuestInChain] = 92317,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96957] = { -- Bone Sweet Bone
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96939},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96959] = { -- Blademaster's Bonfires
            [questKeys.requiredLevel] = 56,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 96983,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.objectives] = {nil,{{656668},{656669}}},
        },
        [96964] = { -- A Clever Creature
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96931},
            [questKeys.nextQuestInChain] = 92335,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96971] = { -- To Outfox a Demon
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96964},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.sourceItemId] = 275957,
        },
        [96978] = { -- Violent Venison
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96931},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
            [questKeys.nextQuestInChain] = 93617,
        },
        [96979] = { -- Sacred Refreshment
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 96991,
        },
        [96982] = { -- Your First Riding Kodo
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96989,96994,96996,96997,97017,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267226,nil,Questie.ICON_TYPE_INTERACT},{267227,nil,Questie.ICON_TYPE_INTERACT},{267216,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [96983] = { -- Yashiro's Windwalk
            [questKeys.preQuestSingle] = {96959},
        },
        [96984] = { -- Heart of Disruption
            [questKeys.preQuestSingle] = {92434},
            [questKeys.exclusiveTo] = {92458},
            [questKeys.nextQuestInChain] = 97287,
        },
        [96987] = { -- Opportunistic Education
            [questKeys.startedBy] = {{268743}},
            [questKeys.finishedBy] = {{268743}},
        },
        [96989] = { -- Your First Riding Raptor
            [questKeys.exclusiveTo] = {95511,96982,96994,96996,96997,97017,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267291,nil,Questie.ICON_TYPE_INTERACT},{267297,nil,Questie.ICON_TYPE_INTERACT},{267298,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredRaces] = raceIDs.TROLL,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [96991] = { -- Trail Assist
            [questKeys.requiredLevel] = 56,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96979},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [96992] = { -- Resupply
            [questKeys.preQuestSingle] = {92014},
        },
        [96994] = { -- Your First Riding Wolf
            [questKeys.exclusiveTo] = {95511,96982,96989,96996,96997,97017,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredRaces] = raceIDs.ORC,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267299,nil,Questie.ICON_TYPE_INTERACT},{267300,nil,Questie.ICON_TYPE_INTERACT},{267301,nil,Questie.ICON_TYPE_INTERACT},{267302,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [96996] = { -- Your First Riding Galestrider
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96997,97017,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267304,nil,Questie.ICON_TYPE_INTERACT},{267305,nil,Questie.ICON_TYPE_INTERACT},{267306,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [96997] = { -- A Steed in Death as They Were in Life
            [questKeys.requiredRaces] = raceIDs.UNDEAD,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,97017,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267357,nil,Questie.ICON_TYPE_INTERACT},{267364,nil,Questie.ICON_TYPE_INTERACT},{267358,nil,Questie.ICON_TYPE_INTERACT},{267354,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [96998] = { -- Tribal Colors
            [questKeys.nextQuestInChain] = 96999,
        },
        [96999] = { -- Wrap Return
            [questKeys.preQuestSingle] = {96998},
        },
        [97001] = { -- Sawyer's Legacy
            [questKeys.nextQuestInChain] = 97006,
        },
        [97006] = { -- Notarized Claim
            [questKeys.nextQuestInChain] = 97007,
        },
        [97009] = { -- Maerion's Misery
            [questKeys.requiredLevel] = 56,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 97010,
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [97010] = { -- Blind Vengeance
            [questKeys.preQuestSingle] = {97009},
        },
        [97017] = { -- Your First Riding Ram
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97045,97046,97171,97446,98166,99326},
            [questKeys.requiredRaces] = raceIDs.DWARF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267474,nil,Questie.ICON_TYPE_INTERACT},{267473,nil,Questie.ICON_TYPE_INTERACT},{267475,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [97018] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.DWARF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97074,97170,97188,97194,97200,97203,97204,97205},
            [questKeys.objectives] = {{{4772,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97022] = { -- Report to Danitha
            [questKeys.nextQuestInChain] = 94971,
        },
        [97029] = { -- Eluvi'ana
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = -1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {93161},
            [questKeys.zoneOrSort] = zoneIDs.ZEPHRAS_ISLE,
        },
        [97045] = { -- Your First Horse
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97017,97046,97171,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267678,nil,Questie.ICON_TYPE_INTERACT},{267674,nil,Questie.ICON_TYPE_INTERACT},{267677,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [97046] = { -- Your First Mechanostrider
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97017,97045,97171,97446,98166,99326},
            [questKeys.requiredRaces] = raceIDs.GNOME,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{267688,nil,Questie.ICON_TYPE_INTERACT},{267684,nil,Questie.ICON_TYPE_INTERACT},{267687,nil,Questie.ICON_TYPE_INTERACT},{267683,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [97047] = { -- The Cook in the Cage
            [questKeys.nextQuestInChain] = 97048,
        },
        [97048] = { -- Returning to Port
            [questKeys.preQuestSingle] = {97047},
        },
        [97049] = { -- Essence of Seeping Slimes
            [questKeys.zoneOrSort] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [97065] = { -- Tip the Scales - Keefer's Angelfish
            [questKeys.finishedBy_add] = {{267806}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = sortKeys.FISHING,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [97066] = { -- Tip the Scales - Brownell's Blue Striped Racer
            [questKeys.name] = "Tip the Scales - Brownell's Blue Striped Racer",
            [questKeys.finishedBy_add] = {{267806}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = sortKeys.FISHING,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [97067] = { -- Tip the Scales - Dezian Queenfish
            [questKeys.name] = "Tip the Scales - Dezian Queenfish",
            [questKeys.finishedBy_add] = {{267806}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = sortKeys.FISHING,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [97074] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97170,97188,97194,97200,97203,97204,97205},
            [questKeys.objectives] = {{{4753,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97119] = { -- Now We're Cooking
            [questKeys.requiredSkill] = {profKeys.COOKING, 275}, -- assuming 275 because of the recipe reward
        },
        [97130] = { -- Ancient Gurubashi Secrets
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = zoneIDs.THE_DROWNED_CITY,
        },
        [97169] = { -- The Darkreaver Menace
            [questKeys.requiredLevel] = 58,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.zoneOrSort] = sortKeys.SHAMAN,
        },
        [97170] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97188,97194,97200,97203,97204,97205},
            [questKeys.objectives] = {{{4732,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97171] = { -- Your First Horse
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97017,97045,97046,97446,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{268318,nil,Questie.ICON_TYPE_INTERACT},{268314,nil,Questie.ICON_TYPE_INTERACT},{268316,nil,Questie.ICON_TYPE_INTERACT},{268313,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [97173] = { -- Blackmaw Magic
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
        },
        [97178] = { -- Ott of Tarren Mill
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.zoneOrSort] = sortKeys.PALADIN,
        },
        [97188] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.GNOME,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97170,97194,97200,97203,97204,97205},
            [questKeys.objectives] = {{{7954,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97198] = { -- Blackmaw Magic
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
        },
        [97194] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.ORC,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97170,97188,97200,97203,97204,97205},
            [questKeys.objectives] = {{{4752,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97200] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.TROLL,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97170,97188,97194,97203,97204,97205},
            [questKeys.objectives] = {{{7953,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97203] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.UNDEAD,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97170,97188,97194,97200,97204,97205},
            [questKeys.objectives] = {{{4773,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97204] = { -- Learning to Ride
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97170,97188,97194,97200,97203,97205},
            [questKeys.objectives] = {{{3690,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97205] = { -- Learning to Ride
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {97018,97074,97170,97188,97194,97200,97203,97204},
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.objectives] = {{{265756,nil,Questie.ICON_TYPE_TALK}}},
        },
        [97220] = { -- Philmor's Favor
            [questKeys.nextQuestInChain] = 97222,
        },
        [97222] = { -- Gatehouse Goods
            [questKeys.preQuestSingle] = {97220},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{660600}}},
        },
        [97225] = { -- Forgotten Loa Idols
            [questKeys.startedBy] = {{3304}},
            [questKeys.disabledByQuest] = 805,
        },
        [97234] = { -- Reading Room
            [questKeys.nextQuestInChain] = 97237,
        },
        [97235] = { -- A Ring of Gems
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredMinRep] = {factionIDs.THE_WATCHERS,3000},
            [questKeys.nextQuestInChain] = 97266,
        },
        [97237] = { -- Shelf Picked
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestSingle] = {97234},
        },
        [97242] = { -- Yelmak's Medley
            [questKeys.nextQuestInChain] = 97275,
        },
        [97243] = { -- Call of Fire
            [questKeys.startedBy_add] = {{254082}},
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.nextQuestInChain] = 97244,
            [questKeys.breadcrumbs] = {98517}, -- to be tested
            [questKeys.exclusiveTo] = {1524},
        },
        [97244] = { -- Call of Fire
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.preQuestSingle] = {97243},
            [questKeys.nextQuestInChain] = 97245,
        },
        [97245] = { -- Call of Fire
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.preQuestSingle] = {97244},
            [questKeys.nextQuestInChain] = 97257,
            [questKeys.extraObjectives] = {{nil,Questie.ICON_TYPE_OBJECT,l10n("Knock on Kuramaa's Stump"),0,{{"object",660848}}}},
        },
        [97246] = { -- Meal Appeal
            [questKeys.finishedBy] = {{3368}},
            [questKeys.nextQuestInChain] = 97249,
        },
        [97249] = { -- Favorite Food
            [questKeys.preQuestSingle] = {97246},
            [questKeys.nextQuestInChain] = 97326,
        },
        [97252] = { -- Secret of the Barrow Deeps
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = zoneIDs.WINTERSPRING,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {96266},
        },
        [97257] = { -- Call of Fire
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.preQuestSingle] = {97245},
            [questKeys.objectives] = {{{268762,nil,Questie.ICON_TYPE_EVENT},{268679,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [97263] = { -- Your Package Has Arrived
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97266] = { -- First One's Free
            [questKeys.startedBy] = {{266861}},
            [questKeys.finishedBy] = {{266861}},
            [questKeys.questLevel] = 60,
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {97235},
            [questKeys.requiredMinRep] = {factionIDs.THE_WATCHERS,9000},
            [questKeys.zoneOrSort] = zoneIDs.WINTERSPRING,
        },
        [97267] = { -- Unsullied Owl Statuette
            [questKeys.requiredLevel] = 60,
        },
        [97270] = { -- Brawl at the Maul
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = 3217, -- The Maul
        },
        [97271] = { -- Maul or Nothing!
            [questKeys.startedBy] = {{14395}},
            [questKeys.finishedBy] = {{14395}},
            [questKeys.requiredLevel] = 55,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = 3217, -- The Maul
            [questKeys.preQuestSingle] = {97270,99233,99234},
            [questKeys.objectives] = {nil,nil,{{277558},{277556},{277557}}},
        },
        [97275] = { -- Whuut's the Rush
            [questKeys.preQuestSingle] = {97242},
        },
        [97277] = { -- Grund and Gozwin
            [questKeys.objectives] = {{{269075}},nil,{{277976}}},
            [questKeys.zoneOrSort] = 77,
        },
        [97281] = { -- A Simmering Storm
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.nextQuestInChain] = 97282,
        },
        [97282] = { -- Stormy Potential
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {97281},
        },
        [97284] = { -- Vahlarriel's Vengeance
            [questKeys.preQuestSingle] = {1465},
        },
        [97286] = { -- Research Access
            [questKeys.startedBy] = {{211022,211033}},
            [questKeys.preQuestSingle] = {78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,84395,84396,84397,84398,84399,84400,84401,84402},
        },
        [97287] = { -- Shrewd Negotiations
            [questKeys.preQuestSingle] = {92458,96984},
        },
        [97288] = { -- Unending Torment
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.nextQuestInChain] = 97289,
        },
        [97289] = { -- Unending Torment
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.preQuestSingle] = {97288},
            [questKeys.nextQuestInChain] = 97290,
        },
        [97290] = { -- Unending Torment
            [questKeys.requiredLevel] = 15,
            [questKeys.preQuestSingle] = {97289},
            [questKeys.nextQuestInChain] = 97291,
        },
        [97291] = { -- Unending Torment
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.preQuestSingle] = {97290},
            [questKeys.nextQuestInChain] = 97292,
        },
        [97292] = { -- Unending Torment
            [questKeys.zoneOrSort] = zoneIDs.RUINS_OF_LORDAERON,
            [questKeys.requiredLevel] = 15,
            [questKeys.preQuestSingle] = {97291},
            [questKeys.triggerEnd] = {},
            [questKeys.objectives] = {nil,{{672628,nil,Questie.ICON_TYPE_EVENT}}},
        },
        [97326] = { -- Rocks to Rests
            [questKeys.preQuestSingle] = {97249},
        },
        [97327] = { -- Blackmaw Pouches
            [questKeys.zoneOrSort] = zoneIDs.BLACKMAW_HOLD,
            [questKeys.nextQuestInChain] = 96246,
        },
        [97329] = { -- Where's the Key?
            [questKeys.nextQuestInChain] = 97331,
        },
        [97331] = { -- Zimmix's Great Escape
            [questKeys.triggerEnd] = {"Escort Zimmix Sputterspark to safety", {[zoneIDs.STRANGLETHORN_VALE] = {{26.85,11.42}}}},
            [questKeys.preQuestSingle] = {97329},
        },
        [97332] = { -- Twice Misplaced Trust
            [questKeys.preQuestGroup] = {97328,97331},
        },
        [97378] = { -- Mirrorscale
            [questKeys.requiredLevel] = 45,
            [questKeys.preQuestSingle] = {1205},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.zoneOrSort] = zoneIDs.FERALAS,
        },
        [97386] = { -- The Offense of Grom'gol
            [questKeys.preQuestSingle] = {569},
        },
        [97404] = { -- Too Bad to Bear
            [questKeys.preQuestGroup] = {97264,97403},
        },
        [97411] = { -- An Earnest Proposition (Horde Paladin)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Lightforge Bracers to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{22381},{16722}}}, -- Silithus Venom Sample, Lightforge Bracers
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8923, -- A Supernatural Device
        },
        [97412] = { -- Just Compensation (Horde Paladin)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Bring a Lightforge Belt and a set of Lightforge Gauntlets to Mokvar in Orgrimmar."},
            [questKeys.objectives] = {nil,nil,{{16723},{16724}}}, -- Lightforge Belt, Lightforge Gauntlets
            [questKeys.preQuestSingle] = {8978}, -- Return to Mokvar
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8930, -- In Search of Anthion
        },
        [97413] = { -- Anthion's Parting Words (Horde Paladin)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Return to Mokvar in Orgrimmar with a set of Lightforge Boots, Lightforge Legplates and Lightforge Spaulders."},
            [questKeys.objectives] = {nil,nil,{{16725},{16728},{16729}}}, -- Lightforge Boots, Lightforge Legplates, Lightforge Spaulders
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [97414] = { -- Saving the Best for Last (Horde Paladin)
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230317}}, -- Mokvar
            [questKeys.finishedBy] = {{230317}}, -- Mokvar
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.PALADIN,
            [questKeys.objectivesText] = {"Give Mokvar your Lightforge Helm and Lightforge Breastplate."},
            [questKeys.objectives] = {nil,nil,{{16727},{16726}}}, -- Lightforge Helm, Lightforge Breastplate
            [questKeys.preQuestSingle] = {8998}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.ORGRIMMAR,
        },
        [97446] = { -- Your First Riding Kodo
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97017,97045,97046,97171,98166,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{269139,nil,Questie.ICON_TYPE_INTERACT},{269140,nil,Questie.ICON_TYPE_INTERACT},{269138,nil,Questie.ICON_TYPE_INTERACT},{269141,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [97447] = { -- An Earnest Proposition (Alliance Shaman)
            [questKeys.name] = "An Earnest Proposition",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Bindings of the Elements to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{21928},{16671}}}, -- Winterspring Blood Sample, Bindings of Elements
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8922, -- A Supernatural Device
        },
        [97448] = { -- Just Compensation (Alliance Shaman)
            [questKeys.name] = "Just Compensation",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Bring a Cord of the Elements and a set of Gauntlets of the Elements to Deliana in Ironforge."},
            [questKeys.objectives] = {nil,nil,{{16673},{16672}}}, -- Cord of Elements, Gauntlets of Elements
            [questKeys.preQuestSingle] = {8977}, -- Return to Deliana
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8929, -- In Search of Anthion
        },
        [97449] = { -- Anthion's Parting Words (Alliance Shaman)
            [questKeys.name] = "Anthion's Parting Words",
            [questKeys.startedBy] = {{16016}}, -- Anthion Harmon
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Return to Deliana in Ironforge with a set of Boots of Elements, Kilt of Elements and Pauldrons of Elements."},
            [questKeys.objectives] = {nil,nil,{{16670},{16668},{16669}}}, -- Boots of Elements, Kilt of Elements, Pauldrons of Elements
            [questKeys.sourceItemId] = 22047, -- Top Piece of Lord Valthalak's Amulet
            [questKeys.preQuestSingle] = {9015}, -- The Challenge
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
            [questKeys.nextQuestInChain] = 8960, -- Bodley's Unfortunate Fate
        },
        [97450] = { -- Saving the Best for Last (Alliance Shaman)
            -- Not in traces yet: no Alliance Shaman had reached this step. Same pattern as the other classes, items from Era 9011.
            [questKeys.name] = "Saving the Best for Last",
            [questKeys.startedBy] = {{230319}}, -- Deliana
            [questKeys.finishedBy] = {{230319}}, -- Deliana
            [questKeys.requiredLevel] = 58,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.objectivesText] = {"Give Deliana your Coif of Elements and Vest of Elements."},
            [questKeys.objectives] = {nil,nil,{{16667},{16666}}}, -- Coif of Elements, Vest of Elements
            [questKeys.preQuestSingle] = {8997}, -- Back to the Beginning
            [questKeys.zoneOrSort] = zoneIDs.IRONFORGE,
        },
        [97485] = { -- Traditions of the Bluff
            [questKeys.objectives] = {nil,{{665373}},{{278078}}},
            [questKeys.requiredSourceItems] = {278079,278080,278081,278083},
        },
        [97534] = { -- Gritty Business
            [questKeys.exclusiveTo] = {97536},
        },
        [97536] = { -- Gnomish Garbage
            [questKeys.exclusiveTo] = {97534},
        },
        [97539] = { -- Silky Sutures
            [questKeys.nextQuestInChain] = 92519, -- TODO probably also needs First Aid
        },
        [97540] = { -- Oasis
            [questKeys.availableStartingWith] = 1560,
        },
        [97583] = { -- WRIGGLE.
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [97663] = { -- Supplies and Studies
            [questKeys.objectives] = {nil,{{668003},{668004}},{{278515}}},
        },
        [97821] = { -- Mirage Mirror
            [questKeys.startedBy] = {nil,nil,{278744}},
        },
        [97894] = { -- Business in Auberdine
            [questKeys.breadcrumbForQuestId] = 982,
            [questKeys.nextQuestInChain] = 982,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97899] = { -- Camping 101: Alchemy
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{11046,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96045,97915,97927,97938,97951,97963},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97900] = { -- Camping 101: Blacksmithing
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{3174,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96044,97916,97928,97939,97952,97964},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97901] = { -- Camping 101: Enchanting
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{11066,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97917,97929,97940,97953,98284,98286},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97902] = { -- Camping 101: Engineering
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{11025,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97918,97930,97941,97954,98285,98287},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97903] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{5943,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96047,97919,97931,97942,97955,97965},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97904] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{5941,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96050,97920,97932,97943,97956,97967},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97905] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{3404,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96055,97921,97933,97944,97957,97968},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97906] = { -- Camping 101: Leatherworking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{3365,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96031,97922,97934,97946,97958,97969},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97907] = { -- Camping 101: Mining
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{3175,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96046,97923,97935,97948,97959,97970},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97908] = { -- Camping 101: Skinning
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{7088,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96056,97924,97936,97949,97960,97971},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97914] = { -- Expanding Horizons
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.nextQuestInChain] = 97926,
        },
        [97915] = { -- Camping 101: Alchemy
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{1215,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96045,97899,97927,97938,97951,97963},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97916] = { -- Camping 101: Blacksmithing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{514,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96044,97900,97928,97939,97952,97964},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [97917] = { -- Camping 101: Enchanting
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{11068,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97901,97929,97940,97953,98284,98286},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97918] = { -- Camping 101: Engineering
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{11026,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97902,97930,97941,97954,98285,98287},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97919] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{2329,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96047,97903,97931,97942,97955,97965},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97920] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{1651,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96050,97904,97932,97943,97956,97967},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97921] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{1218,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96055,97905,97933,97944,97957,97968},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97922] = { -- Camping 101: Leatherworking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{1632,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96031,97906,97934,97946,97958,97969},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97923] = { -- Camping 101: Mining
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{5513,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96046,97907,97935,97948,97959,97970},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [97924] = { -- Camping 101: Skinning
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{6306,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96056,97908,97936,97949,97960,97971},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97925] = { -- Camping 101: Tailoring
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1263425, -- Faction Banner
            [questKeys.objectives] = {{{1103,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,96102,97937,97950,97961,97972,97973},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [97926] = { -- Making Do
            [questKeys.preQuestSingle] = {97914},
        },
        [97927] = { -- Camping 101: Alchemy
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{11047,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96045,97899,97915,97938,97951,97963},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97928] = { -- Camping 101: Blacksmithing
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{10278,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96044,97900,97916,97939,97952,97964},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97929] = { -- Camping 101: Enchanting
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{11071,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97901,97917,97940,97953,98284,98286},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97930] = { -- Camping 101: Engineering
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.startedBy] = {{265810}},
            [questKeys.finishedBy] = {{10993}},
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{10993,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97902,97918,97941,97954,98285,98287},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97931] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{5939,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96047,97903,97919,97942,97955,97965},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97932] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{5938,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96050,97904,97920,97943,97956,97967},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97933] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{3013,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96055,97905,97921,97944,97957,97968},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97934] = { -- Camping 101: Leatherworking
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{3069,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96031,97906,97922,97946,97958,97969},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97935] = { -- Camping 101: Mining
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{3001,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96046,97907,97923,97948,97959,97970},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97936] = { -- Camping 101: Skinning
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{6290,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96056,97908,97924,97949,97960,97971},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97937] = { -- Camping 101: Tailoring
            [questKeys.finishedBy] = {{11051}},
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1229504, -- Faction Banner
            [questKeys.objectives] = {{{11051,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,96102,97925,97950,97961,97972,97973},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97938] = { -- Camping 101: Alchemy
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{3603,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96045,97899,97915,97927,97951,97963},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97939] = { -- Camping 101: Blacksmithing
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{6300,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96044,97900,97916,97928,97952,97964},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97940] = { -- Camping 101: Enchanting
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{3606,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97901,97917,97929,97953,98284,98286},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97941] = { -- Camping 101: Engineering
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{11037,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97902,97918,97930,97954,98285,98287},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97942] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{6094,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96047,97903,97919,97931,97955,97965},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97943] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{4156,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96050,97904,97920,97932,97956,97967},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97944] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{3604,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96055,97905,97921,97933,97957,97968},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97946] = { -- Camping 101: Leatherworking
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{3605,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96031,97906,97922,97934,97958,97969},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97948] = { -- Camping 101: Mining
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{6297,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96046,97907,97923,97935,97959,97970},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97949] = { -- Camping 101: Skinning
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{6287,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96056,97908,97924,97936,97960,97971},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97950] = { -- Camping 101: Tailoring
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1263425, -- Faction Banner
            [questKeys.objectives] = {{{11050,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,96102,97925,97937,97961,97972,97973},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97951] = { -- Camping 101: Alchemy
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{2132,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96045,97899,97915,97927,97938,97963},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97952] = { -- Camping 101: Blacksmithing
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{4605,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96044,97900,97916,97928,97939,97964},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97953] = { -- Camping 101: Enchanting
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{5695,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97901,97917,97929,97940,98284,98286},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97954] = { -- Camping 101: Engineering
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{4586,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97902,97918,97930,97941,98285,98287},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97955] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{5759,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96047,97903,97919,97931,97942,97965},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97956] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{5690,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96050,97904,97920,97932,97943,97967},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97957] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{2114,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96055,97905,97921,97933,97944,97968},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97958] = { -- Camping 101: Leatherworking
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{3549,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96031,97906,97922,97934,97946,97969},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97959] = { -- Camping 101: Mining
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{4598,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96046,97907,97923,97935,97948,97970},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97960] = { -- Camping 101: Skinning
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{6289,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96056,97908,97924,97936,97949,97971},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97961] = { -- Camping 101: Tailoring
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1229504, -- Faction Banner
            [questKeys.objectives] = {{{3523,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,96102,97925,97937,97950,97972,97973},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97963] = { -- Camping 101: Alchemy
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ALCHEMY, 1},
            [questKeys.requiredSpell] = -1230564, -- Mana Well
            [questKeys.objectives] = {{{257019,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96045,97899,97915,97927,97938,97951},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [97964] = { -- Camping 101: Blacksmithing
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.BLACKSMITHING, 1},
            [questKeys.requiredSpell] = -1230171, -- Sharpening Wheel
            [questKeys.objectives] = {{{251913,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96044,97900,97916,97928,97939,97952},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [97965] = { -- Camping 101: First Aid
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FIRST_AID, 1},
            [questKeys.requiredSpell] = -1230117, -- First Aid Kit
            [questKeys.objectives] = {{{257018,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96047,97903,97919,97931,97942,97955},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [97967] = { -- Camping 101: Fishing
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.FISHING, 1},
            [questKeys.requiredSpell] = -1229745, -- Fish Bowl
            [questKeys.objectives] = {{{251992,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96050,97904,97920,97932,97943,97956},
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [97968] = { -- Camping 101: Herbalism
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.HERBALISM, 1},
            [questKeys.requiredSpell] = -1229705, -- Incense Candle
            [questKeys.objectives] = {{{254345,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96055,97905,97921,97933,97944,97957},
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.finishedBy] = {{257021}},
        },
        [97969] = { -- Camping 101: Leatherworking
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.LEATHERWORKING, 1},
            [questKeys.requiredSpell] = -1229432, -- Camp Tent
            [questKeys.objectives] = {{{251993,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96031,97906,97922,97934,97946,97958},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [97970] = { -- Camping 101: Mining
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.MINING, 1},
            [questKeys.requiredSpell] = -1230161, -- Lodestone
            [questKeys.objectives] = {{{257022,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96046,97907,97923,97935,97948,97959},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [97971] = { -- Camping 101: Skinning
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.SKINNING, 1},
            [questKeys.requiredSpell] = -1229517, -- Camp Chair
            [questKeys.objectives] = {{{257024,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96056,97908,97924,97936,97949,97960},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [97972] = { -- Camping 101: Tailoring
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1229504, -- Faction Banner
            [questKeys.objectives] = {{{251991,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,96102,97925,97937,97950,97961,97973},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [97973] = { -- Camping 101: Tailoring
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.TAILORING, 1},
            [questKeys.requiredSpell] = -1263425, -- Faction Banner
            [questKeys.objectives] = {{{251991,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96057,96102,97925,97937,97950,97961,97972},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97977] = { -- Nature's Call
            [questKeys.preQuestSingle] = {458},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [97979] = { -- The Goddess Provides
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {456},
            [questKeys.objectives] = {nil,nil,nil,nil,nil,{{1259799},{20580}}},
        },
        [97986] = { -- Argent Arbiter
            [questKeys.requiredLevel] = 53,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {8152},
            [questKeys.zoneOrSort] = zoneIDs.EASTERN_PLAGUELANDS,
        },
        [97987] = { -- Stormwind's High Order
            [questKeys.preQuestSingle] = {98109},
        },
        [97988] = { -- Orgrimmar's Windshapers
            [questKeys.preQuestSingle] = {98109},
        },
        [98013] = { -- Swelling Forces
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestSingle] = {950},
        },
        [98021] = { -- Journey to Sentinel Hill
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.preQuestSingle] = {94947},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [98024] = { -- Journey to the Crossroads
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_HORDE,
            [questKeys.preQuestSingle] = {95350},
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [98025] = { -- WANTED: Jai'vhanel
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98042] = { -- It's All Fun and Games Until...
            [questKeys.preQuestSingle] = {949},
        },
        [98046] = { -- Crown of the Earth
            [questKeys.preQuestSingle] = {935},
            [questKeys.nextQuestInChain] = 98065,
        },
        [98065] = { -- Crown of the Earth
            [questKeys.preQuestSingle] = {98046},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98067] = { -- Eyes of the Sentinels
            [questKeys.objectives] = {{{270418,nil,Questie.ICON_TYPE_EVENT},{270419,nil,Questie.ICON_TYPE_EVENT},{270420,nil,Questie.ICON_TYPE_EVENT},{270421,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98072] = { -- Crocs of the Sky
            [questKeys.preQuestSingle] = {471},
            [questKeys.nextQuestInChain] = 98240,
            [questKeys.requiredLevel] = 19,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = zoneIDs.WETLANDS,
        },
        [98094] = { -- Scout Support
            [questKeys.preQuestSingle] = {528},
            [questKeys.nextQuestInChain] = 98095,
        },
        [98095] = { -- Valuable Vantages
            [questKeys.objectives] = {{{270573,nil,Questie.ICON_TYPE_EVENT},{270574,nil,Questie.ICON_TYPE_EVENT},{270575,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.preQuestSingle] = {98094},
        },
        [98096] = { -- Sisters In Duty
            [questKeys.preQuestSingle] = {98067},
        },
        [98109] = { -- Bleeding Edge
            [questKeys.requiredLevel] = 53,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.preQuestSingle] = {97986},
            [questKeys.zoneOrSort] = zoneIDs.EASTERN_PLAGUELANDS,
        },
        [98155] = { -- Pristine Pesterhide Pelts
            [questKeys.nextQuestInChain] = 98156,
        },
        [98156] = { -- Packaged Pristine Pelts
            [questKeys.preQuestSingle] = {98155},
        },
        [98166] = { -- Your First Horse
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97017,97045,97046,97171,97446,99326},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{270544,nil,Questie.ICON_TYPE_INTERACT},{270542,nil,Questie.ICON_TYPE_INTERACT},{270543,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [98189] = { -- Return the Statuette
            [questKeys.preQuestSingle] = {286}, -- unverified, see 286
            [questKeys.nextQuestInChain] = 98190,
        },
        [98190] = { -- A Friend of the Family
            [questKeys.preQuestSingle] = {98189},
            [questKeys.nextQuestInChain] = 98191,
        },
        [98191] = { -- A Friend of the Family
            [questKeys.preQuestSingle] = {98190},
        },
        [98197] = { -- Spoils of War
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98208] = { -- Bloom of the Heavens
            [questKeys.requiredLevel] = 22,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.nextQuestInChain] = 98209,
            [questKeys.zoneOrSort] = zoneIDs.WETLANDS,
        },
        [98209] = { -- Bloom of the Heavens
            [questKeys.preQuestSingle] = {98208},
            [questKeys.zoneOrSort] = zoneIDs.WETLANDS,
        },
        [98216] = { -- Understanding Our Present
            [questKeys.preQuestSingle] = {299},
            [questKeys.nextQuestInChain] = 98310,
        },
        [98219] = { -- The Shamed Lieutenant
            [questKeys.preQuestSingle] = {98191},
            [questKeys.breadcrumbForQuestId] = 536,
            [questKeys.nextQuestInChain] = 536,
        },
        [98230] = { -- This Land Was Their Land
            [questKeys.preQuestGroup] = {474,98223},
        },
        [98240] = { -- Crimson Crate Delivery
            [questKeys.preQuestSingle] = {98072},
            [questKeys.nextQuestInChain] = 98245,
            [questKeys.breadcrumbForQuestId] = 98245,
        },
        [98245] = { -- Razormaw Needling
            [questKeys.breadcrumbs] = {98240},
        },
        [98247] = { -- Shipping Label
            [questKeys.exclusiveTo] = {98248},
            [questKeys.nextQuestInChain] = 100360,
        },
        [98248] = { -- Shipping Label
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
            [questKeys.exclusiveTo] = {98247},
            [questKeys.nextQuestInChain] = 100361,
        },
        [98251] = { -- Never Coming Back
            [questKeys.nextQuestInChain] = 98252,
        },
        [98252] = { -- A Void Path
            [questKeys.triggerEnd] = {"Eye of Kilrogg guided to the road", {[zoneIDs.ASHENVALE] = {{44.37,56.48}}}},
            [questKeys.objectives] = {},
            [questKeys.preQuestSingle] = {98251},
        },
        [98282] = { -- Alchemical Hazards
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98283] = { -- Carnage
            [questKeys.preQuestSingle] = {275},
        },
        [98284] = { -- Camping 101: Enchanting
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{257020,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97901,97917,97929,97940,97953,98286},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [98285] = { -- Camping 101: Engineering
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{251684,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97902,97918,97930,97941,97954,98287},
            [questKeys.requiredRaces] = raceIDs.NONE,
        },
        [98286] = { -- Camping 101: Enchanting
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENCHANTING, 1},
            [questKeys.requiredSpell] = -1230643, -- Enchanted Lute
            [questKeys.objectives] = {{{257020,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96059,97901,97917,97929,97940,97953,98284},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98287] = { -- Camping 101: Engineering -- ??
            [questKeys.preQuestSingle] = {95998,96101,96604,96605,96606,96607,96608},
            [questKeys.requiredSkill] = {profKeys.ENGINEERING, 1},
            [questKeys.requiredSpell] = -1230656, -- Reagent Bot
            [questKeys.objectives] = {{{11026,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.exclusiveTo] = {96058,97902,97918,97930,97941,97954,98285},
        },
        [98291] = { -- Death to the Dragonmaw
            [questKeys.preQuestGroup] = {98245,98246},
            [questKeys.nextQuestInChain] = 98297,
        },
        [98297] = { -- Stopping the Cycle
            [questKeys.preQuestSingle] = {98291},
            [questKeys.nextQuestInChain] = 98300,
        },
        [98298] = { -- Arugal's Folly
            [questKeys.preQuestSingle] = {99},
        },
        [98299] = { -- Stop the Spread
            [questKeys.preQuestSingle] = {99},
        },
        [98300] = { -- Word to Ironforge
            [questKeys.preQuestSingle] = {98297},
        },
        [98310] = { -- Gleaning Our Future
            [questKeys.preQuestSingle] = {98216},
            [questKeys.nextQuestInChain] = 98313,
        },
        [98313] = { -- For Further Study
            [questKeys.preQuestSingle] = {98310},
        },
        [98319] = { -- Secure the Mountain
            [questKeys.preQuestSingle] = {98322},
            [questKeys.nextQuestInChain] = 98323,
            [questKeys.objectives] = {{{278166,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.triggerEnd] = {},
        },
        [98322] = { -- Secure the Mountain
            [questKeys.nextQuestInChain] = 98319,
        },
        [98323] = { -- Secure the Mountain
            [questKeys.preQuestSingle] = {98319},
        },
        [98325] = { -- Blood and Thunder
            [questKeys.objectives] = {{{9077,nil,Questie.ICON_TYPE_TALK}}},
        },
        [98338] = { -- REUSE ME
            [questKeys.preQuestSingle] = {79360},
            [questKeys.exclusiveTo] = {79364},
            [questKeys.zoneOrSort] = sortKeys.SHAMAN,
        },
        [98340] = { -- The Great Cat Spirit
            [questKeys.exclusiveTo] = {98393},
            [questKeys.nextQuestInChain] = 98341,
            [questKeys.requiredRaces] = raceIDs.TAUREN + raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98341] = { -- The Great Windborne Cat Spirit
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.preQuestSingle] = {98340,98393},
            [questKeys.exclusiveTo] = {98394,98405},
            [questKeys.nextQuestInChain] = 98404,
        },
        [98342] = { -- The Great Cat Spirit
            [questKeys.preQuestSingle] = {98405},
            [questKeys.exclusiveTo] = {98396,98404},
            [questKeys.nextQuestInChain] = 98739,
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98362] = { -- To Thunder Bluff
            [questKeys.preQuestSingle] = {98731,98738,98739},
            [questKeys.exclusiveTo] = {98397},
            [questKeys.requiredRaces] = raceIDs.TAUREN + raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98372] = { -- An Unfortunate End
            [questKeys.startedBy_add] = {{271866}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE, -- confirmed both alliance and horde get this one
            [questKeys.zoneOrSort] = zoneIDs.DUSKWOOD,
        },
        [98386] = { -- Alther's Mill
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestSingle] = {89},
            [questKeys.objectives] = {nil,{{673101}},nil,nil,{{{505,271898,271988},505}}},
        },
        [98387] = { -- Blackrock Blockade
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98389] = { -- A Light in the Darkness
            [questKeys.preQuestSingle] = {376},
            [questKeys.objectives] = {nil,nil,nil,nil,{{{271961,271968},271968,nil,Questie.ICON_TYPE_EVENT}}},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [98391] = { -- The Sisterhood of Elune
            [questKeys.breadcrumbForQuestId] = 2519,
            [questKeys.nextQuestInChain] = 2519,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.exclusiveTo] = {2518},
        },
        [98392] = { -- Darkness in the Glade
            [questKeys.preQuestSingle] = {937},
            [questKeys.nextQuestInChain] = 98398,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98393] = { -- The Great Cat Spirit
            [questKeys.exclusiveTo] = {98340},
            [questKeys.nextQuestInChain] = 98394,
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF + raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98394] = { -- The Great Cat Spirit
            [questKeys.preQuestSingle] = {98340,98393},
            [questKeys.exclusiveTo] = {98341,98405},
            [questKeys.nextQuestInChain] = 98396,
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98396] = { -- The Great Cat Spirit
            [questKeys.preQuestSingle] = {98394},
            [questKeys.exclusiveTo] = {98342,98404},
            [questKeys.nextQuestInChain] = 98731,
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98397] = { -- To Darnassus
            [questKeys.preQuestSingle] = {98731,98738,98739},
            [questKeys.exclusiveTo] = {98362},
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF + raceIDs.SKYBORNE_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98398] = { -- The Oracle Tree
            [questKeys.preQuestSingle] = {98392},
            [questKeys.nextQuestInChain] = 940,
        },
        [98403] = { -- Twisted Hatred
            [questKeys.preQuestSingle] = {932},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [98404] = { -- The Great Windborne Cat Spirit
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.preQuestSingle] = {98341},
            [questKeys.exclusiveTo] = {98342,98396},
            [questKeys.nextQuestInChain] = 98738,
        },
        [98405] = { -- The Great Cat Spirit
            [questKeys.preQuestSingle] = {98340,98393},
            [questKeys.exclusiveTo] = {98341,98394},
            [questKeys.nextQuestInChain] = 98342,
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98407] = { -- Show of Force
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestSingle] = {244},
        },
        [98417] = { -- Vengeful Trail
            [questKeys.nextQuestInChain] = 98418,
        },
        [98418] = { -- Shared Fury
            [questKeys.preQuestSingle] = {98417},
        },
        [98424] = { -- Fizsprocket's Notes
            [questKeys.nextQuestInChain] = 98427,
            [questKeys.sourceItemId] = 281031,
        },
        [98427] = { -- Ceasing Operations
            [questKeys.preQuestSingle] = {98424},
        },
        [98430] = { -- The Longwalkers
            [questKeys.triggerEnd] = {"Escort Perith Stormhoof out of Palemane Rock", {[zoneIDs.MULGORE] = {{37.19,64.62}}}},
        },
        [98435] = { -- Thunderhorn's Report
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {760},
        },
        [98461] = { -- Unrequited Love
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.nextQuestInChain] = 305,
            [questKeys.breadcrumbForQuestId] = 305,
        },
        [98462] = { -- Shroud of the Winter Wilds
            [questKeys.name] = "Shroud of the Winter Wilds",
            [questKeys.preQuestSingle] = {92859},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98476] = { -- More Unstable Magic
            [questKeys.preQuestSingle] = {98477},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.requiredMaxRep] = {factionIDs.EARTHEN_RING_FOREVER, 9000},
        },
        [98477] = { -- Unstable Magic
            [questKeys.nextQuestInChain] = 98476,
        },
        [98517] = { -- Call of Fire
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.SHAMAN,
            [questKeys.breadcrumbForQuestId] = 97243, -- to be tested
            [questKeys.nextQuestInChain] = 97243,
        },
        [98529] = { -- Junkboxes Needed
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [98545] = { -- Leonid's Letter
            [questKeys.preQuestSingle] = {96896},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [98574] = { -- Hallowed Memorandum
            [questKeys.preQuestSingle] = {179},
        },
        [98575] = { -- Tainted Tablet
            [questKeys.preQuestSingle] = {788},
        },
        [98576] = { -- Glyphic Parchment
            [questKeys.preQuestSingle] = {788},
        },
        [98581] = { -- Archaic Rune
            [questKeys.preQuestSingle] = {179},
        },
        [98601] = { -- A Difficult Path
            [questKeys.preQuestSingle] = {364},
        },
        [98685] = { -- Libram of Binding
            [questKeys.startedBy] = {{14368}},
            [questKeys.finishedBy] = {{14368}},
            [questKeys.requiredLevel] = 54,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.DIRE_MAUL,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
            [questKeys.preQuestSingle] = {7481,7482},
            [questKeys.reputationReward] = {{factionIDs.SHEN_DRALAR,200}},
        },
        [98731] = { -- Blessings of the Great Cat Spirit
            [questKeys.preQuestSingle] = {98396},
            [questKeys.exclusiveTo] = {98738,98739},
            [questKeys.nextQuestInChain] = 98397,
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98738] = { -- Blessings of the Great Windborne Cat Spirit
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.preQuestSingle] = {98404},
            [questKeys.exclusiveTo] = {98731,98739},
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98739] = { -- Blessings of the Great Cat Spirit
            [questKeys.preQuestSingle] = {98342},
            [questKeys.exclusiveTo] = {98731,98738},
            [questKeys.nextQuestInChain] = 98362,
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.DRUID,
        },
        [98815] = { -- Highland Hides
            [questKeys.preQuestSingle] = {484},
        },
        [98823] = { -- Earthen Echo
            [questKeys.preQuestSingle] = {95664},
        },
        [98824] = { -- Prehistoric Prism
            [questKeys.preQuestSingle] = {95810},
        },
        [98887] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to a Horde Warbringer outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 150}},
            [questKeys.exclusiveTo] = {98889,98891,98893},
            [questKeys.requiredMaxLevel] = 39,
        },
        [98888] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 100}},
            [questKeys.preQuestSingle] = {98887,98889,98891,98893},
            [questKeys.requiredMaxLevel] = 39,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98889] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to a Horde Warbringer outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 150}},
            [questKeys.exclusiveTo] = {98887,98891,98893},
            [questKeys.requiredMaxLevel] = 49,
        },
        [98890] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 100}},
            [questKeys.preQuestSingle] = {98887,98889,98891,98893},
            [questKeys.requiredMaxLevel] = 49,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98891] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 59,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to a Horde Warbringer outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 150}},
            [questKeys.exclusiveTo] = {98887,98889,98893},
            [questKeys.requiredMaxLevel] = 59,
        },
        [98892] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 59,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 100}},
            [questKeys.preQuestSingle] = {98887,98889,98891,98893},
            [questKeys.requiredMaxLevel] = 59,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98893] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to a Horde Warbringer outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 150}},
            [questKeys.exclusiveTo] = {98887,98889,98891},
        },
        [98894] = { -- Conflict at Darkspear Islands
            [questKeys.name] = "Conflict at Darkspear Islands",
            [questKeys.startedBy] = {{15350}},
            [questKeys.finishedBy] = {{15350}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 100}},
            [questKeys.preQuestSingle] = {98887,98889,98891,98893},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98895] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to an Alliance Brigadier General outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 150}},
            [questKeys.exclusiveTo] = {98897,98899,98901},
            [questKeys.requiredMaxLevel] = 39,
        },
        [98896] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 100}},
            [questKeys.preQuestSingle] = {98895,98897,98899,98901},
            [questKeys.requiredMaxLevel] = 39,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98897] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to an Alliance Brigadier General outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 150}},
            [questKeys.exclusiveTo] = {98895,98899,98901},
            [questKeys.requiredMaxLevel] = 49,
        },
        [98898] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 100}},
            [questKeys.preQuestSingle] = {98895,98897,98899,98901},
            [questKeys.requiredMaxLevel] = 49,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98899] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 59,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to an Alliance Brigadier General outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 150}},
            [questKeys.exclusiveTo] = {98895,98897,98901},
            [questKeys.requiredMaxLevel] = 59,
        },
        [98900] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 59,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 100}},
            [questKeys.preQuestSingle] = {98895,98897,98899,98901},
            [questKeys.requiredMaxLevel] = 59,
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98901] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Bring 3 Darkspear Islands Marks of Honor to an Alliance Brigadier General outside the battlegrounds."},
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 150}},
            [questKeys.exclusiveTo] = {98895,98897,98899},
        },
        [98902] = { -- Darkspear Islands Clash
            [questKeys.name] = "Darkspear Islands Clash",
            [questKeys.startedBy] = {{15351}},
            [questKeys.finishedBy] = {{15351}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectives] = {nil, nil, {{274895}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 100}},
            [questKeys.preQuestSingle] = {98895,98897,98899,98901},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [98903] = { -- The Battle for Darkspear Islands!
            [questKeys.name] = "The Battle for Darkspear Islands!",
            [questKeys.startedBy] = {{275273}},
            [questKeys.finishedBy] = {{275273}},
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Win a Darkspear Islands battleground and return back to Brelinda McFarry at Northwatch Hold."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 200}},
            [questKeys.exclusiveTo] = {98904,98905},
            [questKeys.requiredMaxLevel] = 39,
        },
        [98904] = { -- The Battle for Darkspear Islands!
            [questKeys.name] = "The Battle for Darkspear Islands!",
            [questKeys.startedBy] = {{275273}},
            [questKeys.finishedBy] = {{275273}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Win a Darkspear Islands battleground and return back to Brelinda McFarry at Northwatch Hold."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 200}},
            [questKeys.exclusiveTo] = {98903,98905},
            [questKeys.requiredMaxLevel] = 49,
        },
        [98905] = { -- The Battle for Darkspear Islands!
            [questKeys.name] = "The Battle for Darkspear Islands!",
            [questKeys.startedBy] = {{275273}},
            [questKeys.finishedBy] = {{275273}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectivesText] = {"Win a Darkspear Islands battleground and return back to Brelinda McFarry at Northwatch Hold."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 200}},
            [questKeys.exclusiveTo] = {98903,98904},
        },
        [98906] = { -- The Battle for Darkspear Islands!
            [questKeys.name] = "The Battle for Darkspear Islands!",
            [questKeys.startedBy] = {{275276}},
            [questKeys.finishedBy] = {{275276}},
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Win a Darkspear Islands battleground and return back to Nizook Boof at The Merchant Coast."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 200}},
            [questKeys.exclusiveTo] = {98907,98908},
            [questKeys.requiredMaxLevel] = 39,
        },
        [98907] = { -- The Battle for Darkspear Islands!
            [questKeys.name] = "The Battle for Darkspear Islands!",
            [questKeys.startedBy] = {{275276}},
            [questKeys.finishedBy] = {{275276}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Win a Darkspear Islands battleground and return back to Nizook Boof at The Merchant Coast."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 200}},
            [questKeys.exclusiveTo] = {98906,98908},
            [questKeys.requiredMaxLevel] = 49,
        },
        [98908] = { -- The Battle for Darkspear Islands!
            [questKeys.name] = "The Battle for Darkspear Islands!",
            [questKeys.startedBy] = {{275276}},
            [questKeys.finishedBy] = {{275276}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectivesText] = {"Win a Darkspear Islands battleground and return back to Nizook Boof at The Merchant Coast."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 200}},
            [questKeys.exclusiveTo] = {98906,98907},
        },
        [98910] = { -- Darkspear's Basic Care Package
            [questKeys.name] = "Darkspear's Basic Care Package",
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.DARKSPEAR_RAIDERS,3000}}, -- big assumption here. update when confirmed/disproved
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THE_DEFILERS, 10}},
            [questKeys.exclusiveTo] = {98911,98912}, -- mirroring the behavior for the other Care Package quests
            [questKeys.requiredMaxLevel] = 39,
            [questKeys.requiredMinRep] = {factionIDs.DARKSPEAR_RAIDERS, 3000}, -- big assumption here. update when confirmed/disproved
        },
        [98911] = { -- Darkspear's Standard Care Package
            [questKeys.name] = "Darkspear's Standard Care Package",
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.DARKSPEAR_RAIDERS,3000}}, -- big assumption here. update when confirmed/disproved
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THE_DEFILERS, 10}},
            [questKeys.exclusiveTo] = {98910,98912}, -- mirroring the behavior for the other Care Package quests
            [questKeys.requiredMaxLevel] = 49,
            [questKeys.requiredMinRep] = {factionIDs.DARKSPEAR_RAIDERS, 3000}, -- big assumption here. update when confirmed/disproved
        },
        [98912] = { -- Darkspear's Advanced Care Package
            [questKeys.name] = "Darkspear's Advanced Care Package",
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.DARKSPEAR_RAIDERS,3000}}, -- big assumption here. update when confirmed/disproved
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THE_DEFILERS, 10}},
            [questKeys.exclusiveTo] = {98910,98911}, -- mirroring the behavior for the other Care Package quests
            [questKeys.requiredMinRep] = {factionIDs.DARKSPEAR_RAIDERS, 3000}, -- big assumption here. update when confirmed/disproved
        },
        [98913] = { -- Theramore Basic Care Package
            [questKeys.name] = "Theramore Basic Care Package",
            [questKeys.requiredLevel] = 30,
            [questKeys.questLevel] = 39,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.THERAMORE_EXPEDITIONARY_FORCE,3000}}, -- big assumption here. update when confirmed/disproved
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THE_LEAGUE_OF_ARATHOR, 10}},
            [questKeys.exclusiveTo] = {98914,98915}, -- mirroring the behavior for the other Care Package quests
            [questKeys.requiredMaxLevel] = 39,
            [questKeys.requiredMinRep] = {factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 3000}, -- big assumption here. update when confirmed/disproved
        },
        [98914] = { -- Darkspear's Standard Care Package
            [questKeys.name] = "Darkspear's Standard Care Package",
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 49,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.THERAMORE_EXPEDITIONARY_FORCE,3000}}, -- big assumption here. update when confirmed/disproved
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THE_LEAGUE_OF_ARATHOR, 10}},
            [questKeys.exclusiveTo] = {98913,98915}, -- mirroring the behavior for the other Care Package quests
            [questKeys.requiredMaxLevel] = 49,
            [questKeys.requiredMinRep] = {factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 3000}, -- big assumption here. update when confirmed/disproved
        },
        [98915] = { -- Darkspear's Advanced Care Package
            [questKeys.name] = "Darkspear's Advanced Care Package",
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {nil,nil,nil,{factionIDs.THERAMORE_EXPEDITIONARY_FORCE,3000}}, -- big assumption here. update when confirmed/disproved
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.reputationReward] = {{factionIDs.THE_LEAGUE_OF_ARATHOR, 10}},
            [questKeys.exclusiveTo] = {98913,98914}, -- mirroring the behavior for the other Care Package quests
            [questKeys.requiredMinRep] = {factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 3000}, -- big assumption here. update when confirmed/disproved
        },
        [98916] = { -- Take Full Control
            [questKeys.name] = "Take Full Control",
            [questKeys.startedBy] = {{275276}},
            [questKeys.finishedBy] = {{275276}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Win in Darkspear Islands while holding all four bases at the same time, then return to Nizook Boof at The Merchant Coast."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.requiredMinRep] = {factionIDs.DARKSPEAR_RAIDERS, 42000}, -- big assumption here. update when confirmed/disproved
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 200}},
        },
        [98917] = { -- Darkspear Island Domination
            [questKeys.name] = "Darkspear Island Domination",
            [questKeys.startedBy] = {{275273}},
            [questKeys.finishedBy] = {{275273}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Win in Darkspear Islands while holding all four bases at the same time, then return to Brelinda McFarry at Northwatch Hold."},
            [questKeys.objectives] = {{{275188}}},
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.requiredMinRep] = {factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 42000}, -- big assumption here. update when confirmed/disproved
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 200}},
        },
        [98918] = { -- Conquering the Isles
            [questKeys.startedBy] = {{275273}},
            [questKeys.finishedBy] = {{275273}},
            [questKeys.requiredLevel] = 50,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.requiredMinRep] = {factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 3000}, -- big assumption here. update when confirmed/disproved
            [questKeys.reputationReward] = {{factionIDs.THERAMORE_EXPEDITIONARY_FORCE, 200}},
        },
        [98919] = { -- Conquering the Island
            [questKeys.startedBy] = {{275276}},
            [questKeys.finishedBy] = {{275276}},
            [questKeys.requiredLevel] = 50,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = zoneIDs.DARKSPEAR_ISLANDS,
            [questKeys.requiredMinRep] = {factionIDs.DARKSPEAR_RAIDERS, 3000}, -- big assumption here. update when confirmed/disproved
            [questKeys.reputationReward] = {{factionIDs.DARKSPEAR_RAIDERS, 200}},
        },
        [98969] = { -- The Eyes of the Spire
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN + classIDs.WARLOCK + classIDs.WARRIOR,
            [questKeys.objectives] = {nil,nil,{{279033},{285808},{285868}}},
            [questKeys.objectivesText] = {"Travel to Blackrock Spire and collect the Eye of Blackhand and Eye of Drakkisath for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [98970] = { -- The Eyes of the Spire
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.HUNTER + classIDs.MAGE,
            [questKeys.objectives] = {nil,nil,{{285808},{285868},{279031}}},
            [questKeys.objectivesText] = {"Travel to Blackrock Spire and collect the Eye of Blackhand and Eye of Drakkisath for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [98974] = { -- The Eyes of the Spire
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE + classIDs.PALADIN + classIDs.PRIEST,
            [questKeys.objectives] = {nil,nil,{{279032},{285808},{285868}}},
            [questKeys.objectivesText] = {"Travel to Blackrock Spire and collect the Eye of Blackhand and Eye of Drakkisath for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [98979] = { -- The Weight of the World
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE + classIDs.PALADIN + classIDs.PRIEST,
            [questKeys.objectives] = {nil,nil,{{279029},{285872},{285873}}},
            [questKeys.objectivesText] = {"Travel to Stratholme and collect the Mantle of The Grand Crusader and the Shattered Pauldron of Rivendare for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [98981] = { -- The Weight of the World
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN + classIDs.WARLOCK + classIDs.WARRIOR,
            [questKeys.objectives] = {nil,nil,{{279030},{285872},{285873}}},
            [questKeys.objectivesText] = {"Travel to Stratholme and collect the Mantle of The Grand Crusader and the Shattered Pauldron of Rivendare for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99004] = { -- The Weight of the World
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.HUNTER + classIDs.MAGE,
            [questKeys.objectives] = {nil,nil,{{279028},{285872},{285873}}},
            [questKeys.objectivesText] = {"Travel to Stratholme and collect the Mantle of The Grand Crusader and the Shattered Pauldron of Rivendare for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99008] = { -- Blood Pact
            [questKeys.name] = "Blood Pact",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.HUNTER + classIDs.MAGE,
            [questKeys.objectives] = {nil,nil,{{279034},{285949}}},
            [questKeys.objectivesText] = {"Travel to Dire Maul and retrieve the Blood of Immol'thar."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99010] = { -- Blood Pact
            [questKeys.name] = "Blood Pact",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE + classIDs.PALADIN + classIDs.PRIEST,
            [questKeys.objectives] = {nil,nil,{{279035},{285949}}},
            [questKeys.objectivesText] = {"Travel to Dire Maul and retrieve the Blood of Immol'thar."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99015] = { -- Blood Pact
            [questKeys.name] = "Blood Pact",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN + classIDs.WARLOCK + classIDs.WARRIOR,
            [questKeys.objectives] = {nil,nil,{{279036},{285949}}},
            [questKeys.objectivesText] = {"Travel to Dire Maul and retrieve the Blood of Immol'thar."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99019] = { -- Heart of Flesh, Heart of Stone
            [questKeys.name] = "Heart of Flesh, Heart of Stone",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN + classIDs.WARLOCK + classIDs.WARRIOR,
            [questKeys.objectives] = {nil,nil,{{279026},{285951},{285952}}},
            [questKeys.objectivesText] = {"Travel to the Shaper's Terrace and collect the Matriarch's Beating Heart and the Stone Heart of the Watcher for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99020] = { -- Heart of Flesh, Heart of Stone
            [questKeys.name] = "Heart of Flesh, Heart of Stone",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.HUNTER + classIDs.MAGE,
            [questKeys.objectives] = {nil,nil,{{279024},{285951},{285952}}},
            [questKeys.objectivesText] = {"Travel to the Shaper's Terrace and collect the Matriarch's Beating Heart and the Stone Heart of the Watcher for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99025] = { -- Heart of Flesh, Heart of Stone
            [questKeys.name] = "Heart of Flesh, Heart of Stone",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE + classIDs.PALADIN + classIDs.PRIEST,
            [questKeys.objectives] = {nil,nil,{{279025},{285951},{285952}}},
            [questKeys.objectivesText] = {"Travel to the Shaper's Terrace and collect the Matriarch's Beating Heart and the Stone Heart of the Watcher for Loren Ravenlock."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99027] = { -- A Kingly Tribute
            [questKeys.name] = "A Kingly Tribute",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN + classIDs.WARLOCK + classIDs.WARRIOR,
            [questKeys.objectives] = {nil,nil,{{279039},{285953}}},
            [questKeys.objectivesText] = {"Travel to Dire Maul and recover the Crown Jewels of Eldre'Thalas from the Gordok Tribute Chest."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99030] = { -- A Kingly Tribute
            [questKeys.name] = "A Kingly Tribute",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE + classIDs.PALADIN + classIDs.PRIEST,
            [questKeys.objectives] = {nil,nil,{{279038},{285953}}},
            [questKeys.objectivesText] = {"Travel to Dire Maul and recover the Crown Jewels of Eldre'Thalas from the Gordok Tribute Chest."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99033] = { -- A Kingly Tribute
            [questKeys.name] = "A Kingly Tribute",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.HUNTER + classIDs.MAGE,
            [questKeys.objectives] = {nil,nil,{{279037},{285953}}},
            [questKeys.objectivesText] = {"Travel to Dire Maul and recover the Crown Jewels of Eldre'Thalas from the Gordok Tribute Chest."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99036] = { -- The Path of Frost
            [questKeys.name] = "The Path of Frost",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.SHAMAN + classIDs.WARLOCK + classIDs.WARRIOR,
            [questKeys.objectives] = {nil,nil,{{279042},{285960},{285962}}},
            [questKeys.objectivesText] = {"Travel to Scholomance and retrieve an Everfrost Sample and Gandling's Signet Ring."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99039] = { -- The Path of Frost
            [questKeys.name] = "The Path of Frost",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.ROGUE + classIDs.PALADIN + classIDs.PRIEST,
            [questKeys.objectives] = {nil,nil,{{279041},{285960},{285962}}},
            [questKeys.objectivesText] = {"Travel to Scholomance and retrieve an Everfrost Sample and Gandling's Signet Ring."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99042] = { -- The Path of Frost
            [questKeys.name] = "The Path of Frost",
            [questKeys.startedBy] = {{268044}},
            [questKeys.finishedBy] = {{268044}},
            [questKeys.requiredLevel] = 60,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.DRUID + classIDs.HUNTER + classIDs.MAGE,
            [questKeys.objectives] = {nil,nil,{{279040},{285960},{285962}}},
            [questKeys.objectivesText] = {"Travel to Scholomance and retrieve an Everfrost Sample and Gandling's Signet Ring."},
            [questKeys.zoneOrSort] = zoneIDs.MOUNT_HYJAL,
        },
        [99046] = { -- The Lost Runner
            [questKeys.breadcrumbForQuestId] = 99047,
            [questKeys.nextQuestInChain] = 99047,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99047] = { -- Not Dead Yet
            [questKeys.breadcrumbs] = {99046},
            [questKeys.nextQuestInChain] = 99050,
        },
        [99048] = { -- A Missing Hand
            [questKeys.nextQuestInChain] = 99049,
        },
        [99049] = { -- Threat from Below
            [questKeys.preQuestSingle] = {99048},
            [questKeys.nextQuestInChain] = 99051,
        },
        [99050] = { -- The Great Tree Provides
            [questKeys.preQuestSingle] = {99047},
            [questKeys.objectives] = {nil,nil,{{286017},{3371},{159}}},
            [questKeys.nextQuestInChain] = 99073,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99051] = { -- Threat from Below
            [questKeys.preQuestSingle] = {99049},
            [questKeys.nextQuestInChain] = 99052,
        },
        [99052] = { -- Threat from Below
            [questKeys.preQuestSingle] = {99051},
        },
        [99053] = { -- Escaping Ban'ethil
            [questKeys.triggerEnd] = {"Escort Lynessa Duskblossom out of Ban'ethil", {[zoneIDs.TELDRASSIL] = {{43.08,51.65}}}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99073] = { -- Easing Suffering
            [questKeys.preQuestSingle] = {99050},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99079] = { -- Longwalker Malah
            [questKeys.nextQuestInChain] = 99081,
        },
        [99080] = { -- Drive Them Out
            [questKeys.preQuestSingle] = {99101},
            [questKeys.nextQuestInChain] = 99082,
        },
        [99081] = { -- Grim Tidings
            [questKeys.preQuestSingle] = {99079},
            [questKeys.nextQuestInChain] = 99101,
        },
        [99082] = { -- The High Chieftain
            [questKeys.preQuestSingle] = {99080},
        },
        [99101] = { -- Our Ancient Enemy
            [questKeys.preQuestSingle] = {99081},
            [questKeys.nextQuestInChain] = 99080,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [99108] = { -- Sparring Match
            [questKeys.objectives] = {{{10721}}},
        },
        [99123] = { -- Lost in the Shadows
            [questKeys.triggerEnd] = {"Escort Pal'juh out of Kolkar Crag.", {[zoneIDs.DUROTAR] = {{51.41,79.29}}}},
        },
        [99127] = { -- A Net Disaster
            [questKeys.nextQuestInChain] = 99128,
        },
        [99128] = { -- Slimy Menace
            [questKeys.preQuestSingle] = {99127},
            [questKeys.nextQuestInChain] = 99129,
        },
        [99129] = { -- A Man About a Murloc
            [questKeys.preQuestSingle] = {99128},
            [questKeys.nextQuestInChain] = 99130,
        },
        [99130] = { -- An Enticing Offer
            [questKeys.objectives] = {nil,nil,{{286215},{286214}}},
            [questKeys.preQuestSingle] = {99129},
            [questKeys.nextQuestInChain] = 99131,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99131] = { -- Baited for Success
            [questKeys.preQuestSingle] = {99130},
        },
        [99134] = { -- Discipline
            [questKeys.objectives] = {nil,nil,nil,nil,{{{1495,1496,1519,1652,1735,1736,1737,1738,1739,1740,1741,1742,1743,1744,1745,1746,2209,2210,5725,251001,257655,272101,275103},1495,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99141] = { -- Patience
            [questKeys.objectives] = {nil,nil,{{286200,nil,Questie.ICON_TYPE_TALK},{286201,nil,Questie.ICON_TYPE_TALK},{286202,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99142] = { -- Tomb Weed
            [questKeys.preQuestSingle] = {5482},
        },
        [99144] = { -- Seeking Refuge
            [questKeys.triggerEnd] = {"Escort Bareth Dawnstone out of Crusader's Outpost", {[zoneIDs.TIRISFAL_GLADES] = {{39,48.75}}}},
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [99145] = { -- A Winter Veil Gift
            [questKeys.name] = "A Winter Veil Gift",
            [questKeys.startedBy] = {nil,{694801}},
            [questKeys.finishedBy] = {nil,{694801}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 1,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = sortKeys.SEASONAL,
        },
        [99152] = { -- As Above, So Below
            [questKeys.preQuestSingle] = {96896},
        },
        [99153] = { -- The One That Got Away
            [questKeys.preQuestSingle] = {96896},
        },
        [99156] = { -- Rear Guard Patrol
            [questKeys.preQuestSingle] = {356},
            [questKeys.nextQuestInChain] = 92422,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [99158] = { -- Dawn in the Mountains
            [questKeys.breadcrumbForQuestId] = 99159,
            [questKeys.nextQuestInChain] = 99159,
        },
        [99159] = { -- Finding Warmth
            [questKeys.breadcrumbs] = {99158},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99160] = { -- Rime's Wrath
            [questKeys.preQuestSingle] = {99159},
            [questKeys.nextQuestInChain] = 99161,
        },
        [99161] = { -- Rime's Wrath
            [questKeys.preQuestSingle] = {99160},
        },
        [99162] = { -- Treacherous Cold
            [questKeys.preQuestSingle] = {99159},
            [questKeys.objectives] = {nil,nil,{{286360},{286359},{286358}}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99191] = { -- A Donation of Wool
            [questKeys.requiredLevel] = 12,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99192] = { -- A Donation of Silk
            [questKeys.name] = "A Donation of Silk",
            [questKeys.requiredLevel] = 26,
            [questKeys.questLevel] = 60,
            [questKeys.finishedBy] = {{276170}},
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
        },
        [99193] = { -- A Donation of Mageweave
            [questKeys.name] = "A Donation of Mageweave",
            [questKeys.finishedBy] = {{276170}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.objectives] = {nil,nil,{{4338}}},
        },
        [99194] = { -- A Donation of Runecloth
            [questKeys.name] = "A Donation of Runecloth",
            [questKeys.startedBy] = {{276170}},
            [questKeys.finishedBy] = {{276170}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestGroup] = {99191,99192,99193},
            [questKeys.nextQuestInChain] = 99195,
            [questKeys.objectives] = {nil,nil,{{14047}}},
            [questKeys.zoneOrSort] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [99195] = { -- Additional Runecloth
            [questKeys.name] = "Additional Runecloth",
            [questKeys.startedBy] = {{276170}},
            [questKeys.finishedBy] = {{276170}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestSingle] = {99194},
            [questKeys.objectives] = {nil,nil,{{14047}}},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [99196] = { -- A Donation of Wool
            [questKeys.requiredLevel] = 12,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [99197] = { -- A Donation of Silk
            [questKeys.requiredLevel] = 26,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
        },
        [99198] = { -- A Donation of Mageweave
            [questKeys.name] = "A Donation of Mageweave",
            [questKeys.startedBy] = {{276171}},
            [questKeys.finishedBy] = {{276171}},
            [questKeys.requiredLevel] = 40,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.objectives] = {nil,nil,{{4338}}},
        },
        [99199] = { -- A Donation of Runecloth
            [questKeys.name] = "A Donation of Runecloth",
            [questKeys.startedBy] = {{276171}},
            [questKeys.finishedBy] = {{276171}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestGroup] = {99196,99197,99198},
            [questKeys.nextQuestInChain] = 99200,
            [questKeys.objectives] = {nil,nil,{{14047}}},
        },
        [99200] = { -- Additional Runecloth
            [questKeys.name] = "Additional Runecloth",
            [questKeys.startedBy] = {{276171}},
            [questKeys.finishedBy] = {{276171}},
            [questKeys.requiredLevel] = 50,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.preQuestSingle] = {99199},
            [questKeys.objectives] = {nil,nil,{{14047}}},
            [questKeys.specialFlags] = specialFlags.REPEATABLE,
        },
        [99201] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.TROLL,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{7953,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99202] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{3690,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99203] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.objectives] = {{{265756,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99204] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.ORC,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{4752,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99205] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{4753,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99206] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{4732,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99207] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.GNOME,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{7954,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99208] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.UNDEAD,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{4773,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99209] = { -- Swift as the Wind
            [questKeys.requiredRaces] = raceIDs.DWARF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectives] = {{{4772,nil,Questie.ICON_TYPE_TALK}}},
        },
        [99210] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.DWARF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276737,nil,Questie.ICON_TYPE_INTERACT},{276779,nil,Questie.ICON_TYPE_INTERACT},{276783,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99211] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.UNDEAD,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276793,nil,Questie.ICON_TYPE_INTERACT},{276797,nil,Questie.ICON_TYPE_INTERACT},{276796,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99212] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.GNOME,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.startedBy] = {{7955}},
            [questKeys.finishedBy] = {{7955}},
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276734,nil,Questie.ICON_TYPE_INTERACT},{276735,nil,Questie.ICON_TYPE_INTERACT},{276736,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99213] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276785,nil,Questie.ICON_TYPE_INTERACT},{276786,nil,Questie.ICON_TYPE_INTERACT},{276787,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99214] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.NIGHT_ELF,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276730,nil,Questie.ICON_TYPE_INTERACT},{276731,nil,Questie.ICON_TYPE_INTERACT},{276732,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99215] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.ORC,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276833,nil,Questie.ICON_TYPE_INTERACT},{276805,nil,Questie.ICON_TYPE_INTERACT},{276832,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99216] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.SKYBORNE_ALLIANCE + raceIDs.SKYBORNE_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{265762,nil,Questie.ICON_TYPE_INTERACT},{265761,nil,Questie.ICON_TYPE_INTERACT},{265760,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99217] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.TAUREN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276877,nil,Questie.ICON_TYPE_INTERACT},{276876,nil,Questie.ICON_TYPE_INTERACT},{276879,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99218] = { -- An Epic Ride
            [questKeys.requiredRaces] = raceIDs.TROLL,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276803,nil,Questie.ICON_TYPE_INTERACT},{276800,nil,Questie.ICON_TYPE_INTERACT},{276801,nil,Questie.ICON_TYPE_INTERACT}}},
        },
        [99233] = { -- Brawl at the Maul
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = 3217, -- The Maul
        },
        [99234] = { -- Brawl at the Maul
            [questKeys.startedBy] = {nil,nil,{277558}},
            [questKeys.finishedBy] = {{14395}},
            [questKeys.requiredLevel] = 55,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.zoneOrSort] = 3217, -- The Maul
        },
        [99257] = { -- A Heart of Crystal
            [questKeys.preQuestSingle] = {93394},
            [questKeys.nextQuestInChain] = 99258,
        },
        [99258] = { -- Mana Mania
            [questKeys.preQuestSingle] = {99257},
            [questKeys.extraObjectives] = {{nil, Questie.ICON_TYPE_OBJECT, l10n("Throw the Depleted Crystal Heart into it"), 0, {{"monster", 264149}}}},
        },
        [99260] = { -- Fillion's Mission
            [questKeys.preQuestSingle] = {92850},
            [questKeys.nextQuestInChain] = 92840,
        },
        [99267] = { -- An Unfortunate End
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.zoneOrSort] = zoneIDs.DUSKWOOD,
        },
        [99326] = { -- Your First Horse
            [questKeys.exclusiveTo] = {95511,96982,96989,96994,96996,96997,97017,97045,97046,97171,97446,98166},
            [questKeys.requiredSpell] = 33388,
            [questKeys.objectives] = {{{276789,nil,Questie.ICON_TYPE_INTERACT},{276788,nil,Questie.ICON_TYPE_INTERACT},{276790,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
        },
        [99366] = { -- An Epic Ride
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276888,nil,Questie.ICON_TYPE_INTERACT},{276890,nil,Questie.ICON_TYPE_INTERACT},{276889,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.zoneOrSort] = zoneIDs.ELWYNN_FOREST,
        },
        [99367] = { -- An Epic Ride
            [questKeys.startedBy] = {{2357}},
            [questKeys.finishedBy] = {{2357}},
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.HUMAN,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.requiredSpell] = 33391,
            [questKeys.objectives] = {{{276891,nil,Questie.ICON_TYPE_INTERACT},{276893,nil,Questie.ICON_TYPE_INTERACT},{276892,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.zoneOrSort] = zoneIDs.ELWYNN_FOREST,
        },
        [99411] = { -- Kyle's Gone Missing!
            [questKeys.name] = "Kyle's Gone Missing!",
            [questKeys.startedBy] = {{277182}},
            [questKeys.finishedBy] = {{277182}},
            [questKeys.requiredLevel] = 5,
            [questKeys.questLevel] = 7,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Ahab Wheathoof at Bloodhoof Village in Mulgore wants you to feed his prized puppy, Kyle the Frenzied.","","Feed Kyle Tender Strider Meat and return to Ahab Wheathoof."},
            [questKeys.objectives] = {{{277154,nil,Questie.ICON_TYPE_INTERACT}}},
            [questKeys.zoneOrSort] = zoneIDs.MULGORE,
            [questKeys.requiredSourceItems] = {287505},
            [questKeys.questFlags] = 8,
            [questKeys.reputationReward] = {{factionIDs.THUNDER_BLUFF, 100}},
        },
        [99435] = { -- The Great Masquerade
            [questKeys.requiredLevel] = 50,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.preQuestSingle] = {6402},
            [questKeys.exclusiveTo] = {6403},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [99600] = { -- The Darkness Below
            [questKeys.startedBy] = {{278025}},
            [questKeys.finishedBy] = {{278025}},
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {93314},
            [questKeys.nextQuestInChain] = 99602,
            [questKeys.objectives] = {{{250078}}},
        },
        [99602] = { -- The Wild King Must Die
            [questKeys.startedBy] = {{278025}},
            [questKeys.finishedBy] = {{278025}},
            [questKeys.requiredLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.NONE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.preQuestSingle] = {99600},
            [questKeys.objectives] = {{{250079}}},
        },
        [100246] = { -- Delivering the News
            [questKeys.name] = "Delivering the News",
            [questKeys.requiredLevel] = 60,
        },
        [100282] = { -- Again Into the Great Ossuary
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.PALADIN,
        },
        [100298] = { -- An Unfortunate End
            [questKeys.requiredLevel] = 60,
            [questKeys.zoneOrSort] = sortKeys.PALADIN,
        },
        [100360] = { -- You're Hired!
            [questKeys.name] = "You're Hired!",
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Complete 3 shipments by delivering stocked crates to Marcy Baker at Three Corners in Redridge Mountains."},
            [questKeys.objectives] = {{{256390,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY, 3000}},
            [questKeys.preQuestSingle] = {98247},
            [questKeys.nextQuestInChain] = 100362,
        },
        [100361] = { -- You're Hired!
            [questKeys.name] = "You're Hired!",
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Complete 3 shipments by delivering stocked crates to Dokimi at the Durotar Supply and Logistics trade hub near the Crossroads in the Barrens."},
            [questKeys.objectives] = {{{256386,nil,Questie.ICON_TYPE_TALK}}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS, 3000}},
            [questKeys.preQuestSingle] = {98248},
            [questKeys.nextQuestInChain] = 100363,
        },
        [100362] = { -- Special Deliveries
            [questKeys.name] = "Special Deliveries",
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_ALLIANCE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Fulfill 3 Craftsman's Writs for customers across the world, then return to Marcy Baker at Three Corners in Redridge Mountains."},
            [questKeys.objectives] = {{{256390,nil,Questie.ICON_TYPE_TALK}}}, -- not placing 150 NPCs here.
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY, 4000}},
            [questKeys.preQuestSingle] = {100360},
        },
        [100363] = { -- Special Deliveries
            [questKeys.name] = "Special Deliveries",
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.requiredLevel] = 1,
            [questKeys.questLevel] = 60,
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.NONE,
            [questKeys.objectivesText] = {"Fulfill 3 Craftsman's Writs for customers across the world, then return to Dokimi at the Durotar Supply and Logistics trade hub near the Crossroads in the Barrens."},
            [questKeys.objectives] = {{{256386,nil,Questie.ICON_TYPE_TALK}}}, -- not placing 150 NPCs here.
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS, -- blizzard most likely forgot to place this one in The Barrens
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS, 4000}},
            [questKeys.preQuestSingle] = {100361},
        },
    }
end

-- Dynamic Corrections: selected from character/game facts such as faction, race or class.
-- These override legacy Dynamic Corrections and all Static Corrections at query time.
function ForeverQuestFixes:LoadDynamic()
    local questKeys = QuestieDB.questKeys
    local zoneIDs = ZoneDB.zoneIDs
    local raceIDs = QuestieDB.raceKeys
    local classIDs = QuestieDB.classKeys
    local sortKeys = QuestieDB.sortKeys
    local specialFlags = QuestieDB.specialFlags
    local profKeys = QuestieProfessions.professionKeys
    local specKeys = QuestieProfessions.specializationKeys
    local factionIDs = QuestieDB.factionIDs
    local rankKeys = QuestieProfessions.rankNames
    local playerClass = UnitClassBase("player")

    local questFixesHorde = {
        [652] = { -- Breaking the Keystone
            [questKeys.nextQuestInChain] = 688,
        },
        [687] = { -- Theldurin the Lost
            [questKeys.preQuestSingle] = {688},
        },
        [1198] = { -- In Search of Thaelrid
            [questKeys.reputationReward] = {{factionIDs.ARGENT_DAWN,150}},
        },
        [2278] = { -- The Platinum Discs
            [questKeys.nextQuestInChain] = 2280,
        },
        [2741] = { -- The Super Egg-O-Matic
            [questKeys.reputationReward] = {{factionIDs.THUNDER_BLUFF, 100}},
        },
        [2747] = { -- An Extraordinary Egg
            [questKeys.reputationReward] = {{factionIDs.THUNDER_BLUFF, 10}},
        },
        [2748] = { -- A Fine Egg
            [questKeys.reputationReward] = {{factionIDs.THUNDER_BLUFF, 10}},
        },
        [2749] = { -- An Ordinary Egg
            [questKeys.reputationReward] = {{factionIDs.THUNDER_BLUFF, 10}},
        },
        [2750] = { -- A Bad Egg
            [questKeys.reputationReward] = {{factionIDs.THUNDER_BLUFF, 10}},
        },
        [2945] = { -- Grime-Encrusted Ring
            [questKeys.nextQuestInChain] = 2949,
        },
        [8978] = { -- Return to Mokvar
            [questKeys.nextQuestInChain] = ({
                ["DRUID"] = 84171,
                ["HUNTER"] = 84172,
                ["MAGE"] = 84173,
                ["PALADIN"] = 97412,
                ["PRIEST"] = 84174,
                ["ROGUE"] = 84175,
                ["SHAMAN"] = 84176,
                ["WARLOCK"] = 84177,
                ["WARRIOR"] = 84178,
            })[playerClass],
        },
        [8998] = { -- Back to the Beginning
            [questKeys.nextQuestInChain] = ({
                ["DRUID"] = 84203,
                ["HUNTER"] = 84204,
                ["MAGE"] = 84205,
                ["PALADIN"] = 97414,
                ["PRIEST"] = 84206,
                ["ROGUE"] = 84207,
                ["SHAMAN"] = 84208,
                ["WARLOCK"] = 84209,
                ["WARRIOR"] = 84210,
            })[playerClass],
        },
        [9015] = { -- The Challenge
            [questKeys.nextQuestInChain] = ({
                ["DRUID"] = 84187,
                ["HUNTER"] = 84188,
                ["MAGE"] = 84189,
                ["PALADIN"] = 97413,
                ["PRIEST"] = 84190,
                ["ROGUE"] = 84191,
                ["SHAMAN"] = 84192,
                ["WARLOCK"] = 84193,
                ["WARRIOR"] = 84194,
            })[playerClass],
        },
        [78124] = { -- Nar'thalas Almanac
            [questKeys.startedBy] = {{211022},{409496}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Nar'thalas Almanac, Vol. 74' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78127] = { -- The Dalaran Digest
            [questKeys.startedBy] = {{211022},{409501}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'The Dalaran Digest, Vol. 23' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78142] = { -- Bewitchments and Glamours
            [questKeys.startedBy] = {{211022},{409562}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Bewitchments and Glamours' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78143] = { -- Secrets of the Dreamers
            [questKeys.startedBy] = {{211022},{409692}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Secrets of the Dreamers' located just outside the Wailing Cavern dungeon and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78145] = { -- Arcanic Systems Manual
            [questKeys.startedBy] = {{211022},{409700}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Arcanic Systems Manual' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78146] = { -- Goaz Scrolls
            [questKeys.startedBy] = {{211022},{409717}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Goaz Scrolls' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78147] = { -- Crimes Against Anatomy
            [questKeys.startedBy] = {{211022},{409735}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Crimes Against Anatomy' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78148] = { -- Runes of the Sorcerer-Kings
            [questKeys.startedBy] = {{211022},{409731}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Runes of the Sorcerer-Kings' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78149] = { -- Fury of the Land
            [questKeys.startedBy] = {{211022},{409711}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Fury of the Land' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [78150] = { -- Friend of the Library
            [questKeys.startedBy] = {{211022}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79091] = { -- Archmage Antonidas: The Unabridged Autobiography
            [questKeys.startedBy] = {{211022},{386691}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Archmage Antonidas: The Unabridged Autobiography' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79092] = { -- Archmage Theocritus' Research Journal
            [questKeys.startedBy] = {{211022},{386759}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Archmage Theocritus' Research Journal' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79093] = { -- Rumi of Gnomeregan: The Collected Works
            [questKeys.startedBy] = {{211022},{408014}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Rumi of Gnomeregan: The Collected Works' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79094] = { -- The Lessons of Ta'zo
            [questKeys.startedBy] = {{211022},{405149}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'The Lessons of Ta'zo' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79095] = { -- The Apothecary's Metaphysical Primer
            [questKeys.startedBy] = {{211022},{405879}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'The Apothecary's Metaphysical Primer' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79096] = { -- Ataeric: On Arcane Curiosities
            [questKeys.startedBy] = {{211022},{410299}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Ataeric: On Arcane Curiosities' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79097] = { -- Baxtan: On Destructive Magics
            [questKeys.startedBy] = {{211022},{407566}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Baxtan: On Destructive Magics' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79535] = { -- Basilisks: Should Petrification be Feared?
            [questKeys.startedBy] = {{211022},{421526}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Basilisks: Should Petrification be Feared?' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79536] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{211022}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79947] = { -- Geomancy: The Stone-Cold Truth
            [questKeys.startedBy] = {{211022},{423895}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Geomancy: The Stone-Cold Truth' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79948] = { -- Defensive Magics 101
            [questKeys.startedBy] = {{211022},{423896}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Defensive Magics 101' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79949] = { -- A Web of Lies: Debunking Myths and Legends
            [questKeys.startedBy] = {{211022},{423897}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'A Web of Lies: Debunking Myths and Legends' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79950] = { -- Demons and You
            [questKeys.startedBy] = {{211022},{423898}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Demons and You' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79951] = { -- Mummies: A Guide to the Unsavory Undead
            [questKeys.startedBy] = {{211022},{423899}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Mummies: A Guide to the Unsavory Undead' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79952] = { -- RwlRwlRwlRwl!
            [questKeys.startedBy] = {{211022},{423900}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'RwlRwlRwlRwl!' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [79953] = { -- A Ludite's Guide to Caring for Your Demonic Pet
            [questKeys.startedBy] = {{211022},{423901}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'A Ludite's Guide to Caring for Your Demonic Pet' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81947] = { -- Sanguine Sorcery
            [questKeys.startedBy] = {{211022},{441247}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Sanguine Sorcery' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81949] = { -- Legends of the Tidesages
            [questKeys.startedBy] = {{211022},{441248}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Legends of the Tidesages' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81951] = { -- The Liminal and the Arcane
            [questKeys.startedBy] = {{211022},{441249}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'The Liminal and the Arcane' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81952] = { -- Everyday Etiquette
            [questKeys.startedBy] = {{211022},{441250}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Everyday Etiquette' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81953] = { -- Stonewrought Design
            [questKeys.startedBy] = {{211022},{441251}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Stonewrought Design' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81954] = { -- Venomous Journeys
            [questKeys.startedBy] = {{211022},{441252}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Venomous Journeys' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81955] = { -- A Mind of Metal
            [questKeys.startedBy] = {{211022},{441253}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'A Mind of Metal' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [81956] = { -- Conjurer's Codex
            [questKeys.startedBy] = {{211022},{441254}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.objectivesText] = {"Collect 'Conjurer's Codex' and bring it to Owen Thadd in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [82208] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{211022}},
            [questKeys.finishedBy] = {{211022}},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84394] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{7825}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84395] = { -- Undead Potatoes
            [questKeys.startedBy] = {{7825},{463213}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'Undead Potatoes' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84396] = { -- Magma or Lava?
            [questKeys.startedBy] = {{7825},{463206}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'Magma or Lava?' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84397] = { -- Northern Kalimdor - A Comprehensive Guide
            [questKeys.startedBy] = {{7825},{463209}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'Northern Kalimdor - A Comprehensive Guide' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84398] = { -- A Study of the Light
            [questKeys.startedBy] = {{7825},{463207}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'A Study of the Light' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84399] = { -- Ka-Boom!
            [questKeys.startedBy] = {{7825},{463214}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'Ka-Boom!' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84400] = { -- The Knight and the Lady
            [questKeys.startedBy] = {{7825},{463208}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'The Knight and the Lady' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84401] = { -- Scourge: Undead Menace or Misunderstood?
            [questKeys.startedBy] = {{7825},{463212}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'Scourge: Undead Menace or Misunderstood?' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [84402] = { -- Necromancy 101
            [questKeys.startedBy] = {{7825},{463211}},
            [questKeys.finishedBy] = {{7825}},
            [questKeys.objectivesText] = {"Collect 'Necromancy 101' and bring it to Oran Snakewrithe in Undercity."},
            [questKeys.zoneOrSort] = zoneIDs.UNDERCITY,
        },
        [91899] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91900] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91901] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91902] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91903] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91904] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91905] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91906] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [91907] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
        },
        [92867] = { -- Ground to Keep
            [questKeys.requiredRaces] = raceIDs.ALL_HORDE,
            [questKeys.requiredClasses] = classIDs.ROGUE,
            [questKeys.parentQuest] = 96786,
        },
        [93862] = { -- Crate Return
            [questKeys.startedBy] = {{256386}},
            [questKeys.finishedBy] = {{256386}},
            [questKeys.zoneOrSort] = zoneIDs.THE_BARRENS,
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,50}},
        },
        [94004] = { -- Craftsman's Writ: Elixir of Ogre's Strength
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94212] = { -- Craftsman's Writ: Elixir of Wisdom
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94213] = { -- Craftsman's Writ: Lesser Mana Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94214] = { -- Craftsman's Writ: Shadow Protection Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94215] = { -- Craftsman's Writ: Free Action Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94216] = { -- Craftsman's Writ: Elixir of Lesser Agility
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94217] = { -- Craftsman's Writ: Lesser Troll's Blood Elixir
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94218] = { -- Craftsman's Writ: Elixir of Defense
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94219] = { -- Craftsman's Writ: Draught of Water Breathing
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94220] = { -- Craftsman's Writ: Pearl-Handled Dagger
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94221] = { -- Craftsman's Writ: Golden Rod
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94222] = { -- Craftsman's Writ: Iridescent Hammer
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94223] = { -- Craftsman's Writ: Silver Skeleton Key
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94224] = { -- Craftsman's Writ: Heavy Bronze Mace
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94225] = { -- Craftsman's Writ: Rough Bronze Leggings
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94226] = { -- Craftsman's Writ: Green Iron Gauntlets
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94227] = { -- Craftsman's Writ: Big Bronze Knife
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94228] = { -- Craftsman's Writ: Green Iron Boots
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94229] = { -- Craftsman's Writ: Ornate Spyglass
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94230] = { -- Craftsman's Writ: Explosive Sheep
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94231] = { -- Craftsman's Writ: Moonsight Rifle
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94232] = { -- Craftsman's Writ: Minor Recombobulator
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94233] = { -- Craftsman's Writ: Practice Lock
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94234] = { -- Craftsman's Writ: Shadow Goggles
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94235] = { -- Craftsman's Writ: Gnomish Universal Remote
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94236] = { -- Craftsman's Writ: Big Bronze Bomb
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94237] = { -- Craftsman's Writ: Crafted Solid Shot
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94238] = { -- Craftsman's Writ: Heavy Leather Ball
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94239] = { -- Craftsman's Writ: Fine Leather Pants
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94240] = { -- Craftsman's Writ: Herbalist's Gloves
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94241] = { -- Craftsman's Writ: Dark Leather Tunic
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94242] = { -- Craftsman's Writ: Pilferer's Gloves
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94243] = { -- Craftsman's Writ: Heavy Quiver
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94244] = { -- Craftsman's Writ: Dark Leather Shoulders
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94245] = { -- Craftsman's Writ: Barbaric Gloves
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94246] = { -- Craftsman's Writ: Red Whelp Gloves
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94247] = { -- Craftsman's Writ: Lesser Wizard's Robe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94248] = { -- Craftsman's Writ: Blue Overalls
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94249] = { -- Craftsman's Writ: Azure Silk Hood
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94250] = { -- Craftsman's Writ: Small Silk Pack
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94251] = { -- Craftsman's Writ: Phoenix Pants
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94252] = { -- Craftsman's Writ: Red Woolen Boots
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94253] = { -- Craftsman's Writ: Colorful Kilt
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94254] = { -- Craftsman's Writ: Greater Adept's Robe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94255] = { -- Craftsman's Writ: Spider Silk Slippers
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,175}},
        },
        [94256] = { -- Craftsman's Writ: Frost Protection Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94257] = { -- Craftsman's Writ: Lesser Invisibility Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94258] = { -- Craftsman's Writ: Lesser Stoneshield Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94259] = { -- Craftsman's Writ: Nature Protection Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94260] = { -- Craftsman's Writ: Catseye Draught
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94261] = { -- Craftsman's Writ: Great Rage Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94262] = { -- Craftsman's Writ: Mana Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94263] = { -- Craftsman's Writ: Fire Protection Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94264] = { -- Craftsman's Writ: Shadow Oil
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94265] = { -- Craftsman's Writ: Goblin Rocket Fuel
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94266] = { -- Craftsman's Writ: Elixir of Agility
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94267] = { -- Craftsman's Writ: Wildvine Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94268] = { -- Craftsman's Writ: Steel Plate Helm
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94269] = { -- Craftsman's Writ: Inlaid Mithril Cylinder
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94270] = { -- Craftsman's Writ: Steel Weapon Chain
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94271] = { -- Craftsman's Writ: Ornate Mithril Shoulders
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94272] = { -- Craftsman's Writ: Blue Glittering Axe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94273] = { -- Craftsman's Writ: Moonsteel Broadsword
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94274] = { -- Craftsman's Writ: Golden Scale Coif
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94275] = { -- Craftsman's Writ: Solid Sharpening Stone
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94276] = { -- Craftsman's Writ: Wicked Mithril Blade
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94277] = { -- Craftsman's Writ: Truesilver Rod
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94278] = { -- Craftsman's Writ: Golden Scale Gauntlets
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94279] = { -- Craftsman's Writ: Heavy Mithril Axe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94280] = { -- Craftsman's Writ: Mechanical Dragonling
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94281] = { -- Craftsman's Writ: Advanced Target Dummy
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94282] = { -- Craftsman's Writ: Craftsman's Monocle
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94283] = { -- Craftsman's Writ: Goblin Land Mine
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94284] = { -- Craftsman's Writ: Catseye Ultra Goggles
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94285] = { -- Craftsman's Writ: Unstable Trigger
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94286] = { -- Craftsman's Writ: Flash Bomb
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94287] = { -- Craftsman's Writ: Fire Goggles
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94288] = { -- Craftsman's Writ: Mithril Frag Bomb
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94289] = { -- Craftsman's Writ: Gyromatic Micro-Adjuster
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94290] = { -- Craftsman's Writ: Mechanical Repair Kit
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94291] = { -- Craftsman's Writ: Dark Iron Bomb
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94292] = { -- Craftsman's Writ: Comfortable Leather Hat
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94293] = { -- Craftsman's Writ: Guardian Cloak
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94294] = { -- Craftsman's Writ: Dusky Bracers
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94295] = { -- Craftsman's Writ: Wild Leather Helmet
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94296] = { -- Craftsman's Writ: Wild Leather Shoulders
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94297] = { -- Craftsman's Writ: Quickdraw Quiver
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94298] = { -- Craftsman's Writ: Swift Boots
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94299] = { -- Craftsman's Writ: Nightscape Shoulders
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94300] = { -- Craftsman's Writ: Big Voodoo Mask
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94301] = { -- Craftsman's Writ: Big Voodoo Robe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94302] = { -- Craftsman's Writ: Turtle Scale Breastplate
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94303] = { -- Craftsman's Writ: Thick Leather Ammo Pouch
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94304] = { -- Craftsman's Writ: Mageweave Bag
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94305] = { -- Craftsman's Writ: Shadoweave Gloves
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94306] = { -- Craftsman's Writ: Crimson Silk Robe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94307] = { -- Craftsman's Writ: Shadoweave Robe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94308] = { -- Craftsman's Writ: Enchanted Mageweave Pouch
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94309] = { -- Craftsman's Writ: Star Belt
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94310] = { -- Craftsman's Writ: Black Mageweave Vest
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94311] = { -- Craftsman's Writ: Red Mageweave Pants
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94312] = { -- Craftsman's Writ: Orange Martial Shirt
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94313] = { -- Craftsman's Writ: White Bandit Mask
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94314] = { -- Craftsman's Writ: Cindercloth Robe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94315] = { -- Craftsman's Writ: Earthen Silk Belt
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,225}},
        },
        [94316] = { -- Craftsman's Writ: Potion of Demonslaying
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94317] = { -- Craftsman's Writ: Dreamless Sleep Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94318] = { -- Craftsman's Writ: Greater Fire Protection Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94319] = { -- Craftsman's Writ: Draught of Detect Demon
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94320] = { -- Craftsman's Writ: Gift of Arthas
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94321] = { -- Craftsman's Writ: Flask of Chromatic Resistance
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94322] = { -- Craftsman's Writ: Limited Invulnerability Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94323] = { -- Craftsman's Writ: Major Rejuvenation Potion
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94324] = { -- Craftsman's Writ: Distilled Firewater
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94325] = { -- Craftsman's Writ: Radiant Circlet
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94326] = { -- Craftsman's Writ: Radiant Belt
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94327] = { -- Craftsman's Writ: Orcish War Leggings
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94328] = { -- Craftsman's Writ: Mithril Spurs
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94329] = { -- Craftsman's Writ: Imperial Plate Chest
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94330] = { -- Craftsman's Writ: Darkrune Gauntlets
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94331] = { -- Craftsman's Writ: Huge Thorium Battleaxe
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94332] = { -- Craftsman's Writ: Arcanite Skeleton Key
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94333] = { -- Craftsman's Writ: Ebon Shiv
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94334] = { -- Craftsman's Writ: Masterwork Target Dummy
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94335] = { -- Craftsman's Writ: Green Lens
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94336] = { -- Craftsman's Writ: Lifelike Mechanical Toad
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94337] = { -- Craftsman's Writ: Gnomish Alarm-O-Bot
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94338] = { -- Craftsman's Writ: Goblin Jumper Cables XL
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94339] = { -- Craftsman's Writ: Field Repair Bot 74A
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94340] = { -- Craftsman's Writ: Truesilver Transformer
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94341] = { -- Craftsman's Writ: Sniper Scope
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94342] = { -- Craftsman's Writ: Tranquil Mechanical Yeti
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94343] = { -- Craftsman's Writ: Wicked Leather Pants
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94344] = { -- Craftsman's Writ: Gordok Ogre Suit
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94345] = { -- Craftsman's Writ: Volcanic Breastplate
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94346] = { -- Craftsman's Writ: Runic Leather Headband
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94347] = { -- Craftsman's Writ: Wicked Leather Bracers
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94348] = { -- Craftsman's Writ: Chimeric Vest
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94349] = { -- Craftsman's Writ: Heavy Scorpid Helm
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94350] = { -- Craftsman's Writ: Runic Leather Bracers
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94351] = { -- Craftsman's Writ: Frostsaber Boots
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94352] = { -- Craftsman's Writ: Wizardweave Turban
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94353] = { -- Craftsman's Writ: Runecloth Bag
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94354] = { -- Craftsman's Writ: Runecloth Boots
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94355] = { -- Craftsman's Writ: Tuxedo Jacket
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94356] = { -- Craftsman's Writ: Felcloth Boots
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94357] = { -- Craftsman's Writ: Cenarion Herb Bag
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94358] = { -- Craftsman's Writ: Shadoweave Mask
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94359] = { -- Craftsman's Writ: Ghostweave Vest
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [94360] = { -- Craftsman's Writ: Soul Pouch
            [questKeys.reputationReward] = {{factionIDs.DUROTAR_SUPPLY_AND_LOGISTICS,300}},
        },
        [95144] = { -- Overseas Delivery
            [questKeys.reputationReward] = {},
        },
        [96786] = { -- The Syndicate Sting
            [questKeys.childQuests] = {92867},
        },
        [97286] = { -- Research Access
            [questKeys.startedBy] = {{211022}},
            [questKeys.finishedBy] = {{211022}},
        },
        [97287] = { -- Shrewd Negotiations
            [questKeys.finishedBy] = {{269127}},
        },
        [97490] = { -- Halt the Hail
            [questKeys.reputationReward] = {},
        },
        [98109] = { -- Bleeding Edge
            [questKeys.nextQuestInChain] = 97988,
        },
    }

    local questFixesAlliance = {
        [652] = { -- Breaking the Keystone
            [questKeys.nextQuestInChain] = 653,
        },
        [687] = { -- Theldurin the Lost
            [questKeys.preQuestSingle] = {653},
        },
        [2278] = { -- The Platinum Discs
            [questKeys.nextQuestInChain] = 2279,
        },
        [2741] = { -- The Super Egg-O-Matic
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 100}},
        },
        [2747] = { -- An Extraordinary Egg
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 10}},
        },
        [2748] = { -- A Fine Egg
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 10}},
        },
        [2749] = { -- An Ordinary Egg
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 10}},
        },
        [2750] = { -- A Bad Egg
            [questKeys.reputationReward] = {{factionIDs.DARNASSUS, 10}},
        },
        [2945] = { -- Grime-Encrusted Ring
            [questKeys.nextQuestInChain] = 2947,
        },
        [8977] = { -- Return to Deliana
            [questKeys.nextQuestInChain] = ({
                ["DRUID"] = 84163,
                ["HUNTER"] = 84164,
                ["MAGE"] = 84165,
                ["PALADIN"] = 84166,
                ["PRIEST"] = 84167,
                ["ROGUE"] = 84168,
                ["SHAMAN"] = 97448,
                ["WARLOCK"] = 84169,
                ["WARRIOR"] = 84170,
            })[playerClass],
        },
        [8997] = { -- Back to the Beginning
            [questKeys.nextQuestInChain] = ({
                ["DRUID"] = 84195,
                ["HUNTER"] = 84196,
                ["MAGE"] = 84197,
                ["PALADIN"] = 84198,
                ["PRIEST"] = 84199,
                ["ROGUE"] = 84200,
                ["SHAMAN"] = 97450,
                ["WARLOCK"] = 84201,
                ["WARRIOR"] = 84202,
            })[playerClass],
        },
        [9015] = { -- The Challenge
            [questKeys.nextQuestInChain] = ({
                ["DRUID"] = 84179,
                ["HUNTER"] = 84180,
                ["MAGE"] = 84181,
                ["PALADIN"] = 84182,
                ["PRIEST"] = 84183,
                ["ROGUE"] = 84184,
                ["SHAMAN"] = 97449,
                ["WARLOCK"] = 84185,
                ["WARRIOR"] = 84186,
            })[playerClass],
        },
        [78124] = { -- Nar'thalas Almanac
            [questKeys.startedBy] = {{211033},{409496}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Nar'thalas Almanac, Vol. 74' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78127] = { -- The Dalaran Digest
            [questKeys.startedBy] = {{211033},{409501}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'The Dalaran Digest, Vol. 23' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78142] = { -- Bewitchments and Glamours
            [questKeys.startedBy] = {{211033},{409562}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Bewitchments and Glamours' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78143] = { -- Secrets of the Dreamers
            [questKeys.startedBy] = {{211033},{409692}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Secrets of the Dreamers' located just outside the Wailing Cavern dungeon and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78145] = { -- Arcanic Systems Manual
            [questKeys.startedBy] = {{211033},{409700}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Arcanic Systems Manual' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78146] = { -- Goaz Scrolls
            [questKeys.startedBy] = {{211033},{409717}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Goaz Scrolls' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78147] = { -- Crimes Against Anatomy
            [questKeys.startedBy] = {{211033},{409735}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Crimes Against Anatomy' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78148] = { -- Runes of the Sorcerer-Kings
            [questKeys.startedBy] = {{211033},{409731}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Runes of the Sorcerer-Kings' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78149] = { -- Fury of the Land
            [questKeys.startedBy] = {{211033},{409711}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Fury of the Land' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [78150] = { -- Friend of the Library
            [questKeys.startedBy] = {{211033}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79091] = { -- Archmage Antonidas: The Unabridged Autobiography
            [questKeys.startedBy] = {{211033},{386691}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Archmage Antonidas: The Unabridged Autobiography' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79092] = { -- Archmage Theocritus' Research Journal
            [questKeys.startedBy] = {{211033},{386759}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Archmage Theocritus' Research Journal' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79093] = { -- Rumi of Gnomeregan: The Collected Works
            [questKeys.startedBy] = {{211033},{408014}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Rumi of Gnomeregan: The Collected Works' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79094] = { -- The Lessons of Ta'zo
            [questKeys.startedBy] = {{211033},{405149}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'The Lessons of Ta'zo' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79095] = { -- The Apothecary's Metaphysical Primer
            [questKeys.startedBy] = {{211033},{405879}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'The Apothecary's Metaphysical Primer' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79096] = { -- Ataeric: On Arcane Curiosities
            [questKeys.startedBy] = {{211033},{410299}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Ataeric: On Arcane Curiosities' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79097] = { -- Baxtan: On Destructive Magics
            [questKeys.startedBy] = {{211033},{407566}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Baxtan: On Destructive Magics' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79535] = { -- Basilisks: Should Petrification be Feared?
            [questKeys.startedBy] = {{211033},{421526}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Basilisks: Should Petrification be Feared?' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79536] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{211033}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79947] = { -- Geomancy: The Stone-Cold Truth
            [questKeys.startedBy] = {{211033},{423895}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Geomancy: The Stone-Cold Truth' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79948] = { -- Defensive Magics 101
            [questKeys.startedBy] = {{211033},{423896}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Defensive Magics 101' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79949] = { -- A Web of Lies: Debunking Myths and Legends
            [questKeys.startedBy] = {{211033},{423897}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'A Web of Lies: Debunking Myths and Legends' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79950] = { -- Demons and You
            [questKeys.startedBy] = {{211033},{423898}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Demons and You' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79951] = { -- Mummies: A Guide to the Unsavory Undead
            [questKeys.startedBy] = {{211033},{423899}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Mummies: A Guide to the Unsavory Undead' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79952] = { -- RwlRwlRwlRwl!
            [questKeys.startedBy] = {{211033},{423900}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'RwlRwlRwlRwl!' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [79953] = { -- A Ludite's Guide to Caring for Your Demonic Pet
            [questKeys.startedBy] = {{211033},{423901}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'A Ludite's Guide to Caring for Your Demonic Pet' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81947] = { -- Sanguine Sorcery
            [questKeys.startedBy] = {{211033},{441247}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Sanguine Sorcery' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81949] = { -- Legends of the Tidesages
            [questKeys.startedBy] = {{211033},{441248}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Legends of the Tidesages' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81951] = { -- The Liminal and the Arcane
            [questKeys.startedBy] = {{211033},{441249}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'The Liminal and the Arcane' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81952] = { -- Everyday Etiquette
            [questKeys.startedBy] = {{211033},{441250}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Everyday Etiquette' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81953] = { -- Stonewrought Design
            [questKeys.startedBy] = {{211033},{441251}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Stonewrought Design' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81954] = { -- Venomous Journeys
            [questKeys.startedBy] = {{211033},{441252}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Venomous Journeys' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81955] = { -- A Mind of Metal
            [questKeys.startedBy] = {{211033},{441253}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'A Mind of Metal' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [81956] = { -- Conjurer's Codex
            [questKeys.startedBy] = {{211033},{441254}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.objectivesText] = {"Collect 'Conjurer's Codex' and bring it to Garion Wendell in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [82208] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{211033}},
            [questKeys.finishedBy] = {{211033}},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84394] = { -- Greater Friend of the Library
            [questKeys.startedBy] = {{5497}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84395] = { -- Undead Potatoes
            [questKeys.startedBy] = {{5497},{463213}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'Undead Potatoes' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84396] = { -- Magma or Lava?
            [questKeys.startedBy] = {{5497},{463206}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'Magma or Lava?' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84397] = { -- Northern Kalimdor - A Comprehensive Guide
            [questKeys.startedBy] = {{5497},{463209}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'Northern Kalimdor - A Comprehensive Guide' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84398] = { -- A Study of the Light
            [questKeys.startedBy] = {{5497},{463207}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'A Study of the Light' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84399] = { -- Ka-Boom!
            [questKeys.startedBy] = {{5497},{463214}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'Ka-Boom!' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84400] = { -- The Knight and the Lady
            [questKeys.startedBy] = {{5497},{463208}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'The Knight and the Lady' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84401] = { -- Scourge: Undead Menace or Misunderstood?
            [questKeys.startedBy] = {{5497},{463212}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'Scourge: Undead Menace or Misunderstood?' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [84402] = { -- Necromancy 101
            [questKeys.startedBy] = {{5497},{463211}},
            [questKeys.finishedBy] = {{5497}},
            [questKeys.objectivesText] = {"Collect 'Necromancy 101' and bring it to Jennea Cannon in Stormwind."},
            [questKeys.zoneOrSort] = zoneIDs.STORMWIND_CITY,
        },
        [91899] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91900] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91901] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91902] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91903] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91904] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91905] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91906] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [91907] = { -- A Sealed Crate
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [93862] = { -- Crate Return
            [questKeys.startedBy] = {{256390}},
            [questKeys.finishedBy] = {{256390}},
            [questKeys.zoneOrSort] = zoneIDs.REDRIDGE_MOUNTAINS,
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,50}},
        },
        [94004] = { -- Craftsman's Writ: Elixir of Ogre's Strength
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94212] = { -- Craftsman's Writ: Elixir of Wisdom
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94213] = { -- Craftsman's Writ: Lesser Mana Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94214] = { -- Craftsman's Writ: Shadow Protection Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94215] = { -- Craftsman's Writ: Free Action Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94216] = { -- Craftsman's Writ: Elixir of Lesser Agility
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94217] = { -- Craftsman's Writ: Lesser Troll's Blood Elixir
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94218] = { -- Craftsman's Writ: Elixir of Defense
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94219] = { -- Craftsman's Writ: Draught of Water Breathing
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94220] = { -- Craftsman's Writ: Pearl-Handled Dagger
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94221] = { -- Craftsman's Writ: Golden Rod
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94222] = { -- Craftsman's Writ: Iridescent Hammer
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94223] = { -- Craftsman's Writ: Silver Skeleton Key
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94224] = { -- Craftsman's Writ: Heavy Bronze Mace
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94225] = { -- Craftsman's Writ: Rough Bronze Leggings
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94226] = { -- Craftsman's Writ: Green Iron Gauntlets
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94227] = { -- Craftsman's Writ: Big Bronze Knife
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94228] = { -- Craftsman's Writ: Green Iron Boots
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94229] = { -- Craftsman's Writ: Ornate Spyglass
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94230] = { -- Craftsman's Writ: Explosive Sheep
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94231] = { -- Craftsman's Writ: Moonsight Rifle
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94232] = { -- Craftsman's Writ: Minor Recombobulator
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94233] = { -- Craftsman's Writ: Practice Lock
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94234] = { -- Craftsman's Writ: Shadow Goggles
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94235] = { -- Craftsman's Writ: Gnomish Universal Remote
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94236] = { -- Craftsman's Writ: Big Bronze Bomb
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94237] = { -- Craftsman's Writ: Crafted Solid Shot
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94238] = { -- Craftsman's Writ: Heavy Leather Ball
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94239] = { -- Craftsman's Writ: Fine Leather Pants
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94240] = { -- Craftsman's Writ: Herbalist's Gloves
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94241] = { -- Craftsman's Writ: Dark Leather Tunic
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94242] = { -- Craftsman's Writ: Pilferer's Gloves
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94243] = { -- Craftsman's Writ: Heavy Quiver
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94244] = { -- Craftsman's Writ: Dark Leather Shoulders
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94245] = { -- Craftsman's Writ: Barbaric Gloves
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94246] = { -- Craftsman's Writ: Red Whelp Gloves
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94247] = { -- Craftsman's Writ: Lesser Wizard's Robe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94248] = { -- Craftsman's Writ: Blue Overalls
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94249] = { -- Craftsman's Writ: Azure Silk Hood
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94250] = { -- Craftsman's Writ: Small Silk Pack
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94251] = { -- Craftsman's Writ: Phoenix Pants
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94252] = { -- Craftsman's Writ: Red Woolen Boots
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94253] = { -- Craftsman's Writ: Colorful Kilt
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94254] = { -- Craftsman's Writ: Greater Adept's Robe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94255] = { -- Craftsman's Writ: Spider Silk Slippers
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,175}},
        },
        [94256] = { -- Craftsman's Writ: Frost Protection Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94257] = { -- Craftsman's Writ: Lesser Invisibility Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94258] = { -- Craftsman's Writ: Lesser Stoneshield Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94259] = { -- Craftsman's Writ: Nature Protection Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94260] = { -- Craftsman's Writ: Catseye Draught
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94261] = { -- Craftsman's Writ: Great Rage Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94262] = { -- Craftsman's Writ: Mana Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94263] = { -- Craftsman's Writ: Fire Protection Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94264] = { -- Craftsman's Writ: Shadow Oil
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94265] = { -- Craftsman's Writ: Goblin Rocket Fuel
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94266] = { -- Craftsman's Writ: Elixir of Agility
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94267] = { -- Craftsman's Writ: Wildvine Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94268] = { -- Craftsman's Writ: Steel Plate Helm
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94269] = { -- Craftsman's Writ: Inlaid Mithril Cylinder
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94270] = { -- Craftsman's Writ: Steel Weapon Chain
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94271] = { -- Craftsman's Writ: Ornate Mithril Shoulders
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94272] = { -- Craftsman's Writ: Blue Glittering Axe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94273] = { -- Craftsman's Writ: Moonsteel Broadsword
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94274] = { -- Craftsman's Writ: Golden Scale Coif
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94275] = { -- Craftsman's Writ: Solid Sharpening Stone
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94276] = { -- Craftsman's Writ: Wicked Mithril Blade
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94277] = { -- Craftsman's Writ: Truesilver Rod
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94278] = { -- Craftsman's Writ: Golden Scale Gauntlets
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94279] = { -- Craftsman's Writ: Heavy Mithril Axe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94280] = { -- Craftsman's Writ: Mechanical Dragonling
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94281] = { -- Craftsman's Writ: Advanced Target Dummy
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94282] = { -- Craftsman's Writ: Craftsman's Monocle
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94283] = { -- Craftsman's Writ: Goblin Land Mine
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94284] = { -- Craftsman's Writ: Catseye Ultra Goggles
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94285] = { -- Craftsman's Writ: Unstable Trigger
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94286] = { -- Craftsman's Writ: Flash Bomb
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94287] = { -- Craftsman's Writ: Fire Goggles
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94288] = { -- Craftsman's Writ: Mithril Frag Bomb
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94289] = { -- Craftsman's Writ: Gyromatic Micro-Adjuster
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94290] = { -- Craftsman's Writ: Mechanical Repair Kit
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94291] = { -- Craftsman's Writ: Dark Iron Bomb
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94292] = { -- Craftsman's Writ: Comfortable Leather Hat
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94293] = { -- Craftsman's Writ: Guardian Cloak
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94294] = { -- Craftsman's Writ: Dusky Bracers
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94295] = { -- Craftsman's Writ: Wild Leather Helmet
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94296] = { -- Craftsman's Writ: Wild Leather Shoulders
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94297] = { -- Craftsman's Writ: Quickdraw Quiver
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94298] = { -- Craftsman's Writ: Swift Boots
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94299] = { -- Craftsman's Writ: Nightscape Shoulders
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94300] = { -- Craftsman's Writ: Big Voodoo Mask
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94301] = { -- Craftsman's Writ: Big Voodoo Robe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94302] = { -- Craftsman's Writ: Turtle Scale Breastplate
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94303] = { -- Craftsman's Writ: Thick Leather Ammo Pouch
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94304] = { -- Craftsman's Writ: Mageweave Bag
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94305] = { -- Craftsman's Writ: Shadoweave Gloves
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94306] = { -- Craftsman's Writ: Crimson Silk Robe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94307] = { -- Craftsman's Writ: Shadoweave Robe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94308] = { -- Craftsman's Writ: Enchanted Mageweave Pouch
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94309] = { -- Craftsman's Writ: Star Belt
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94310] = { -- Craftsman's Writ: Black Mageweave Vest
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94311] = { -- Craftsman's Writ: Red Mageweave Pants
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94312] = { -- Craftsman's Writ: Orange Martial Shirt
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94313] = { -- Craftsman's Writ: White Bandit Mask
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94314] = { -- Craftsman's Writ: Cindercloth Robe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94315] = { -- Craftsman's Writ: Earthen Silk Belt
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,225}},
        },
        [94316] = { -- Craftsman's Writ: Potion of Demonslaying
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94317] = { -- Craftsman's Writ: Dreamless Sleep Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94318] = { -- Craftsman's Writ: Greater Fire Protection Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94319] = { -- Craftsman's Writ: Draught of Detect Demon
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94320] = { -- Craftsman's Writ: Gift of Arthas
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94321] = { -- Craftsman's Writ: Flask of Chromatic Resistance
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94322] = { -- Craftsman's Writ: Limited Invulnerability Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94323] = { -- Craftsman's Writ: Major Rejuvenation Potion
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94324] = { -- Craftsman's Writ: Distilled Firewater
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94325] = { -- Craftsman's Writ: Radiant Circlet
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94326] = { -- Craftsman's Writ: Radiant Belt
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94327] = { -- Craftsman's Writ: Orcish War Leggings
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94328] = { -- Craftsman's Writ: Mithril Spurs
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94329] = { -- Craftsman's Writ: Imperial Plate Chest
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94330] = { -- Craftsman's Writ: Darkrune Gauntlets
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94331] = { -- Craftsman's Writ: Huge Thorium Battleaxe
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94332] = { -- Craftsman's Writ: Arcanite Skeleton Key
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94333] = { -- Craftsman's Writ: Ebon Shiv
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94334] = { -- Craftsman's Writ: Masterwork Target Dummy
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94335] = { -- Craftsman's Writ: Green Lens
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94336] = { -- Craftsman's Writ: Lifelike Mechanical Toad
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94337] = { -- Craftsman's Writ: Gnomish Alarm-O-Bot
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94338] = { -- Craftsman's Writ: Goblin Jumper Cables XL
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94339] = { -- Craftsman's Writ: Field Repair Bot 74A
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94340] = { -- Craftsman's Writ: Truesilver Transformer
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94341] = { -- Craftsman's Writ: Sniper Scope
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94342] = { -- Craftsman's Writ: Tranquil Mechanical Yeti
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94343] = { -- Craftsman's Writ: Wicked Leather Pants
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94344] = { -- Craftsman's Writ: Gordok Ogre Suit
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94345] = { -- Craftsman's Writ: Volcanic Breastplate
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94346] = { -- Craftsman's Writ: Runic Leather Headband
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94347] = { -- Craftsman's Writ: Wicked Leather Bracers
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94348] = { -- Craftsman's Writ: Chimeric Vest
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94349] = { -- Craftsman's Writ: Heavy Scorpid Helm
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94350] = { -- Craftsman's Writ: Runic Leather Bracers
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94351] = { -- Craftsman's Writ: Frostsaber Boots
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94352] = { -- Craftsman's Writ: Wizardweave Turban
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94353] = { -- Craftsman's Writ: Runecloth Bag
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94354] = { -- Craftsman's Writ: Runecloth Boots
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94355] = { -- Craftsman's Writ: Tuxedo Jacket
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94356] = { -- Craftsman's Writ: Felcloth Boots
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94357] = { -- Craftsman's Writ: Cenarion Herb Bag
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94358] = { -- Craftsman's Writ: Shadoweave Mask
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94359] = { -- Craftsman's Writ: Ghostweave Vest
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [94360] = { -- Craftsman's Writ: Soul Pouch
            [questKeys.reputationReward] = {{factionIDs.AZEROTH_COMMERCE_AUTHORITY,300}},
        },
        [97286] = { -- Research Access
            [questKeys.startedBy] = {{211033}},
            [questKeys.finishedBy] = {{211033}},
        },
        [98109] = { -- Bleeding Edge
            [questKeys.nextQuestInChain] = 97987,
        },
    }

    if UnitFactionGroup("Player") == "Horde" then
        return questFixesHorde
    else
        return questFixesAlliance
    end
end
