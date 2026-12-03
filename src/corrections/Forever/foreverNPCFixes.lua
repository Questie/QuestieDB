---@class ForeverNpcFixes
local ForeverNpcFixes = QuestieLoader:CreateModule("ForeverNpcFixes")

---@type QuestieDB
local QuestieDB = QuestieLoader:ImportModule("QuestieDB")
---@type ZoneDB
local ZoneDB = QuestieLoader:ImportModule("ZoneDB")
---@type Phasing
local Phasing = QuestieLoader:ImportModule("Phasing")

-- Static Corrections: shared by all characters and folded in during Generation.
function ForeverNpcFixes:Load()
    local npcKeys = QuestieDB.npcKeys
    local zoneIDs = ZoneDB.zoneIDs
    local npcFlags = QuestieDB.npcFlags
    local waypointPresets = QuestieDB.waypointPresets
    local phases = Phasing.phases

    return {
        [219] = { -- Groundskeeper Lomar
            [npcKeys.name] = "Groundskeeper Lomar",
            [npcKeys.minLevel] = 45,
            [npcKeys.maxLevel] = 45,
            [npcKeys.rank] = 1,
            [npcKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{27,57.2}}},
            [npcKeys.zoneID] = zoneIDs.ARATHI_HIGHLANDS,
        },
        [352] = { -- Dungar Longdrink
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{71.29,72.23}}},
        },
        [376] = { -- High Priestess Laurena
            [npcKeys.questEnds_add] = {94778},
        },
        [384] = { -- Katie Hunter <Horse Breeder>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [464] = { -- Guard Parker
            [npcKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{10.37,71.26}}},
            [npcKeys.waypoints] = {},
        },
        [663] = { -- Calor
            [npcKeys.waypoints] = {},
        },
        [1252] = { -- Senir Whitebeard
            [npcKeys.questStarts_remove] = {96608},
        },
        [1261] = { -- Veron Amberstill <Ram Breeder>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [1440] = { -- Milton Sheaf
            [npcKeys.npcFlags] = npcFlags.QUEST_GIVER + npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [1481] = { -- Bart Tidewater
            [npcKeys.spawns] = {[zoneIDs.WETLANDS] = {{8.66,58.12}}},
            [npcKeys.waypoints] = {},
        },
        [1654] = { -- Gregor Agamand
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{45.79,29.39}}},
        },
        [1656] = { -- Thurman Agamand
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{42.84,32.54}}},
        },
        [1657] = { -- Devlin Agamand
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{47.23,40.02}}},
        },
        [1738] = { -- Deathguard Terrence
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{61.5,53.5}}},
            [npcKeys.waypoints] = {},
        },
        [2089] = { -- Giant Wetlands Crocolisk
            [npcKeys.spawns_add] = {[zoneIDs.WETLANDS] = {{16.79,59.7},{17.33,57.78},{18.72,60.49},{18.26,59.22},{17.67,60.69},{16.6,61.58}}},
        },
        [2150] = { -- Zenn Foulhoof
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{60.35,56.16}}},
        },
        [2155] = { -- Sentinel Shayla Nightbreeze
            [npcKeys.questEnds_add] = {490},
            [npcKeys.questStarts_add] = {490},
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{40.46,50.73}}},
        },
        [2271] = { -- Dalaran Shield Guard
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{14.2,88.4},{15.9,90.4},{16.0,88.8},{16.4,91.1},{16.8,87.9},{16.9,90.9},{17.4,90.0},{17.6,89.5},{17.6,91.2},{17.7,88.2},{17.8,84.0},{17.9,89.1},{18.0,83.0},{18.6,83.0},{18.6,84.4},{18.8,84.6},{19.2,88.4},{19.3,90.2},{19.4,88.7},{19.4,90.6},{19.8,88.4},{19.9,89.3},{20.1,92.6},{20.2,89.6},{20.3,91.6},{20.4,83.0},{20.4,84.8},{20.4,90.8},{20.4,93.9},{20.5,90.5},{20.6,84.6},{20.6,85.8},{20.6,87.4},{20.7,94.4},{20.8,83.4},{20.8,84.2},{20.8,87.6},{21.1,89.3},{21.1,89.8},{21.3,91.5},{21.6,84.0},{21.6,89.9}}},
        },
        [2272] = { -- Dalaran Theurgist
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{18.2,90.75},{18.62,88.32}},[zoneIDs.HILLSBRAD_FOOTHILLS] = {{24.7,61.7},{26.98,31.5},{27.71,29.87}}},
        },
        [2332] = { -- Valdred Moray
            [npcKeys.spawns] = {[zoneIDs.SILVERPINE_FOREST] = {{45.05,84.86}}},
        },
        [2358] = { -- Dalaran Summoner
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{22.8,57.2},{23.2,58.4},{23.2,58.5},{23.8,57.2},{23.8,59.6},{23.9,59.2},{24.0,53.9},{24.0,54.6},{24.4,56.0},{24.5,56.0},{24.7,61.3},{24.8,61.6},{24.9,54.8},{25.1,57.5},{25.2,57.4},{25.7,54.8},{26.0,59.2},{26.0,59.6},{26.2,61.0},{26.8,61.0}}},
        },
        [2359] = { -- Elemental Slave
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{22.35,56.06},{22.28,58.52},{24.62,54.86},{23.31,54.14},{20.16,52.33},{21.07,55.6},{21.09,54.26},{25.4,53.09},{24.62,51.75},{23.6,50.15},{25.98,58.03},{24.67,58.69},{25.17,62.64},{26.1,60.22}}},
        },
        [2367] = { -- Donald Rabonne
            [npcKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{50.42,64.21}}},
        },
        [2383] = { -- Lindea Rabonne
            [npcKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{50.01,62.71}}},
        },
        [2404] = { -- Blacksmith Verringtan
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [2411] = { -- Ricter
            [npcKeys.spawns_add] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{19.31,90.22}}},
        },
        [2412] = { -- Alina
            [npcKeys.spawns_add] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{19.31,91.76}}},
        },
        [2413] = { -- Dermot
            [npcKeys.spawns_add] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{18.76,91.41}}},
        },
        [2414] = { -- Kegan Darkmar
            [npcKeys.spawns_add] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{16.58,89.03}}},
        },
        [2427] = { -- Jailor Eston
            [npcKeys.spawns_add] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{75.29,41.73}}},
        },
        [2428] = { -- Jailor Marlgen
            [npcKeys.spawns_add] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{78,40.16}}},
        },
        [2543] = { -- Archmage Ansirem Runeweaver
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{14.16,59.73}}},
        },
        [2556] = { -- Witherbark Headhunter
            [npcKeys.spawns_remove] = {[zoneIDs.ARATHI_HIGHLANDS] = {{74.16,45.89}}},
        },
        [2614] = { -- Argent Medic
            [npcKeys.name] = "Argent Medic",
        },
        [2628] = { -- Dalaran Worker
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{21.59,57.87}}},
        },
        [2756] = { -- Grund Drokda
            [npcKeys.name] = "Grund Drokda",
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{28.67,67.52}}},
            [npcKeys.zoneID] = zoneIDs.DUN_MOROGH,
        },
        [2785] = { -- Theldurin the Lost
            [npcKeys.spawns] = {[zoneIDs.BADLANDS] = {{51.22,76.78}}},
        },
        [3188] = { -- Master Gadrin
            [npcKeys.questStarts_remove] = {97225},
        },
        [3362] = { -- Ogunaro Wolfrunner <Kennel Master>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [3365] = { -- Karolek
            [npcKeys.questStarts_add] = {95821},
            [npcKeys.questEnds_add] = {95820,95821},
        },
        [3399] = { -- Zamja
            [npcKeys.questEnds_remove] = {97246},
        },
        [3476] = { -- Isha Awak
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{63.55,53.94},{65.49,47.18},{64.14,50.87}}},
            [npcKeys.waypoints] = {},
        },
        [3519] = { -- Sentinel Arynia Cloudsbreak
            [npcKeys.questStarts_remove] = {940},
        },
        [3534] = { -- Wallace the Blind
            [npcKeys.spawns] = {[zoneIDs.SILVERPINE_FOREST] = {{43.88,84.59}}},
        },
        [3540] = { -- Hal McAllister
            [npcKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{50.79,62.67}}},
        },
        [3605] = { -- Nadyia Maneweaver
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.TRAINER + npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [3682] = { -- Vrang Wildgore
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{43.77,12.17}}},
        },
        [3685] = { -- Harb Clawhoof <Kodo Mounts>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [3898] = { -- Aligar the Tormentor
            [npcKeys.spawns] = {},
        },
        [3899] = { -- Balizar the Umbrage
            [npcKeys.spawns] = {},
        },
        [3900] = { -- Caedakar the Vicious
            [npcKeys.spawns] = {},
        },
        [4047] = { -- Zor Lonetree
            [npcKeys.npcFlags] = npcFlags.QUEST_GIVER + npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [4048] = { -- Falfindel Waywarder
            [npcKeys.waypoints] = {},
        },
        [4202] = { -- Gerenzo Wrenchwhistle
            [npcKeys.spawns_add] = {[zoneIDs.STONETALON_MOUNTAINS] = {{62.68,40.18},{63.37,39.7}}},
        },
        [4388] = { -- Young Murk Thresher
            [npcKeys.spawns] = {[zoneIDs.DUSTWALLOW_MARSH] = {{45.4,34.2},{45.6,34.2},{46,31.4},{46.6,35.4},{46.8,34},{47,31.2},{47,31.6},{47.4,36.8},{47.8,30.8},{48,33.2},{48,40},{48.2,30.2},{48.6,33.8},{48.6,35.8},{49.2,43.2},{49.4,32.2},{49.4,32.6},{49.4,37.6},{49.8,39.4},{50,39.8},{50,41.2},{50.6,42.8},{50.8,41.4},{51,39.2},{51.2,37.6},{51.2,43.8},{51.4,37.2},{51.4,41.8},{51.8,44.8},{52.6,41.8},{52.6,43.8},{52.6,46},{52.8,39.8},{53.2,44.8},{54,47.8},{54.2,44.6},{54.4,47.4},{54.6,47.4},{55,42},{55.2,43.4},{55.2,43.8},{55.4,48.4},{55.4,48.6},{55.6,42.8},{55.6,48.4},{55.6,48.8},{56,44.8},{56.2,45.8},{56.4,49.8},{56.6,44.4},{56.6,49.6},{56.8,42.6},{56.8,44.6},{56.8,47.8},{57,47.2},{57,51.8},{57.2,40.8},{57.2,51.4},{57.4,48.8},{57.6,48.6},{57.8,48.4},{58.2,44.2},{58.2,51.6},{58.4,44.6},{58.4,51},{58.6,51},{59.4,49.4},{59.4,49.8},{59.6,49.8},{60.4,47.6},{60.6,47.4},{61,47.6}}},
        },
        [4389] = { -- Murk Thresher
            [npcKeys.spawns] = {[zoneIDs.DUSTWALLOW_MARSH] = {{55.2,62},{56,64},{56,64.6},{56.2,62},{56.4,60.8},{56.4,62.8},{56.6,62.6},{57.2,50.4},{57.2,62.4},{57.2,63.8},{57.2,64.6},{57.4,51},{57.4,52},{57.4,53},{57.4,60.2},{57.4,60.6},{57.6,60.2},{57.6,60.6},{57.8,51.6},{58,50.4},{58,51.4},{58,53.4},{58,53.6},{58,62.2},{58,65.4},{58.4,54.6},{58.4,58.4},{58.4,58.6},{58.4,63.4},{58.4,63.6},{58.4,65.6},{58.6,50.2},{58.6,52.4},{58.6,60.4},{58.8,59.4},{58.8,60.6},{58.8,63},{58.8,65.6},{59,53.6},{59,61.6},{59,66.8},{59.2,49.2},{59.2,50.6},{59.2,54.6},{59.2,64.4},{59.2,65.4},{59.4,53},{59.4,56.4},{59.4,56.6},{59.4,58},{59.4,67.8},{59.6,53.6},{59.6,62.6},{59.8,52.6},{59.8,54.8},{59.8,56.4},{59.8,56.6},{59.8,58.6},{59.8,62.4},{60,48.4},{60,51.4},{60,52.2},{60.2,60.2},{60.2,64},{60.2,66},{60.2,67},{60.4,57.6},{60.4,61.2},{60.4,65.2},{60.6,51.8},{60.6,57.8},{60.6,63.6},{60.6,65},{60.8,51.4},{60.8,53.4},{60.8,53.6},{60.8,65.6},{60.8,66.6},{61,60.4},{61,61.8},{61,63},{61.2,54.6},{61.2,57},{61.4,48.6},{61.4,55.6},{61.4,59},{61.4,60.6},{61.6,49.8},{61.6,51.2},{61.6,54.2},{61.6,57.4},{61.6,57.6},{61.6,59.2},{61.6,59.6},{61.6,61},{61.6,61.8},{61.6,63.2},{61.6,63.6},{61.8,55.6},{62,47.4},{62,48.4},{62,55},{62,65.4},{62,65.6},{62.2,49.4},{62.4,52},{62.6,46.6},{62.6,50.2},{62.6,51.2},{62.6,53.4},{62.6,54.4},{62.6,55.2},{62.6,56.4},{62.6,59.8},{62.6,62.6},{62.6,63.6},{62.8,57.8},{62.8,59.4},{63,57},{63,60.6},{63.2,52.2},{63.8,53},{63.8,56.4},{63.8,56.6},{64.2,54.2},{64.2,58.4},{64.4,55.2},{64.6,53.8},{64.8,55},{64.8,56.6},{65.2,56.4},{65.8,54.4},{66.2,55.4},{66.2,55.6},{66.6,55.4},{68.4,57}}},
        },
        [4390] = { -- Elder Murk Thresher
            [npcKeys.spawns] = {[zoneIDs.DUSTWALLOW_MARSH] = {{58.4,58.4},{59.4,65.4},{59.6,54.6},{60,66},{61,59.8},{61,61.2},{61,62.2},{61.2,56.6},{61.2,59.4},{61.2,68.2},{61.4,55.2},{61.6,59.6},{61.6,62.2},{61.6,69.4},{62,61},{62,63.4},{62,64.2},{62.2,58.4},{62.2,67.4},{62.2,67.6},{62.4,54.8},{62.4,56.8},{62.4,58.6},{62.6,67.4},{63,61.6},{63.2,56.4},{63.2,57.6},{63.2,65.6},{63.4,55.2},{63.4,56.6},{63.4,59.2},{63.4,60.4},{63.4,60.8},{63.4,63.4},{63.4,64.2},{63.4,64.6},{63.6,58.6},{63.6,60.2},{63.6,61},{63.6,62},{63.8,20},{63.8,56.4},{63.8,56.8},{64,62.6},{64,65.2},{64.2,13.4},{64.2,55.4},{64.2,58.2},{64.2,66.2},{64.4,63.8},{64.4,67.4},{64.4,67.6},{64.6,22.6},{64.6,56.8},{64.6,59},{64.6,60},{64.6,62.8},{64.6,64},{64.6,66.4},{64.6,66.8},{64.6,67.8},{64.6,68.6},{64.8,34.8},{64.8,58},{65,60.8},{65.2,29.2},{65.2,33.6},{65.2,55},{65.2,62},{65.4,15.6},{65.4,32.6},{65.4,54.2},{65.4,56.4},{65.4,65.2},{65.6,15.2},{65.6,55.4},{65.6,55.6},{65.6,57},{65.6,59.8},{65.6,62.4},{65.6,63},{65.8,10.4},{65.8,11.8},{65.8,17.6},{65.8,54.4},{65.8,59.4},{65.8,61.2},{65.8,65},{66,10.8},{66,19.8},{66,34.2},{66,64},{66,66.6},{66.2,4.4},{66.2,5.2},{66.2,5.6},{66.2,13.4},{66.2,15.6},{66.2,17.4},{66.2,21.2},{66.2,27.6},{66.2,33.4},{66.2,37.6},{66.4,6.8},{66.4,14.4},{66.4,18.6},{66.4,21.8},{66.4,29.8},{66.4,30.6},{66.4,34.8},{66.4,35.8},{66.4,57.6},{66.4,66.4},{66.6,5.8},{66.6,11.6},{66.6,14.6},{66.6,18.8},{66.6,30.8},{66.6,34.4},{66.6,55.4},{66.6,63.8},{66.6,65.4},{66.6,66.6},{66.8,3.8},{66.8,11.2},{66.8,15.8},{66.8,22.8},{66.8,36.2},{66.8,62},{66.8,66},{67,5.2},{67,13},{67,22},{67.2,17},{67.2,17.6},{67.2,33.2},{67.2,35.2},{67.2,37.4},{67.4,7},{67.4,10.2},{67.4,13.8},{67.4,19.8},{67.4,21.4},{67.4,23.8},{67.4,38.2},{67.4,62.6},{67.6,5.4},{67.6,10.4},{67.6,34.8},{67.6,37.4},{67.6,37.6},{67.8,9.2},{67.8,11.2},{67.8,12.4},{67.8,12.6},{67.8,13.8},{67.8,14.8},{67.8,27.8},{67.8,30.8},{67.8,62.4},{67.8,62.8},{68,6.8},{68,8.4},{68,19.6},{68,29},{68,36.4},{68.2,18.4},{68.2,21.4},{68.2,23.4},{68.2,23.8},{68.2,25.4},{68.2,26.4},{68.2,27.2},{68.2,29.6},{68.2,32.4},{68.2,38.8},{68.2,39.6},{68.4,16.2},{68.4,17.4},{68.4,19},{68.4,21.6},{68.4,33.4},{68.4,34.4},{68.4,42},{68.6,5},{68.6,21.4},{68.6,21.6},{68.6,29.2},{68.6,39.8},{68.6,44},{68.8,7.8},{68.8,16.4},{68.8,17.4},{68.8,36.2},{68.8,63.8},{69,18.4},{69,19.2},{69,25.6},{69,27.2},{69,31.4},{69,35.2},{69,37},{69.2,23.4},{69.2,32},{69.2,33.4},{69.2,38.4},{69.2,39},{69.2,62.4},{69.2,62.8},{69.4,19.6},{69.4,23.6},{69.4,25},{69.4,30.4},{69.4,33.6},{69.4,60.2},{69.4,60.8},{69.6,5.8},{69.6,18.2},{69.6,18.8},{69.6,22.2},{69.6,23.6},{69.6,26.6},{69.6,30.4},{69.6,33.2},{69.6,33.6},{69.6,37.2},{69.6,61},{69.6,62.8},{69.8,8.2},{69.8,19.6},{69.8,23},{69.8,28.4},{69.8,32.2},{69.8,38.8},{70,21.2},{70,35.8},{70,40.6},{70,42.4},{70.2,24.8},{70.2,28.8},{70.2,38.2},{70.2,42.8},{70.2,62.4},{70.4,35},{70.4,39.6},{70.4,44.4},{70.4,45.2},{70.6,18},{70.6,18.6},{70.6,25},{70.6,31.6},{70.6,39.4},{70.6,42.2},{70.6,43.6},{70.8,32.8},{70.8,35.4},{70.8,61.2},{71,37.4},{71,62.6},{71.2,40.2},{71.2,60.2},{71.2,62.4},{71.2,63.6},{71.4,35.6},{71.4,37.6},{71.4,40.8},{71.6,32.8},{71.6,42},{71.6,42.6},{71.6,62.6},{71.8,35.8},{71.8,38.6},{71.8,62.4},{72,36.6},{72,60.4},{72,63.6},{72.2,61.4},{72.6,62},{73,64.6},{73.4,66.2},{73.4,68.2},{73.6,66.6}}},
        },
        [4612] = { -- Boyle
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [4730] = { -- Lelanai <Saber Handler>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [4731] = { -- Zachariah Post <Undead Horse Merchant>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [4787] = { -- Argent Guard Thaelrid
            [npcKeys.npcFlags] = npcFlags.REPAIR + npcFlags.QUEST_GIVER,
        },
        [4841] = { -- Deadmire
            -- [npcKeys.waypoints] = {}, -- TODO
        },
        [4949] = { -- Thrall
            [npcKeys.questEnds_add] = {93739},
        },
        [5497] = { -- Jennea Cannon
            [npcKeys.questStarts_add] = {84395,84396,84397,84398,84399,84400,84401,84402},
            [npcKeys.questEnds_add] = {84395,84396,84397,84398,84399,84400,84401,84402},
        },
        [5600] = { -- Khan Dez'hepah
            [npcKeys.spawns] = {[zoneIDs.DESOLACE] = {{74.71,48.84},{73.34,41.63},{72.94,46.68}}},
        },
        [5622] = { -- Ongeku
            [npcKeys.spawns] = {[zoneIDs.SWAMP_OF_SORROWS] = {{61.39,21.72}}},
        },
        [5640] = { -- Keldran
            [npcKeys.waypoints] = {},
        },
        [5891] = { -- Minor Manifestation of Earth
            [npcKeys.spawns_add] = {[zoneIDs.DUN_MOROGH] = {{24.84,61.86}}},
        },
        [5893] = { -- Minor Manifestation of Fire
            [npcKeys.spawns_add] = {[zoneIDs.LOCH_MODAN] = {{31.96,64.42}}},
        },
        [6176] = { -- Bath'rah the Windwatcher
            [npcKeys.questStarts_remove] = {79362,79363,96137},
            [npcKeys.questEnds_remove] = {79362,79363},
        },
        [6868] = { -- Jarkal Mossmeld
            [npcKeys.waypoints] = {},
        },
        [7427] = { -- Taim Ragetotem
            [npcKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{58.93,76.81}}},
        },
        [7825] = { -- Oran Snakewrithe
            [npcKeys.questStarts_add] = {84395,84396,84397,84398,84399,84400,84401,84402},
            [npcKeys.questEnds_add] = {84395,84396,84397,84398,84399,84400,84401,84402},
        },
        [7952] = { -- Zjolnir <Raptor Handler>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [7955] = { -- Milli Featherwhistle <Mechanostrider Merchant>
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
            [npcKeys.questStarts_add] = {99212},
            [npcKeys.questEnds_add] = {99212},
        },
        [8379] = { -- Archmage Xylem
            [npcKeys.waypoints] = {},
        },
        [9087] = { -- Bashana Runetotem
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- base data adds a wrong innkeeper bit
        },
        [10276] = { -- Rotgath Stonebeard
            [npcKeys.questStarts_add] = {95818},
            [npcKeys.questEnds_add] = {95817,95818},
        },
        [10360] = { -- Kergul Bloodaxe
            [npcKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{56.67,76.49}}},
        },
        [10667] = { -- Chromie
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [10880] = { -- Warcaller Gorlach
            [npcKeys.waypoints] = {[zoneIDs.ORGRIMMAR] = {{{52.25,74.98},{51.78,73.88},{51.46,73.20},{51.15,72.52},{50.90,71.86},{50.80,71.21},{50.94,70.25},{50.97,70.03},{51.21,68.75},{51.47,68.29},{51.88,67.52},{52.11,66.98},{52.04,66.12},{51.87,65.49},{51.75,64.90},{51.51,64.10},{51.12,63.66},{50.59,63.02},{50.40,62.80},{50.01,62.32},{49.74,61.37},{49.55,60.56},{49.65,60.00},{50.08,59.55},{50.97,58.60},{51.48,58.11},{52.23,57.50},{52.76,57.03},{53.32,56.84},{53.58,56.91},{54.11,57.03},{54.49,57.12},{55.27,57.50},{55.87,57.77},{56.18,57.94},{56.96,57.91},{57.69,57.60},{58.32,57.36},{58.71,56.97},{58.98,56.61},{59.43,56.02},{59.86,55.41},{60.32,54.78},{60.70,54.20},{60.67,53.35},{60.62,52.76},{60.59,52.39},{60.51,51.32},{60.45,50.24},{60.50,49.58},{60.53,49.18},{60.61,47.97},{60.66,47.27},{60.70,46.40},{60.71,45.70},{60.75,44.98},{60.75,44.39},{60.58,43.26},{60.49,42.60},{60.58,41.74},{60.95,41.28},{61.04,41.14},{61.65,40.31},{61.93,39.85},{61.40,40.06},{60.99,40.28},{60.49,40.58},{60.02,40.78},{59.70,40.45},{59.26,39.91},{58.83,39.39},{58.27,38.74},{57.45,38.09},{56.88,37.58},{56.43,37.21},{56.26,37.07},{55.64,36.71},{54.96,36.30},{54.61,36.13},{53.98,35.81},{53.45,35.52},{52.92,35.51},{52.31,35.68},{51.82,35.84},{51.36,35.96},{50.83,36.11},{50.18,36.33},{49.81,36.35},{49.17,36.39},{48.47,36.44},{48.37,36.45},{47.76,36.49},{47.26,36.54},{46.63,36.57},{46.08,36.54},{45.48,36.54},{45.03,36.56},{44.48,36.55},{44.15,36.54},{43.67,37.26},{43.36,37.80},{43.03,38.47},{43.02,39.06},{43.04,39.96},{43.04,40.69},{42.73,41.43},{42.49,41.72},{42.19,42.10},{41.75,42.72},{41.15,43.54},{40.90,44.00},{40.57,44.69},{40.30,45.27},{40.17,45.83},{40.05,46.62},{39.89,47.51},{39.70,48.52},{39.55,49.25},{39.39,50.11},{39.39,50.14},{39.23,50.90},{38.99,52.08},{39.02,52.66},{39.62,53.15},{40.43,54.12},{40.66,55.01},{40.68,55.08},{41.18,56.39},{41.68,57.19},{42.06,57.65},{42.34,57.65},{42.85,57.54},{43.32,57.28},{43.99,56.63},{44.20,56.07},{44.63,55.00},{44.77,54.39},{44.34,53.87},{43.98,53.36},{44.08,52.71},{44.46,52.10},{44.77,51.93},{45.27,51.58},{45.60,51.40},{46.13,51.01},{46.67,50.65},{47.02,50.39},{47.48,49.99},{47.86,49.68},{48.41,49.20},{48.87,48.78},{49.35,48.36},{49.70,48.05},{50.30,47.47},{50.68,47.13},{50.94,46.90},{51.58,46.32},{51.82,45.94},{52.14,45.19},{52.45,44.58},{52.56,43.69},{52.59,42.92},{52.63,42.42},{52.88,41.37},{53.00,41.04},{53.34,40.59},{53.87,40.43},{54.57,40.50},{55.04,40.75},{55.45,40.97},{56.09,41.16},{56.43,41.27},{57.10,40.65},{57.22,39.84},{57.47,38.37},{57.35,38.12},{56.71,37.47},{55.94,36.80},{55.37,36.46},{55.13,36.33},{54.31,35.90},{53.31,35.44},{52.69,35.54},{51.61,35.86},{51.47,35.90},{50.69,36.10},{50.23,36.25},{50.22,36.26},{48.89,36.35},{48.63,36.37},{47.90,36.41},{47.86,36.42},{46.96,36.49},{46.35,36.50},{46.05,36.49},{45.86,36.49},{44.86,36.50},{44.24,36.48},{43.72,37.20},{43.17,38.01},{42.95,38.57},{42.99,39.40},{43.00,39.59},{42.99,40.90},{42.38,41.85},{41.29,43.30},{41.03,43.73},{40.87,44.02},{40.84,44.08},{40.32,45.18},{40.08,46.43},{39.78,48.14},{39.49,49.67},{39.19,51.19},{39.15,51.41},{38.81,52.84},{38.53,53.81},{38.33,54.53},{38.14,55.37},{38.18,56.08},{38.25,56.72},{38.25,57.49},{38.44,58.04},{38.93,59.41},{39.37,60.69},{39.59,61.29},{39.93,62.15},{40.11,62.49},{40.54,63.35},{40.88,64.37},{41.05,64.99},{41.25,65.52},{41.52,66.27},{41.71,66.75},{41.99,67.49},{42.08,68.19},{41.86,69.00},{41.43,69.92},{41.03,70.42},{40.92,70.57},{40.44,71.21},{39.80,72.10},{39.75,72.17},{39.07,72.83},{38.54,73.30},{38.26,73.55},{37.68,74.16},{37.68,75.16},{37.72,75.80},{37.73,76.33},{37.73,77.17},{37.73,77.95},{37.42,78.01},{36.67,77.77},{36.41,77.70},{35.75,77.50},{35.63,77.13},{35.57,76.09},{35.57,75.10},{35.59,74.71},{35.96,74.37},{36.50,74.29},{36.85,74.23},{37.70,74.08},{38.19,73.70},{39.15,72.88},{40.00,71.95},{40.44,71.28},{41.03,70.41},{41.50,69.69},{41.55,69.56},{41.64,68.38},{41.59,67.72},{41.54,67.16},{41.49,66.37},{41.31,65.48},{41.15,65.00},{40.97,64.27},{41.02,64.26},{42.23,64.35},{43.32,64.43},{44.23,64.51},{44.44,64.52},{45.10,64.56},{45.53,64.57},{46.10,64.71},{46.59,64.76},{46.94,64.33},{46.93,63.66},{46.56,63.66},{46.34,64.17},{46.72,64.62},{46.95,64.37},{46.89,63.87},{46.45,63.86},{46.49,64.51},{46.92,64.51},{46.99,64.10},{46.66,63.70},{46.36,64.09},{46.59,64.65},{47.04,64.80},{47.49,65.19},{47.82,65.61},{48.18,66.03},{48.77,65.89},{49.25,65.76},{49.65,65.43},{49.94,65.08},{50.37,64.55},{50.62,64.17},{50.73,63.26},{50.37,62.71},{50.05,62.27},{49.68,61.73},{49.51,61.19},{49.31,60.51},{49.02,59.49},{48.80,59.19},{48.28,58.59},{48.00,58.32},{47.59,58.03},{46.75,58.06},{46.23,58.16},{45.65,58.46},{45.09,58.72},{44.70,58.97},{44.35,59.40},{44.10,59.71},{43.52,60.74},{43.29,61.34},{43.03,62.00},{42.83,62.50},{42.81,62.55},{42.23,64.12},{42.14,65.12},{42.10,65.86},{42.07,66.52},{42.30,67.36},{42.53,68.06},{42.76,68.73},{43.10,69.35},{43.43,69.99},{43.67,70.32},{43.84,70.77},{44.15,71.63},{44.31,72.11},{44.52,72.76},{44.84,73.65},{45.07,74.16},{45.24,74.55},{45.77,75.79},{46.13,76.82},{46.54,77.90},{46.95,78.69},{47.62,78.92},{48.30,79.08},{48.74,79.23},{49.32,79.43},{49.87,79.62},{50.37,79.80},{50.80,79.78},{51.24,79.45},{51.71,79.16},{52.20,78.82},{52.52,78.27},{52.56,77.55},{52.63,76.54},{52.61,75.99},{52.39,75.38},{52.25,74.98}}}},
        },
        [10993] = { -- Twizwick Sprocketgrind
            [npcKeys.questEnds_add] = {97930},
        },
        [11051] = { -- Vhan
            [npcKeys.questEnds_add] = {97937},
        },
        [11406] = { -- High Priest Rohan
            [npcKeys.questStarts_add] = {94778},
        },
        [13155] = { -- Deathstalker Agent
            [npcKeys.spawns] = {[zoneIDs.WETLANDS] = {{51.48,59.3}}},
            [npcKeys.zoneID] = zoneIDs.WETLANDS,
        },
        [14242] = { -- Sulhasa
            [npcKeys.name] = "Sulhasa",
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{47.93,77.62}}},
            [npcKeys.zoneID] = zoneIDs.THE_BARRENS,
        },
        [14624] = { -- Master Smith Burninate <The Thorium Brotherhood>
            [npcKeys.npcFlags] = npcFlags.REPAIR + npcFlags.VENDOR, -- base data adds a wrong auctioneer bit
        },
        [14842] = { -- Melnan Darkstone <Darkmoon Faire Barker>
            [npcKeys.waypoints] = {[zoneIDs.IRONFORGE] = {{{31.64,78.36},{29.65,75.25},{27.58,71.68},{24.97,66.97},{23.38,62.81},{22.38,58.13},{21.78,54.25},{21.56,50.41},{21.48,47.63},{21.56,43.81},{21.73,40.75},{22.3,36.8},{22.9,34.03},{24.24,34.15},{24.76,35.01},{24.34,37.9},{24.49,39.16},{24.54,40.85},{24.19,44.54},{23.81,47.81},{24.47,52.25},{25.04,56.1},{25.33,58.08},{26.3,60.84},{28.78,65.23},{30.82,68.81},{32.21,71.26},{33.39,73.34},{34.68,75.28},{36.0,76.98},{37.81,78.22},{40.32,79.37},{41.78,79.98},{42.85,80.12},{44.2,80.44},{46.47,80.61},{47.45,80.77},{49.36,81.07},{50.27,81.22},{50.53,83.71},{49.19,84.47},{46.53,84.65},{43.28,84.31},{41.55,83.87},{38.55,82.34},{36.72,81.3},{34.22,79.88},{31.64,78.36}}}},
        },
        [15350] = { -- Horde Warbringer
            [npcKeys.spawns_add] = {[zoneIDs.THE_BARRENS] = {{64.77,35.1}}},
            [npcKeys.questStarts_add] = {98887,98888,98889,98890,98891,98892,98893,98894},
            [npcKeys.questEnds_add] = {98887,98888,98889,98890,98891,98892,98893,98894},
        },
        [15351] = { -- Alliance Brigadier General
            [npcKeys.spawns_remove] = {[zoneIDs.STORMWIND_CITY] = {{81.23,38.49}}},
            [npcKeys.spawns_add] = {[zoneIDs.STORMWIND_CITY] = {{81.24,38.25}}},
            [npcKeys.questStarts_add] = {98895,98896,98897,98898,98899,98900,98901,98902},
            [npcKeys.questEnds_add] = {98895,98896,98897,98898,98899,98900,98901,98902},
        },
        [15734] = { -- Ironforge Commendation Officer
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [15736] = { -- Orgrimmar Commendation Officer
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.VENDOR, -- Era flags, sells Forever items
        },
        [15991] = { -- Lady Dena Kennedy
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{68,28.9}}},
            [npcKeys.zoneID] = zoneIDs.STORMWIND_CITY,
        },
        [16012] = { -- Mokvar
            -- Replaced by Mokvar 230317 on Forever; traces show no one dealing with this ID.
            [npcKeys.spawns] = {},
            [npcKeys.questStarts_remove] = {8923,8930}, -- A Supernatural Device, In Search of Anthion
            [npcKeys.questEnds_remove] = {8978,8998}, -- Return to Mokvar, Back to the Beginning
        },
        [16013] = { -- Deliana
            -- Replaced by Deliana 230319 on Forever; traces show no one dealing with this ID.
            [npcKeys.spawns] = {},
            [npcKeys.questStarts_remove] = {8922,8929,8960}, -- A Supernatural Device, In Search of Anthion, Bodley's Unfortunate Fate
            [npcKeys.questEnds_remove] = {8977,8997}, -- Return to Deliana, Back to the Beginning
        },
        [16016] = { -- Anthion Harmon
            [npcKeys.questStarts] = {
                8945,8947,8948, -- Dead Man's Plea, Anthion's Strange Request, Anthion's Old Friend
                84179,84180,84181,84182,84183,84184,84185,84186,84187,84188,84189,84190,84191,84192,84193,84194,97413,97449, -- Anthion's Parting Words
            },
        },
        [18232] = { -- Nimrida
            [npcKeys.name] = "Nimrida",
            [npcKeys.subName] = "Keyanomir's Minion",
            [npcKeys.spawns] = {},
        },
        [28687] = { -- Amisi Azuregaze
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{18.22,66.63}}},
            [npcKeys.npcFlags] = npcFlags.INNKEEPER,
        },
        [28989] = { -- Aemara
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.17,71.52}}},
        },
        [29049] = { -- Arille Azuregaze
            [npcKeys.friendlyToFaction] = "A",
        },
        [29534] = { -- "Baroness" Llana
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.29,70.1}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [29568] = { -- "Techs" Rickard Rustbolt
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{16.19,66.2}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [32330] = { -- Minzi the Minx
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.72,63.85}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [32411] = { -- Afsaneh Asrar
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.79,66.35}}},
            [npcKeys.npcFlags] = npcFlags.INNKEEPER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [32413] = { -- Isirami Fairwind
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{12.06,66.36}}},
        },
        [32631] = { -- Alfred Copperworth
            [npcKeys.friendlyToFaction] = "A",
        },
        [32748] = { -- Bimble Sparkfingers
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.61,67.92}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [41861] = { -- Fayran Elthas <Flight Master>
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.FLIGHT_MASTER,
        },
        [185317]= { -- Incubus
            [npcKeys.name] = "Incubus",
        },
        [205153] = { -- Ada Gelhardt
            [npcKeys.questStarts_add] = {95771},
            [npcKeys.questEnds_add] = {95771},
        },
        [205729] = { -- Boarton Shadetotem
            [npcKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{39.44,65.82}}},
        },
        [209797] = { -- Bruuz
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{65.32,39.24}}},
        },
        [210845] = { -- Jixo Madrocket
            [npcKeys.spawns] = {[zoneIDs.STONETALON_MOUNTAINS] = {{59.19,62.41}}},
        },
        [211022] = { -- Owen Thadd
            [npcKeys.spawns] = {[zoneIDs.UNDERCITY] = {{73.4,33}}}, -- TBD
            [npcKeys.questStarts_add] = {78150,79536,82208,78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,97286},
            [npcKeys.questEnds_add] = {78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,97286},
        },
        [211033] = { -- Garion Wendell
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{48.94,86.54}}}, -- TBD
            [npcKeys.questStarts_add] = {78150,79536,82208,78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,97286},
            [npcKeys.questEnds_add] = {78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,97286},
        },
        [212753] = { -- Tortured Soul
            [npcKeys.spawns] = {[zoneIDs.SILVERPINE_FOREST] = {{58.19,69.83}}},
        },
        [214519] = { -- Incinerator Gar'im
            [npcKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{72.82,86.33}}},
        },
        [214954] = { -- Rix Xizzix
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- traces record no flags
        },
        [217305] = { -- Ancient Fire Elemental
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{60.1,45.58}}},
            [npcKeys.zoneID] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [217582] = { -- Caverndeep Ambusher
            [npcKeys.name] = "Caverndeep Ambusher",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [217588] = { -- Arbor Tarantula
            [npcKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{44.32,22.19},{43.71,18.6},{45.15,19.54},{45.51,22.24},{45.64,23.3},{45.42,19.63}}},
        },
        [217589] = { -- Hay Weevil
            [npcKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{59.55,57.18},{61.17,55.34},{62.4,55.75},{57.17,39.61},{54.01,38.34},{30.91,26.23},{32.06,31.22},{30.55,28.42}}},
        },
        [217590] = { -- Flesh Picker
            [npcKeys.spawns] = {[zoneIDs.DESOLACE] = {{52.7,56.59},{52.93,59.56},{49.85,59.11},{49.87,56.03},{54.05,62.35},{51.87,57.31},{51.56,60.08},{53.52,62.1},{52.52,58.3},{50.99,58.18},{48.95,58.12}}},
        },
        [218032] = { -- Witherbark Goliath
            [npcKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{69.6,81.57}}},
        },
        [218969] = { -- STX-96/FR
            [npcKeys.name] = "STX-96/FR",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [218970] = { -- STX-97/IC
            [npcKeys.name] = "STX-97/IC",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [218971] = { -- STX-97/IC
            [npcKeys.name] = "STX-97/IC",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [218972] = { -- STX-98/PO
            [npcKeys.name] = "STX-98/PO",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [218973] = { -- STX-98/PO
            [npcKeys.name] = "STX-98/PO",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [218974] = { -- STX-99/XD
            [npcKeys.name] = "STX-99/XD",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [218975] = { -- STX-99/XD
            [npcKeys.name] = "STX-99/XD",
            [npcKeys.spawns] = {[zoneIDs.GNOMEREGAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.GNOMEREGAN,
        },
        [227853] = { -- Pix Xizzix
            [npcKeys.npcFlags] = npcFlags.VENDOR, -- traces record no flags
        },
        [228956] = { -- Sebastian Jurgens
            [npcKeys.spawns] = {[zoneIDs.TANARIS] = {{59.2,99.6}}},
            [npcKeys.zoneID] = zoneIDs.TANARIS,
        },
        [230317] = { -- Mokvar
            [npcKeys.questStarts] = {
                8923,8930,8960, -- A Supernatural Device, In Search of Anthion, Bodley's Unfortunate Fate
                84155,84156,84157,84158,84159,84160,84161,84162,97411, -- An Earnest Proposition
                84171,84172,84173,84174,84175,84176,84177,84178,97412, -- Just Compensation
                84203,84204,84205,84206,84207,84208,84209,84210,97414, -- Saving the Best for Last
            },
            [npcKeys.questEnds] = {
                8978,8998, -- Return to Mokvar, Back to the Beginning
                84155,84156,84157,84158,84159,84160,84161,84162,97411, -- An Earnest Proposition
                84171,84172,84173,84174,84175,84176,84177,84178,97412, -- Just Compensation
                84187,84188,84189,84190,84191,84192,84193,84194,97413, -- Anthion's Parting Words
                84203,84204,84205,84206,84207,84208,84209,84210,97414, -- Saving the Best for Last
            },
        },
        [230319] = { -- Deliana
            -- The traced Dun Morogh spawn is this same spot seen on the parent map.
            [npcKeys.spawns] = {[zoneIDs.IRONFORGE] = {{43.56,52.65}}},
            [npcKeys.questStarts] = {
                8922,8929,8960, -- A Supernatural Device, In Search of Anthion, Bodley's Unfortunate Fate
                84147,84148,84149,84150,84151,84152,84153,84154,97447, -- An Earnest Proposition
                84163,84164,84165,84166,84167,84168,84169,84170,97448, -- Just Compensation
                84195,84196,84197,84198,84199,84200,84201,84202,97450, -- Saving the Best for Last
            },
            [npcKeys.questEnds] = {
                8977,8997, -- Return to Deliana, Back to the Beginning
                84147,84148,84149,84150,84151,84152,84153,84154,97447, -- An Earnest Proposition
                84163,84164,84165,84166,84167,84168,84169,84170,97448, -- Just Compensation
                84179,84180,84181,84182,84183,84184,84185,84186,97449, -- Anthion's Parting Words
                84195,84196,84197,84198,84199,84200,84201,84202,97450, -- Saving the Best for Last
            },
        },
        [235325] = { -- Fathom Dweller
            [npcKeys.name] = "Fathom Dweller",
            [npcKeys.spawns] = {[zoneIDs.BLACKFATHOM_DEEPS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKFATHOM_DEEPS,
        },
        [242498] = { -- Reagent Bot
            [npcKeys.spawns] = {},
        },
        [246016] = { -- Arcanic Enigma
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [246017] = { -- Unstable Sentinel
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [246020] = { -- Shade of the Archmage
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [246143] = { -- Frightened Paladin
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{27.69,63.82}}},
        },
        [246378] = { -- Danitha Morr
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{22.09,44.66}}},
        },
        [246389] = { -- Hilda the Breaker
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{21.96,47.25}}},
        },
        [246393] = { -- Jorin Croge
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{22.69,44.7}}},
        },
        [246394] = { -- Ander Solliden
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{25.41,50.41}}},
            [npcKeys.waypoints] = {[zoneIDs.TIRISFAL_GLADES] = {{{25.41,50.41},{25.39,50.43},{25.31,50.49},{25.27,50.50},{25.16,50.51},{25.13,50.51},{25.08,50.52},{24.96,50.55},{24.86,50.61},{24.75,50.67},{24.67,50.64},{24.58,50.53},{24.47,50.40},{24.35,50.26},{24.25,50.13},{24.14,49.96},{24.07,49.93},{23.98,49.92},{23.93,49.91},{23.86,49.90},{23.78,49.89},{23.72,49.87},{23.64,49.85},{23.57,49.82},{23.52,49.80},{23.42,49.79},{23.41,49.78},{23.27,49.77},{23.27,49.77},{23.24,49.77},{23.15,49.76},{23.10,49.76},{23.08,49.76},{22.99,49.74},{22.98,49.74},{22.92,49.74},{22.86,49.74},{22.79,49.73},{22.75,49.73},{22.70,49.72},{22.63,49.70},{22.54,49.67},{22.47,49.65},{22.42,49.64},{22.33,49.62},{22.30,49.60},{22.28,49.59},{22.24,49.52},{22.21,49.47},{22.20,49.45},{22.19,49.42},{22.18,49.40}}}},
        },
        [246600] = { -- Mana Echo
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [246664] = { -- Fragmented Sentry
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [247001] = { -- Saturated Remnant
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [247003] = { -- Seeking Remnant
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [247126] = { -- Atrexis the Grave Knight
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [247195] = { -- Withermaw
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247198] = { -- Bonesnout the Unbroken
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247206] = { -- Impaan the Imprisoner
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247207] = { -- Blackmaw Behemoth
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}}, -- TODO recheck in a while, wowhead has no zone for this
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247209] = { -- Elder Shaman Bloodmane
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247223] = { -- Nancy Songflower
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{52.41,43.87}}},
        },
        [247226] = { -- Kelsey Fargo
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{47.18,32.16}}},
        },
        [247227] = { -- Riley Peltskinner
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{46.96,39.92}}},
        },
        [247229] = { -- Daniel
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{49.48,40.67}}},
        },
        [247231] = { -- Unbound Spirit
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247234] = { -- Varrox Bleakhoof
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247235] = { -- Legashi Subjugator
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247237] = { -- Blackmaw Berserker
            [npcKeys.spawns_add] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247248] = { -- Legashi Summoner
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247249] = { -- Felfire Imp
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247412] = { -- Mopes
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [247449] = { -- Sin'dorei Tome of Summoning
            [npcKeys.questEnds_remove] = {3505},
        },
        [248242] = { -- Hamish Bergwort
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{65.1,69.84}}},
        },
        [248248] = { -- Blixie Fitzwink
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{63.2,72.6}}},
        },
        [248265] = { -- Ormin Pelford
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{76.54,71.92}}},
        },
        [248266] = { -- Hagar Lowe
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{82.47,63.83}}},
        },
        [248277] = { -- Merell Ross
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{84.75,79.3}}},
        },
        [248362] = { -- Shinyfinder Narf
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{49.22,28.01}}},
        },
        [248415] = { -- Tordrin Sternblade
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{51.21,40.8}}},
        },
        [248464] = { -- Nimsy
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{41.62,79.9}}},
        },
        [248474] = { -- Geosculptor Yip
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{61.38,48.93}}},
        },
        [249713] = { -- Odd Child
            [npcKeys.spawns] = {[zoneIDs.WESTFALL] = {{42.83,72.76}}},
        },
        [250023] = { -- Blackmaw Thrall
            [npcKeys.spawns_add] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [250027] = { -- Blackmaw Headhunter
            [npcKeys.spawns_add] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [250034] = { -- Tunnelweb Matriarch
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [250483] = { -- Witherfang
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250618] = { -- Skeleton
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250622] = { -- Ragged Ghoul
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250623] = { -- Mangled Cadaver
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250624] = { -- Skeletal Mage
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250626] = { -- Skeletal Soldier
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250627] = { -- Ghoul
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250630] = { -- Plague Ghoul
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250656] = { -- Fallen Berserker
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250657] = { -- Rath'mael
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250660] = { -- The Baron
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250689] = { -- Living Monstrosity
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [250929] = { -- Malfunctioning Cyclone Construct
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{48.87,78.25}}},
        },
        [251001] = { -- Deathguard Kristof
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{65.25,60.2}}},
        },
        [251115] = { -- Urs'anah
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{35.65,26.07}}},
        },
        [251145] = { -- Al'Aketh Brute
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [251160] = { -- Al'Aketh Convert
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [251166] = { -- Minor Manifestation of Earth
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{49.67,23.8}}},
        },
        [251261] = { -- Hippogryph Matriarch
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{33.04,54.63},{35.23,54.08}}},
        },
        [251361] = { -- Rorian the Dayseeker
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.05,23.49}}},
        },
        [251364] = { -- Destin Thriceforged
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.43,23.5}}},
        },
        [251365] = { -- Jolee Brightmeadows
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.52,23.6}}},
        },
        [251404] = { -- Cirrusfly Queen
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{48.41,28.53}}},
        },
        [251448] = { -- Al'Aketh Neophyte
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [251451] = { -- Al'Aketh Ambusher
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [251507] = { -- Josephine Carson
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{41.15,66.23}}},
        },
        [251537] = { -- Uualia Suncrest
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.75,24.49}}},
        },
        [251684] = { -- Strange Hermit
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{53.96,38.9}}},
        },
        [251905] = { -- Zerril Softbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.85,43.84}}},
        },
        [251953] = { -- Talia Softglen
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{19.83,70.2}}},
            [npcKeys.npcFlags] = npcFlags.STABLEMASTER,
        },
        [251965] = { -- Fevrath Skyhammer
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.37,23.44}}},
        },
        [251966] = { -- Commander Cyclas
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{50.39,56.96}}},
        },
        [251968] = { -- Ayessa Dawnsinger
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.15,79.78}}},
        },
        [251977] = { -- Angelique Butler
            [npcKeys.friendlyToFaction] = "A",
        },
        [251993] = { -- Indari Sunseam
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{44.68,44.52}}},
        },
        [252068] = { -- Al'Aketh Stormcaller
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252084] = { -- Katherine Lee
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{12.62,65.8}}},
        },
        [252172] = { -- Danarii Bellowveil
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{45.24,45.18}}},
        },
        [252373] = { -- Anathamaas Aetherwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.91,80.57}}},
        },
        [252376] = { -- Emerii Tallgust
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{63.73,80.68}}},
        },
        [252379] = { -- Eltheen Nightbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.9,72.48}}},
        },
        [252380] = { -- Othesia Evengale
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.41,81.17}}},
        },
        [252383] = { -- Valennia Stormfist
            [npcKeys.questEnds_remove] = {93948},
        },
        [252388] = { -- Halavuul Cragwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.44,80.47}}},
        },
        [252390] = { -- Antelariaa Cloudgaze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{63.02,77.81}}},
        },
        [252448] = { -- Alvarion Windfield
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{62.1,73.34}}},
        },
        [252449] = { -- Iallion Featherfall
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{58.96,75.55}}},
        },
        [252475] = { -- Elaadrin Evengale
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{66.63,79.94}}},
        },
        [252476] = { -- Talaanis Shadowsong
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{66.17,76.51}}},
            [npcKeys.questEnds_remove] = {92579},
        },
        [252479] = { -- Daeann Steelwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.47,80.28}}},
        },
        [252664] = { -- Al'Aketh Stormchaser
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252665] = { -- Al'Aketh Footsoldier
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252666] = { -- Commander Belguilos
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.58,65.62}}},
        },
        [252762] = { -- Al'Aketh Guardian
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252763] = { -- Al'Aketh Spiritcaller
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252764] = { -- Al'Aketh Skypriest
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252765] = { -- Al'Aketh Blademaster
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252767] = { -- Al'Aketh Honor Guard
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [252800] = { -- Aamelia Windfield
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{46.7,81.95}}},
        },
        [252863] = { -- Ferauu the Bludgeon
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{47.82,77.81}}},
        },
        [253004] = { -- Iaadaria Bitterwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{66.34,79.5}}},
        },
        [253092] = { -- Alba Fairmoon
            [npcKeys.spawns] = {[zoneIDs.WESTFALL] = {{52.48,52.97}}},
        },
        [253096] = { -- Halea
            [npcKeys.spawns] = {[zoneIDs.DESOLACE] = {{35.46,92.23}}},
        },
        [253195] = { -- Al'Aketh Preacher
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [253204] = { -- Dondallion Whisperwind
            [npcKeys.questEnds_remove] = {92850},
        },
        [253370] = { -- [DNT] Kill Credit: Place Explosives
            [npcKeys.spawns] = {[zoneIDs.THE_DEADMINES] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DEADMINES,
        },
        [253511] = { -- Al'Aketh Pillager
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [253576] = { -- Hyusaa Quickbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{63.79,50.54}}},
        },
        [253622] = { -- Commander Haalien
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.53,36.32}}},
        },
        [253782] = { -- Al'Aketh Attacker
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [253847] = { -- Elaadrin Evengale
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{74.17,52.57}}},
        },
        [253849] = { -- Ayessa Dawnsinger
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{74.05,52.63}}},
        },
        [254056] = { -- Mr. Barber
            [npcKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{47.15,53.89}}},
            [npcKeys.zoneID] = zoneIDs.ORGRIMMAR,
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BARBER,
            [npcKeys.friendlyToFaction] = "H", -- blizzard totally forgot to readd this barber after the exchange
        },
        [254081] = { -- Naeluna Swiftmend
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{45.16,44.22}}},
        },
        [254082] = { -- Aarnor Galestrike
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.45,44.87}}},
            [npcKeys.questStarts] = {97243},
        },
        [254084] = { -- Elayaa Easewind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{45.26,44.24}}},
        },
        [254086] = { -- Shenaan Spellwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{45.1,45.87}}},
        },
        [254087] = { -- Miriaan Mistblade
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.15,43.26}}},
        },
        [254088] = { -- Corsan Earthrazer
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{44.95,45.1}}},
        },
        [254089] = { -- Coriella Calmbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.01,43.23}}},
        },
        [254128] = { -- Wardrobe
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{48.84,53.93}}},
        },
        [254344] = { -- Endaria Mistgaze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{58.13,78.3}}},
        },
        [254345] = { -- Syriel Nightrain
            [npcKeys.questEnds_remove] = {97968},
        },
        [254358] = { -- Veena Vericloud
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{44.71,45.48}}},
        },
        [254360] = { -- Belandiel Farflight
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{44.77,45.05}}},
        },
        [254589] = { -- Vulgara the Insatiable
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.66,52.8}}},
        },
        [254596] = { -- Al'Aketh Healer
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [254626] = { -- Al'Aketh Assassin
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [254695] = { -- Repair Bot
            [npcKeys.spawns] = {},
        },
        [255003] = { -- Gimashi
            [npcKeys.spawns] = {[zoneIDs.DESOLACE] = {{80.87,76.54}}},
        },
        [255013] = { -- DNT KILL CREDIT
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{56.16,60.59}}},
            [npcKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [255109] = { -- Flesh Golem
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [255247] = { -- Swarming Imp
            [npcKeys.spawns_add] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [255262] = { -- Alcaz Chaplain
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255271] = { -- Defias Truthfinder
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255276] = { -- Defias Mercenary
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255309] = { -- Defias Bounty Hunter
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255347] = { -- Legashi Slayer
            [npcKeys.spawns_add] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [255364] = { -- Renegade Conjurer
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255373] = { -- Strashaz Enchantress
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255377] = { -- Alcaz Jailer
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255391] = { -- Overseer Wrex
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255394] = { -- Blackmaw Champion
            [npcKeys.spawns_add] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [255534] = { -- "Badwind" Bennic
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{50.62,34.27}}},
        },
        [255701] = { -- Maralus
            [npcKeys.npcFlags] = npcFlags.VENDOR,
        },
        [255702] = { -- Blazeroar
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255703] = { -- Naria
            [npcKeys.npcFlags] = npcFlags.VENDOR,
        },
        [255704] = { -- Arondel
            [npcKeys.npcFlags] = npcFlags.VENDOR,
        },
        [255705] = { -- Kerelle
            [npcKeys.npcFlags] = npcFlags.VENDOR,
        },
        [255707] = { -- Zarla Ober
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255829] = { -- Clugfist
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{64.5,14.69}}},
        },
        [255831] = { -- Mangled Corpse
            [npcKeys.spawns] = {[zoneIDs.SWAMP_OF_SORROWS] = {{29.97,54.26}}},
        },
        [255892] = { -- Bonegnaw
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.39,19.74}}},
        },
        [255906] = { -- Snargl
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{16,73.2}}},
        },
        [255940] = { -- Donaal Downbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{62.19,72.61}}},
        },
        [255964] = { -- Fallen Necromancer
            [npcKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [255993] = { -- Grakna <Wind Rider Master>
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.FLIGHT_MASTER,
        },
        [255995] = { -- Strashaz Soldier
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [255997] = { -- Tidemistress Ca'zass
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [256236] = { -- The Questioner
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [256247] = { -- Belathaan Brightwish
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.94,56.93}}},
        },
        [256386] = { -- Dokimi
            [npcKeys.questStarts_add] = {91899,91900,91901,91902,91903,91904,91905,91906,91907},
            [npcKeys.questEnds_add] = {91899,91900,91901,91902,91903,91904,91905,91906,91907},
        },
        [256388] = { -- Jornah
            [npcKeys.questStarts_add] = {95820},
            [npcKeys.questEnds_add] = {95819},
        },
        [256390] = { -- Marcy Baker
            [npcKeys.questStarts_add] = {91899,91900,91901,91902,91903,91904,91905,91906,91907},
            [npcKeys.questEnds_add] = {91899,91900,91901,91902,91903,91904,91905,91906,91907},
        },
        [256391] = { -- Elaine Compton
            [npcKeys.questStarts_add] = {95817},
            [npcKeys.questEnds_add] = {95816},
        },
        [256507] = { -- Belann Windwood
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{62.89,77.44}}},
        },
        [256881] = { -- Overlord Kilgar
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{25.95,44.24}}},
        },
        [256891] = { -- Executioner Morg
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{29.95,41.61}}},
        },
        [256899] = { -- Chogg'Zac
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{44.85,51.2}}},
        },
        [256935] = { -- Malduko Cloudcrush
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{36.05,33.53}}},
        },
        [256996] = { -- Al'Aketh Warrior
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [257001] = { -- Old Rot-Chum
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{77.22,72.78}}},
        },
        [257003] = { -- Ishlee Breezewhisper
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.63,76.06}}},
        },
        [257004] = { -- Eaysaa Brightgust
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.19,76.4}}},
        },
        [257005] = { -- Valiena Swiftgale
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.25,76.32}}},
        },
        [257006] = { -- Nyalah Brightfire
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{60.64,72.66}}},
        },
        [257007] = { -- Melasa Fairmend
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{63.17,72.56}}},
        },
        [257008] = { -- Baelann Swiftcurrent
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{63.27,75.72}}},
        },
        [257016] = { -- Katerina the Cleaner
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [257021] = { -- Halassa Fernbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.96,43.54}}},
            [npcKeys.questEnds_add] = {97968},
        },
        [257036] = { -- Baelann Favorbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{57.63,77.17}}},
        },
        [257037] = { -- Zelena Favorbreeze
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{57.91,77.12}}},
            [npcKeys.npcFlags] = npcFlags.AUCTIONEER,
        },
        [257056] = { -- Buzzbeak
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.39,19.74}}},
        },
        [257059] = { -- Chub'chob 
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.56,21.47}}},
        },
        [257087] = { -- Gretchen Mayberry <Gryphon Master>
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.QUEST_GIVER + npcFlags.FLIGHT_MASTER,
        },
        [257196] = { -- Zaal Stormshield
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{56.63,50.37}}},
        },
        [257421] = { -- Tephri Thriceforged
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{44.79,44.17}}},
        },
        [257422] = { -- Railee Thriceforged
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{58.98,75.46}}},
        },
        [257446] = { -- Teo Hammerstorm
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{28.79,66.18}}},
            [npcKeys.questStarts_add] = {94375},
        },
        [257597] = { -- Bruegs Kindleborn
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{87.94,44.8}}},
        },
        [257648] = { -- Tanis Alderwood
            [npcKeys.spawns] = {[zoneIDs.UNDERCITY] = {{65.48,37.49}}},
        },
        [257655] = { -- Deathguard Billmuth
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{21.916,44.4979}}},
        },
        [257808] = { -- Braldir Ashmantle
            [npcKeys.spawns] = {[zoneIDs.LOCH_MODAN] = {{32.17,65.97}}},
        },
        [257861] = { -- Admiral Lamora
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{90.6,30.32}}},
        },
        [257926] = { -- Farholde Scout
            [npcKeys.spawns_remove] = {[zoneIDs.RIVERGLADES] = {{65.5,80.2},{65.87,79.65}}},
        },
        [258042] = { -- Twilight Grunt
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [258100] = { -- Twilight Warlock
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [258102] = { -- Twilight Outrider
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [258104] = { -- Twilight Lieutenant
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [258113] = { -- Ingrid Dunwald
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{47.58,51.95}}},
        },
        [258130] = { -- Jorel Windsinger
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.48,34.74}}},
        },
        [258134] = { -- Naaleos Leafwhisper
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.96,34.95}}},
        },
        [258137] = { -- Telenos Leafwhisper
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.69,35.02}}},
        },
        [258138] = { -- Nayeela Snarlfang
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.52,34.89}}},
        },
        [258152] = { -- Blackmaw Spearfisher
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [258264] = { -- Depraved Owlbeast
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [258275] = { -- Neyasteel Mossmender
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.01,31.96}}},
        },
        [258277] = { -- Bryaes Galechaser
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.43,31.9}}},
        },
        [258288] = { -- Mithraless Sterngale
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.8,32.96}}},
        },
        [258289] = { -- Baeo Sharpstrike
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.92,33.55}}},
        },
        [258329] = { -- Bloated Grizzly
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [258491] = { -- Kronk
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.39,19.74}}},
        },
        [258508] = { -- Blackmaw Shaman
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [258516] = { -- Blackmaw Druid
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [258595] = { -- Snufflesnout
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.39,19.74}}},
        },
        [258626] = { -- Mog'thar
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.39,19.74}}},
        },
        [258668] = { -- Legashi Ritualist
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [258792] = { -- Risen Sentry
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [258878] = { -- Auctioneer Quickcoin
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.95,29.45}},[zoneIDs.REDRIDGE_MOUNTAINS] = {{9.54,71.96}}},
            [npcKeys.npcFlags] = npcFlags.AUCTIONEER,
        },
        [258879] = { -- Steamwheedle Courier
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.95,29.45}},[zoneIDs.REDRIDGE_MOUNTAINS] = {{9.54,71.96}}},
            -- [npcKeys.npcFlags] = npcFlags.MAILBOX, -- todo add logic
        },
        [258880] = { -- Uninspected Shipment
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.95,29.45}},[zoneIDs.REDRIDGE_MOUNTAINS] = {{9.54,71.96}}},
            [npcKeys.npcFlags] = npcFlags.BANKER,
        },
        [258924] = { -- Var'Taka
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [258930] = { -- Isaac Chan
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{41.79,66.37}}},
        },
        [258964] = { -- Nar'gurk
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [258968] = { -- Overlord Mugg
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [258972] = { -- Twilight Commander Zarmok
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [259012] = { -- Ealaane Nimbuswalker
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.96,74.31}}},
        },
        [259013] = { -- Resaan Nimbuswalker
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{57.05,29.35}}},
        },
        [259256] = { -- Tunk
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [259431] = { -- Rudolph Gelhardt
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{11.51,64.18}}},
        },
        [259979] = { -- Saltseer Murderer
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [259981] = { -- Saltseer Cultist
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [259987] = { -- Saltseer Manhunter
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [260042] = { -- Captain Dreadrise
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [260202] = { -- Deathless Marrow
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [260211] = { -- Scoutmaster Vargas
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{75.51,34.37}}},
        },
        [260235] = { -- Trapclaw
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{84.38,51.2}}},
        },
        [260244] = { -- Monstrous Threshadon
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{74.42,72.63}}},
        },
        [260325] = { -- Shadetooth
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [260326] = { -- Relic Guardian
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [260353] = { -- Saltseer Coroner
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [260386] = { -- Commander Folkar
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
            [npcKeys.questEnds] = {95309,96369},
            [npcKeys.questStarts] = {95454,95483},
        },
        [260396] = { -- Whispering Horror
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{8.69,60.07}}},
        },
        [260429] = { -- Venture Co. Agent
            [npcKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{43.36,20.43}}},
        },
        [260800] = { -- Thicket Lurker
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [260801] = { -- Thicket Hunter
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [260802] = { -- Thicket Matriarch
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [260808] = { -- Highland Horror
            [npcKeys.spawns_add] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [260973] = { -- Klunk
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{73.86,26.67}}},
        },
        [260993] = { -- Crag'rog
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{27.32,36.98}}},
        },
        [261025] = { -- Invisible Stalker
            [npcKeys.name] = "Invisible Stalker",
        },
        [261208] = { -- Twilight Brute
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{47.95,48.02},{48.14,47.68},{47.95,47.53},{47.86,47.29},{47.57,47.4},{47.39,47.68},{49.18,46.76},{47.19,49.2},{46.96,52.22},{47.69,51.48},{44.99,50.34},{45.79,50.43},{45.3,51.68},{45.76,52.01},{48.65,49.67}}},
        },
        [261306] = { -- Faldrim Anvilmar
            [npcKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [261319] = { -- Durgen Dirgehammer
            [npcKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [261366] = { -- Walton
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{42.02,11.45}}},
        },
        [261367] = { -- Terry Longdrink
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{41.89,11.4}}},
        },
        [262006] = { -- Twilight Ritual Circle
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{49.18,46.76},{47.19,49.2},{46.96,52.22},{47.69,51.48},{44.99,50.34},{45.79,50.43},{45.3,51.68},{45.76,52.01},{48.65,49.67},{47.73,47.8},{48.17,49.94},{50.22,49.32}}},
        },
        [262119] = { -- Corporal Adamore
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{41.8,15.76}}},
        },
        [262465] = { -- Daewyn Songblade
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
            [npcKeys.questEnds] = {95772},
            [npcKeys.questStarts] = {95795},
        },
        [262681] = { -- Ardin Grassman
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
            [npcKeys.questEnds] = {95647},
            [npcKeys.questStarts] = {95809},
        },
        [263141] = { -- Scaldaron
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{31.48,73.2}}},
        },
        [263196] = { -- Profane Necromancer
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [263315] = { -- Ombassa
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{59.41,53.89}}},
        },
        [263349] = { -- James Battlewing
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{81.19,38.74}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
        },
        [263369] = { -- G45-B4G
            [npcKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{68.25,48.68}}},
        },
        [263389] = { -- Enraged Apparition
            [npcKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [263390] = { -- Tormented Soul
            [npcKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [263399] = { -- Sam Sarsaparilla
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{44.9,63.36}}},
        },
        [263570] = { -- Creeg Bothunk
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{65.05,34.62}}},
        },
        [263643] = { -- Sean Guardoff
            [npcKeys.spawns] = {[zoneIDs.IRONFORGE] = {{70.32,88.79}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [263644] = { -- Pherry Leftee
            [npcKeys.spawns] = {[zoneIDs.DARNASSUS] = {{58.54,34.31}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
        },
        [263645] = { -- Gruga Bloodblade
            [npcKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{79.89,30.7}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
        },
        [263646] = { -- Rugbul Boomfirst
            [npcKeys.spawns] = {[zoneIDs.UNDERCITY] = {{60.34,86.6}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
        },
        [263647] = { -- Borook Gallfist
            [npcKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{57.02,76.46}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BATTLEMASTER,
        },
        [263899] = { -- Undying Offering
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [264082] = { -- Broodmother Valraxx
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{33.74,6.77}}},
        },
        [264770] = { -- Mason Connery
            [npcKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
            [npcKeys.questStarts] = {96335,96337},
            [npcKeys.questEnds] = {96335},
        },
        [264936] = { -- Earthseer Farsen
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{64.87,58.47}}},
        },
        [264943] = { -- Afadra Dunwall
            [npcKeys.spawns] = {[zoneIDs.IRONFORGE] = {{33.01,48.23}}},
            [npcKeys.zoneID] = zoneIDs.IRONFORGE,
        },
        [265002] = { -- Ghostly Attendant
            [npcKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
            [npcKeys.friendlyToFaction] = "AH",
            [npcKeys.questStarts] = {96395},
            [npcKeys.questEnds] = {96395},
        },
        [265654] = { -- Faladriaal Featherfall
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{61.14,76.74}}},
        },
        [265756] = { -- Genn Fairweather
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{53.83,81.33}}},
        },
        [265810] = { -- Kaga Wildhoof
            [npcKeys.questStarts_add] = {97930},
        },
        [265811] = { -- Lyreena Duskblade
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{57.58,56.64}}},
        },
        [265813] = { -- Eric Brighthammer
            [npcKeys.questEnds_remove] = {420},
        },
        [266852] = { -- Halikor
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{43.36,23.83},{40.68,30.13}}},
        },
        [266940] = { -- Turroc
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{53.95,42.59}}},
        },
        [267000] = { -- Paige
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{20.82,74.69}}},
            [npcKeys.friendlyToFaction] = "A",
        },
        [267009] = { -- Hadric Harlson
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{65.93,61.13}}},
        },
        [267065] = { -- Syndicate Smuggler
            [npcKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{15.44,42.81},{15.56,42.96}}},
        },
        [267307] = { -- Chol'aruk
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{57.53,27.06}}},
        },
        [267324] = { -- Margaret Weaver
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{32.6,65.81}}},
        },
        [267325] = { -- Walter Mason
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{32.22,65.82}}},
        },
        [267326] = { -- Florence Nightshade
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{32.46,65.14}}},
        },
        [267327] = { -- Kagil
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{40.78,67.86}}},
        },
        [267328] = { -- Norzsh
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{40.53,68.14}}},
        },
        [267329] = { -- Zor'la
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{42.66,67.39}}},
        },
        [267330] = { -- Nawka Wildsong
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{44.49,76.69}}},
        },
        [267331] = { -- Vartha Rockmane
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{44.29,78.36}}},
        },
        [267332] = { -- Garan Sunstrider
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{44.13,77.97}}},
        },
        [267333] = { -- Terunne Bearshaper
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{59.39,38.63}}},
        },
        [267334] = { -- Fanorran Stilloak
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{58.16,41.42}}},
        },
        [267335] = { -- Eleyna Duskbreeze
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{59.86,41.31}}},
        },
        [267336] = { -- Brighid Stormflayer
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{29.19,67.73}}},
        },
        [267337] = { -- Sally Swiftwrench
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{28.93,67.72}}},
        },
        [267338] = { -- Emrys Flintbeard
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{28.95,66.59}}},
        },
        [267525] = { -- Wizzik Dustfizz
            [npcKeys.questStarts_add] = {96915},
            [npcKeys.questEnds_add] = {96915},
        },
        [267806] = { -- "Flipfin"
            [npcKeys.questEnds_add] = {97065,97066,97067},
        },
        [268238] = { -- Nordun Steadysight
            [npcKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{42.01,66.39}}},
        },
        [268423] = { -- Zalfan Moonshadow
            [npcKeys.spawns] = {[zoneIDs.KROLDOK_STRONGHOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.KROLDOK_STRONGHOLD,
        },
        [268511] = { -- Manifest Clerk Philmor
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{30.49,28.75}}},
        },
        [268530] = { -- Bloodtalon Matriarch
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{68.81,71.78}}},
        },
        [268558] = { -- Chakuyak
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{39.46,66.18}}},
        },
        [268602] = { -- Skypriest Faladiel
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{64.43,63.71}}},
        },
        [268605] = { -- Kuramaa
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.44,68.75}}},
        },
        [268622] = { -- Encroaching Soldier
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.15,76.99},{49.08,76.96}}},
        },
        [268623] = { -- Outraged Pillager
            [npcKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.11,76.97}}},
        },
        [268679] = { -- Brazier of Eternal Flame
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{58.35,78.84}}},
        },
        [268682] = { -- Migi
            [npcKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{36.54,29.09}}},
        },
        [268684] = { -- Thra
            [npcKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{36.54,28.49}}},
        },
        [268743] = { -- Rexxie Copperclutch
            [npcKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
            [npcKeys.questStarts] = {96987},
            [npcKeys.questEnds] = {96987},
        },
        [268762] = { -- Brazier of Offering
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{51.2,85.9}}},
        },
        [268834] = { -- Bloodstarved Frenzy
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [268864] = { -- Legashi Plaguebringer
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [268865] = { -- Festering Swarmer
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [269068] = { -- Eylah Sunhorn
            [npcKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{38,55.9}}},
        },
        [269075] = { -- Snow Leopard Prowler
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{27.37,62.86}}},
        },
        [269104] = { -- Moontouched Wanderer
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [269111] = { -- Gortek the Apprentice
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [269127] = { -- Image of Archmage Modera
            [npcKeys.spawns] = {[zoneIDs.SILVERPINE_FOREST] = {{68.62,45.13}}},
        },
        [269151] = { -- Sabella No-Eyes
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        -- [270094] = { -- Stormheart -- TODO spawns + patrol
            -- [npcKeys.spawns] = {[400] = {{50.4, 46.3}, {51.4, 48.3}, {51.5, 48.4}, {51.5, 48.5}, {54.5, 45.6}, {56.9, 56.2}, {57.9, 56.3}, {59.1, 56.6}, {64.2, 53.4}}},
            -- [npcKeys.waypoints] = zoneIDs.THOUSAND_NEEDLES,
        -- },
        [270201] = { -- Al'Aketh Brawler
            [npcKeys.friendlyToFaction] = {}, -- Clear incorrect trace data. These are hostile
        },
        [270263] = { -- Farseer Maret Firetend
            [npcKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{14.4,42.6}}},
            [npcKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [npcKeys.friendlyToFaction] = "A",
            [npcKeys.npcFlags] = npcFlags.TRAINER,
        },
        [270278] = { -- Bordolf Axegrim
            [npcKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{14.4,43.0}}},
            [npcKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [npcKeys.friendlyToFaction] = "A",
            [npcKeys.npcFlags] = npcFlags.TRAINER,
        },
        [270280] = { -- Torin Treehame
            [npcKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{14.6,43.0}}},
            [npcKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [npcKeys.friendlyToFaction] = "A",
            [npcKeys.npcFlags] = npcFlags.TRAINER,
        },
        [270418] = { -- Credit
            [npcKeys.name] = "Credit",
            [npcKeys.minLevel] = 60,
            [npcKeys.maxLevel] = 60,
            [npcKeys.spawns] = {[zoneIDs.DARNASSUS] = {{33.39,16.77}}},
            [npcKeys.zoneID] = zoneIDs.DARNASSUS,
        },
        [270419] = { -- Credit
            [npcKeys.name] = "Credit",
            [npcKeys.minLevel] = 60,
            [npcKeys.maxLevel] = 60,
            [npcKeys.spawns] = {[zoneIDs.DARNASSUS] = {{41.04,43.55}}},
            [npcKeys.zoneID] = zoneIDs.DARNASSUS,
        },
        [270420] = { -- Credit
            [npcKeys.name] = "Credit",
            [npcKeys.minLevel] = 60,
            [npcKeys.maxLevel] = 60,
            [npcKeys.spawns] = {[zoneIDs.DARNASSUS] = {{66.46,15.35}}},
            [npcKeys.zoneID] = zoneIDs.DARNASSUS,
        },
        [270421] = { -- Credit
            [npcKeys.name] = "Credit",
            [npcKeys.minLevel] = 60,
            [npcKeys.maxLevel] = 60,
            [npcKeys.spawns] = {[zoneIDs.DARNASSUS] = {{89.14,34.76}}},
            [npcKeys.zoneID] = zoneIDs.DARNASSUS,
        },
        [270438] = { -- Deathstalker Masoj
            [npcKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{64,53.82}}},
        },
        [270513] = { -- Spellweaver Thaldris
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.75,60.61}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.TRANSMOGRIFIER,
        },
        [270573] = { -- Credit
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{38.58,95.09}}},
            [npcKeys.zoneID] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [270574] = { -- Credit
            [npcKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{71.52,30.38}}},
            [npcKeys.zoneID] = zoneIDs.HILLSBRAD_FOOTHILLS,
        },
        [270575] = { -- Credit
            [npcKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{74.24,73.36}}},
            [npcKeys.zoneID] = zoneIDs.HILLSBRAD_FOOTHILLS,
        },
        [270581] = { -- Fyrenz Vishonar
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{47.96,84.6}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.TRANSMOGRIFIER,
        },
        [270582] = { -- Mon'ye
            [npcKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{46.14,53.97}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.TRANSMOGRIFIER,
        },
        [271181] = { -- Eye of Kilrogg
            [npcKeys.spawns] = {[zoneIDs.ASHENVALE] = {{44.37,56.48}}},
        },
        [271465] = { -- Falfaan Halfwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.4,75.73}}},
        },
        [271478] = { -- Elaria Anvilwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.54,76.14}}},
        },
        [271480] = { -- Taliaa Brightsky
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.33,76.24}}},
        },
        [271483] = { -- Ergaan Eastwind
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{59.72,75.95}}},
        },
        [271546] = { -- Mountaineer Gretchen
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{44.1,57.07}}},
        },
        [271587] = { -- Frosthowl
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{39.33,48.79}}},
        },
        [271613] = { -- Unfinished Abomination
            [npcKeys.spawns] = {[zoneIDs.UNDERCITY] = {{45.88,61.7}}},
            [npcKeys.zoneID] = zoneIDs.UNDERCITY,
        },
        [271732] = { -- Thicket Stalker
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [271780] = { -- Defias Mercenary
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [271784] = { -- Alcaz Jailer
            [npcKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
        },
        [271866] = { -- Night Watch Guard
            [npcKeys.spawns] = {[zoneIDs.DUSKWOOD] = {{20.9,34.4},{23.7,33.4},{21.8,72.6},{30.0,67.4},{47.8,59.4},{66.1,34.0},{68.8,69.7},{45.58,79.16},{17,54.75}}}, -- todo polish the 1 digit spawns
            [npcKeys.questStarts_add] = {98372},
            [npcKeys.friendlyToFaction] = "AH",
        },
        [272034] = { -- Hatescreech
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{35.05,39.29}}},
        },
        [272044] = { -- Windmistress Gaedress
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{33.18,36.13}}},
        },
        [272046] = { -- Witchmother Arysa
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{34.22,27.94}}},
        },
        [272173] = { -- Venture Co. Clearclutter
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{56.76,42.75}}},
        },
        [272526] = { -- Glix Xizzix
            [npcKeys.spawns] = {[zoneIDs.UNDERCITY] = {{70.03,47.31}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BARBER,
        },
        [272633] = { -- Nuara Tremorhoof
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{33.46,22.64}}},
        },
        [273264] = { -- Talisara Valewind
            [npcKeys.minLevel] = 12,
            [npcKeys.maxLevel] = 12,
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.49,45.37}}},
            [npcKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [275044] = { -- Dragonmaw Warder
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [275045] = { -- Dragonmaw Saboteur
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [275046] = { -- Dragonmaw Thaumaturgist
            [npcKeys.spawns] = {[zoneIDs.EXCAVATION_SITE_WETLANDS] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.EXCAVATION_SITE_WETLANDS,
        },
        [275210] = { -- Teller Rames
            [npcKeys.npcFlags] = npcFlags.GOSSIP,
        },
        [275212] = { -- Teller Hanners
            [npcKeys.npcFlags] = npcFlags.GOSSIP,
        },
        [275214] = { -- Teller Althiellis
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [275216] = { -- Paymaster Alstein
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [275240] = { -- Teller Almeida
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [275243] = { -- Teller Gee
            [npcKeys.npcFlags] = npcFlags.GOSSIP,
        },
        [275251] = { -- Paymaster Chang
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [275252] = { -- Paymaster Amadi
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [275253] = { -- Teller Plushner
            [npcKeys.npcFlags] = npcFlags.NONE,
        },
        [275273] = { -- Brelinda McFarry
            [npcKeys.questStarts_add] = {98903,98904,98905},
            [npcKeys.questEnds_add] = {98903,98904,98905},
        },
        [275276] = { -- Nizook Boof
            [npcKeys.questStarts_add] = {98906,98907,98908},
            [npcKeys.questEnds_add] = {98906,98907,98908},
        },
        [275491] = { -- Randal Emerson
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{78.98,45}}},
        },
        [275657] = { -- Heglan Shadeeye
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{58.6,45.6}}},
        },
        [275666] = { -- Aggor the Young
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{59.22,17.6}}},
        },
        [275683] = { -- Sentinel Eralya Leafshadow
            [npcKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{37.54,36.81}}},
        },
        [275789] = { -- Malah Longwind
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{57.62,63.18}}},
        },
        [275811] = { -- Pal'juh
            [npcKeys.spawns] = {[zoneIDs.DUROTAR] = {{46.3,78.64}}},
        },
        [276009] = { -- Avala
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{58.34,42.06}}},
        },
        [276067] = { -- Angus Hammerhand
            [npcKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{21.16,45.72}}},
        },
        [276170] = { -- Belanaa Windveil
            [npcKeys.questStarts_add] = {99191,99192,99193,99194,99195},
            [npcKeys.questEnds_add] = {99191,99192,99193,99194,99195},
        },
        [276171] = { -- Oura Stormspinner
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{34.19,22.45}}},
            [npcKeys.questStarts_add] = {99196,99197,99198,99199,99200},
            [npcKeys.questEnds_add] = {99196,99197,99198,99199,99200},
        },
        [277024] = { -- Jelinek Sharpshear
            [npcKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{61.44,64.94}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BARBER,
        },
        [277037] = { -- Donovan Steelbeard
            [npcKeys.spawns] = {[zoneIDs.IRONFORGE] = {{26.71,50.27}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BARBER,
            [npcKeys.friendlyToFaction] = "A",
        },
        [277042] = { -- Teuren Vineshade
            [npcKeys.name] = "Teuren Vineshade",
            [npcKeys.spawns] = {[zoneIDs.DARNASSUS] = {{58.85,50.23}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BARBER,
        },
        [277055] = { -- Edine Sharphorn
            [npcKeys.name] = "Edine Sharphorn",
            [npcKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{35.51,54.15}}},
            [npcKeys.npcFlags] = npcFlags.GOSSIP + npcFlags.BARBER,
        },
        [277154] = { -- Kyle the Frenzied
            [npcKeys.name] = "Kyle the Frenzied",
            [npcKeys.minLevelHealth] = 272,
            [npcKeys.maxLevelHealth] = 272,
            [npcKeys.minLevel] = 12,
            [npcKeys.maxLevel] = 12,
            [npcKeys.rank] = 0,
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{46.28,62.34}}},
            [npcKeys.waypoints] = {[zoneIDs.MULGORE] = {{{46.28,62.34},{46.27,62.50},{46.20,62.60},{46.12,62.74},{46.07,62.85},{46.07,63.05},{46.13,63.18},{46.23,63.30},{46.34,63.41},{46.45,63.52},{46.56,63.62},{46.69,63.67},{46.81,63.74},{46.91,63.87},{47.01,64.01},{47.09,64.16},{47.17,64.32},{47.25,64.48},{47.33,64.64},{47.38,64.83},{47.39,64.97},{47.40,65.18},{47.43,65.38},{47.45,65.49},{47.48,65.69},{47.53,65.88},{47.60,66.05},{47.68,66.22},{47.76,66.35},{47.86,66.45},{47.97,66.51},{48.05,66.48},{48.12,66.39},{48.10,66.30},{48.04,66.12},{47.97,65.94},{47.90,65.76},{47.83,65.59},{47.75,65.41},{47.68,65.24},{47.63,65.05},{47.66,64.92},{47.74,64.75},{47.82,64.58},{47.91,64.42},{47.99,64.25},{48.07,64.08},{48.13,63.89},{48.18,63.69},{48.23,63.49},{48.24,63.29},{48.24,63.15},{48.23,62.94},{48.22,62.73},{48.21,62.52},{48.19,62.36},{48.16,62.18},{48.08,61.99},{48.00,61.82},{47.92,61.65},{47.85,61.59},{47.74,61.53},{47.60,61.47},{47.46,61.44},{47.35,61.45},{47.21,61.49},{47.06,61.52},{46.96,61.54},{46.81,61.54},{46.75,61.55},{46.74,61.55},{46.63,61.54},{46.52,61.54},{46.40,61.55},{46.34,61.69},{46.30,61.85},{46.29,62.02},{46.28,62.20},{46.28,62.34}}}},
            [npcKeys.zoneID] = zoneIDs.MULGORE,
            [npcKeys.questStarts] = nil,
            [npcKeys.questEnds] = nil,
            [npcKeys.factionID] = 35,
            [npcKeys.friendlyToFaction] = "AH",
        },
        [277182] = { -- Ahab Wheathoof
            [npcKeys.name] = "Ahab Wheathoof",
            [npcKeys.minLevelHealth] = 4208,
            [npcKeys.maxLevelHealth] = 4208,
            [npcKeys.minLevel] = 62,
            [npcKeys.maxLevel] = 62,
            [npcKeys.rank] = 0,
            [npcKeys.spawns] = {[zoneIDs.MULGORE] = {{47.28,57.63}}},
            [npcKeys.waypoints] = {},
            [npcKeys.zoneID] = zoneIDs.MULGORE,
            [npcKeys.questStarts] = {99411},
            [npcKeys.questEnds] = {99411},
            [npcKeys.factionID] = 105,
            [npcKeys.friendlyToFaction] = "H",
            [npcKeys.subName] = "The Old Rancher",
            [npcKeys.npcFlags] = 3,
        },
        [277410] = { -- Ahab Wheathoof
            [npcKeys.minLevel] = 10,
            [npcKeys.maxLevel] = 10,
            [npcKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.03,43.13}}},
            [npcKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [277474] = { -- Blackmaw Devotee
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [277849] = { -- Portable Repair Bot
            [npcKeys.spawns] = {},
        },
        [278166] = { -- Mountaineer Cornelius
            [npcKeys.name] = "Mountaineer Cornelius",
            [npcKeys.minLevel] = 6,
            [npcKeys.maxLevel] = 6,
            [npcKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{43.03,49.62}}},
            [npcKeys.zoneID] = zoneIDs.DUN_MOROGH,
            [npcKeys.friendlyToFaction] = "A",
        },
        [280423] = { -- Blackmaw Thrall
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [280426] = { -- Legashi Slayer
            [npcKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [npcKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        -- fake NPC IDs
        [400001] = { -- Barber
            [npcKeys.name] = "Barber", -- totally made up NPC to show barber in Dalaran
            [npcKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{19.82,66.36}}},
            [npcKeys.zoneID] = zoneIDs.ALTERAC_MOUNTAINS,
            [npcKeys.npcFlags] = npcFlags.BARBER,
            [npcKeys.friendlyToFaction] = "A",
        },
    }
end

-- Dynamic Corrections: selected from character/game facts such as faction, race or class.
-- These override legacy Dynamic Corrections and all Static Corrections at query time.
function ForeverNpcFixes:LoadDynamic()
    local npcKeys = QuestieDB.npcKeys
    local zoneIDs = ZoneDB.zoneIDs
    local npcFlags = QuestieDB.npcFlags
    local waypointPresets = QuestieDB.waypointPresets
    local phases = Phasing.phases

    return {
        -- [npcId] = { [npcKeys.name] = "Character-specific name" },
    }
end
