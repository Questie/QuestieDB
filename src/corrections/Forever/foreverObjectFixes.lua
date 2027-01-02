---@class ForeverObjectFixes
local ForeverObjectFixes = QuestieLoader:CreateModule("ForeverObjectFixes")

---@type QuestieDB
local QuestieDB = QuestieLoader:ImportModule("QuestieDB")
---@type ZoneDB
local ZoneDB = QuestieLoader:ImportModule("ZoneDB")

-- Static Corrections: shared by all characters and folded in during Generation.
function ForeverObjectFixes:Load()
    local objectKeys = QuestieDB.objectKeys
    local zoneIDs = ZoneDB.zoneIDs

    return {
        [19861] = { -- Henrig Lonebrow's Journal
            [objectKeys.spawns] = {[zoneIDs.THOUSAND_NEEDLES] = {{31.3,28.1}}},
        },
        [61934] = { -- Brazier of the Dormant Flame
            [objectKeys.spawns_add] = {[zoneIDs.LOCH_MODAN] = {{31.79,64.52}}},
        },
        [142075] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{42.92,65.52}}},
        },
        [142702] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142703] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142704] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142705] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142706] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142707] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142708] = { -- Venom Bottle
            [objectKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{31.55,57.69}}},
            [objectKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [objectKeys.questStarts] = {2933},
        },
        [142709] = { -- Venom Bottle
            [objectKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{31.53,57.72}}},
            [objectKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [objectKeys.questStarts] = {2933},
        },
        [142710] = { -- Venom Bottle
            [objectKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{31.55,57.73}}},
            [objectKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [objectKeys.questStarts] = {2933},
        },
        [142711] = { -- Venom Bottle
            [objectKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{31.57,57.79}}},
            [objectKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [objectKeys.questStarts] = {2933},
        },
        [142712] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142713] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [142714] = { -- Venom Bottle
            [objectKeys.questStarts] = {2933},
        },
        [151286] = { -- Kaldorei Tome of Summoning
            [objectKeys.questEnds_remove] = {3505},
        },
        [161495] = { -- Secret Safe
            [objectKeys.name] = "Secret Safe",
        },
        [164690] = { -- Krom'zar's Banner
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{44.53,28.15}}},
            [objectKeys.zoneID] = zoneIDs.THE_BARRENS,
        },
        [176206] = { -- Davil's Libram
            [objectKeys.name] = "Davil's Libram",
        },
        [176210] = { -- Command Tent
            [objectKeys.name] = "Command Tent",
            [objectKeys.spawns] = {[zoneIDs.WESTERN_PLAGUELANDS] = {{40.71,52.73}}},
            [objectKeys.zoneID] = zoneIDs.WESTERN_PLAGUELANDS,
        },
        [177272] = { -- Moonwell
            [objectKeys.spawns] = {
                [zoneIDs.STORMWIND_CITY] = {{35.49,65.7}},
                [zoneIDs.TELDRASSIL] = {{56.02,61.99}},
                [zoneIDs.ASHENVALE] = {{62.07,51.04}},
                [zoneIDs.FERALAS] = {{32.56,43.91},{57.97,44.49}},
            },
        },
        [177274] = { -- Moonwell
            [objectKeys.spawns] = {},
        },
        [177276] = { -- Moonwell
            [objectKeys.spawns] = {},
        },
        [177278] = { -- Moonwell
            [objectKeys.spawns] = {
                [zoneIDs.TELDRASSIL] = {{56.03,61.95}},
                [zoneIDs.DESOLACE] = {{67.67,9.84}},
                [zoneIDs.ASHENVALE] = {{53.74,46.01},{59.31,59.96}},
                [zoneIDs.MOONGLADE] = {{48.64,32.97}},
            },
        },
        [177280] = { -- Moonwell
            [objectKeys.spawns] = {
                [zoneIDs.DUSKWOOD] = {{49.2,33.29}},
                [zoneIDs.STONETALON_MOUNTAINS] = {{36.82,7.9}},
                [zoneIDs.MOONGLADE] = {{52.5,41.46},{46.15,45.53}},
                [zoneIDs.TELDRASSIL] = {{47.24,63.49}},
            },
        },
        [178247] = { -- Naga Brazier
            [objectKeys.name] = "Naga Brazier",
            [objectKeys.spawns] = {[zoneIDs.ASHENVALE] = {{9.64,27.61}}},
            [objectKeys.zoneID] = zoneIDs.ASHENVALE,
        },
        [179437] = { -- Wanted: ORCS!
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_VALLEY] = {{43.27,16.52}}},
            [objectKeys.zoneID] = zoneIDs.ALTERAC_VALLEY,
        },
        [179562] = { -- Ancient Heated Blade
            [objectKeys.name] = "Ancient Heated Blade",
        },
        [181597] = { -- Silithyst Mound
            [objectKeys.spawns] = {[zoneIDs.SILITHUS] = {{49.8,71.3}}}, -- wowhead
            [objectKeys.zoneID] = zoneIDs.SILITHUS,
        },
        [386691] = { -- Library Book
            [objectKeys.spawns] = {[zoneIDs.IRONFORGE] = {{76,10.4}}},
            [objectKeys.zoneID] = zoneIDs.IRONFORGE,
            [objectKeys.questStarts] = {79091},
        },
        [386759] = { -- Library Book
            [objectKeys.name] = "Library Book",
            [objectKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{65.4,70.1}}},
            [objectKeys.zoneID] = zoneIDs.ELWYNN_FOREST,
            [objectKeys.questStarts] = {79092},
        },
        [403041] = { -- Blasting Supplies
            [objectKeys.name] = "Blasting Supplies",
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{57.4,48.8},{57.5,48.8},{58.4,47.8},{59.2,46.9},{59.5,49.0},{59.9,46.1},{60.2,50.0}}},
            [objectKeys.zoneID] = zoneIDs.MULGORE,
        },
        [403105] = { -- Windfury Cone
            [objectKeys.name] = "Windfury Cone",
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{30.9,30.8},{31.3,32.8},{31.5,32.6},{31.8,35.2},{32.8,32.2},{37.2,23.7},{37.3,22.5},{38.1,21.6},{38.1,23.3},{38.2,23.5},{38.4,21.4},{38.8,21.7},{39.4,20.3},{50.7,17.8},{51.2,20.7},{51.5,21.1},{52.0,21.6},{52.7,26.7},{53.1,22.7}}},
            [objectKeys.zoneID] = zoneIDs.MULGORE,
        },
        [405149] = { -- Mural of Ta'zo
            [objectKeys.name] = "Mural of Ta'zo",
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{38.7,78.4}}},
            [objectKeys.zoneID] = zoneIDs.ORGRIMMAR,
            [objectKeys.questStarts] = {79094},
        },
        [405879] = { -- Apothecary Society Primer
            [objectKeys.questStarts] = {79095},
        },
        [406918] = { -- Messenger Bag
            [objectKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{22.48,24.14}}},
        },
        [407566] = { -- Goblin Tome
            [objectKeys.name] = "Goblin Tome",
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{62.7,36.3}}},
            [objectKeys.zoneID] = zoneIDs.THE_BARRENS,
            [objectKeys.questStarts] = {79097},
        },
        [408014] = { -- Gnomish Tome
            [objectKeys.name] = "Gnomish Tome",
            [objectKeys.spawns] = {[zoneIDs.LOCH_MODAN] = {{35.6,48.9}},[zoneIDs.WESTFALL] = {{52.7,53.8}}},
            [objectKeys.zoneID] = zoneIDs.LOCH_MODAN,
            [objectKeys.questStarts] = {79093},
        },
        [409496] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.DARKSHORE] = {{59.6,22.2}}},
            [objectKeys.zoneID] = zoneIDs.DARKSHORE,
            [objectKeys.questStarts] = {78124},
        },
        [409501] = { -- Dalaran Digest
            [objectKeys.name] = "Dalaran Digest",
            [objectKeys.spawns] = {[zoneIDs.SILVERPINE_FOREST] = {{63.5,63.2}}},
            [objectKeys.zoneID] = zoneIDs.SILVERPINE_FOREST,
            [objectKeys.questStarts] = {78127},
        },
        [409562] = { -- Spellbook
            [objectKeys.name] = "Spellbook",
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{45.4,70.4}}},
            [objectKeys.zoneID] = zoneIDs.WESTFALL,
            [objectKeys.questStarts] = {78142},
        },
        [409692] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.30,33.04}}},
            [objectKeys.zoneID] = zoneIDs.THE_BARRENS,
            [objectKeys.questStarts] = {78143},
        },
        [409700] = { -- Manual
            [objectKeys.name] = "Manual",
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{56.3,8.8}}},
            [objectKeys.zoneID] = zoneIDs.THE_BARRENS,
            [objectKeys.questStarts] = {78145},
        },
        [409711] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.STONETALON_MOUNTAINS] = {{74.4,85.7}}},
            [objectKeys.zoneID] = zoneIDs.STONETALON_MOUNTAINS,
            [objectKeys.questStarts] = {78149},
        },
        [409717] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.WETLANDS] = {{33.6,47.9}}},
            [objectKeys.zoneID] = zoneIDs.WETLANDS,
            [objectKeys.questStarts] = {78146},
        },
        [409731] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.LOCH_MODAN] = {{77.4,14}}},
            [objectKeys.zoneID] = zoneIDs.LOCH_MODAN,
            [objectKeys.questStarts] = {78148},
        },
        [409735] = { -- Spellbook
            [objectKeys.name] = "Spellbook",
            [objectKeys.spawns] = {[zoneIDs.DUSKWOOD] = {{16.7,28.4}}},
            [objectKeys.zoneID] = zoneIDs.DUSKWOOD,
            [objectKeys.questStarts] = {78147},
        },
        [410299] = { -- Arcane Secrets
            [objectKeys.name] = "Arcane Secrets",
            [objectKeys.spawns] = {[zoneIDs.SILVERPINE_FOREST] = {{43.4,41.2}}},
            [objectKeys.zoneID] = zoneIDs.SILVERPINE_FOREST,
            [objectKeys.questStarts] = {79096},
        },
        [410369] = { -- Dead Drop
            [objectKeys.questStarts_add] = {78307,78699},
        },
        [413699] = { -- Large Nest
            [objectKeys.name] = "Large Nest",
            [objectKeys.spawns] = {[zoneIDs.BADLANDS] = {{22.37,67.74}}},
            [objectKeys.zoneID] = zoneIDs.BADLANDS,
        },
        [415106] = { -- Burned-Out Remains
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{46.36,73.9}}},
            [objectKeys.questStarts] = {79007},
            [objectKeys.questEnds] = {79008},
        },
        [415107] = { -- Burned-Out Remains
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{37.41,50.7}}},
            [objectKeys.questStarts] = {79008},
            [objectKeys.questEnds] = {79007},
        },
        [417072] = { -- Nailed Plank
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{46.39,73.82}}},
            [objectKeys.questStarts] = {79192},
            [objectKeys.questEnds] = {79008},
        },
        [417353] = { -- Extinguished Campfire
            [objectKeys.name] = "Extinguished Campfire",
        },
        [418855] = { -- Illari's Loot Cache
            [objectKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{94.07,69.44}}},
        },
        [420054] = { -- Rowboat
            [objectKeys.name] = "Rowboat",
            [objectKeys.zoneID] = zoneIDs.ARATHI_HIGHLANDS,
            [objectKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{53.7,91.9}}},
        },
        [421526] = { -- Research Notes
            [objectKeys.questStarts] = {79535},
        },
        [423895] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.THOUSAND_NEEDLES] = {{34.4,40.1},{34.5,40.1}}},
            [objectKeys.zoneID] = zoneIDs.THOUSAND_NEEDLES,
            [objectKeys.questStarts] = {79947},
        },
        [423896] = { -- Manual
            [objectKeys.name] = "Manual",
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{48.4,57.6},{48.5,57.7}}},
            [objectKeys.zoneID] = zoneIDs.ALTERAC_MOUNTAINS,
            [objectKeys.questStarts] = {79948},
        },
        [423897] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{73.6,65.2}}},
            [objectKeys.zoneID] = zoneIDs.ARATHI_HIGHLANDS,
            [objectKeys.questStarts] = {79949},
        },
        [423898] = { -- Mysterious Book
            [objectKeys.name] = "Mysterious Book",
            [objectKeys.spawns] = {[zoneIDs.DESOLACE] = {{55,26.2}}},
            [objectKeys.zoneID] = zoneIDs.DESOLACE,
            [objectKeys.questStarts] = {79950},
        },
        [423899] = { -- Scrolls
            [objectKeys.name] = "Scrolls",
            [objectKeys.spawns] = {[zoneIDs.BADLANDS] = {{56.7,39.9}}},
            [objectKeys.zoneID] = zoneIDs.BADLANDS,
            [objectKeys.questStarts] = {79951},
        },
        [423900] = { -- Waterlogged Book
            [objectKeys.name] = "Waterlogged Book",
            [objectKeys.spawns] = {[zoneIDs.DUSTWALLOW_MARSH] = {{57.2,20.8}}},
            [objectKeys.zoneID] = zoneIDs.DUSTWALLOW_MARSH,
            [objectKeys.questStarts] = {79952},
        },
        [423901] = { -- Book
            [objectKeys.spawns] = {[zoneIDs.SWAMP_OF_SORROWS] = {{61.5,22.5}}},
            [objectKeys.questStarts] = {79953},
        },
        [423569] = { -- Dropped Pouch
            [objectKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{93.83,71.43}}},
        },
        [424005] = { -- Pocket Litter
            [objectKeys.spawns] = {[zoneIDs.STONETALON_MOUNTAINS] = {{40.75,52.57}}},
        },
        [424006] = { -- Hastily Rolled-Up Satchel
            [objectKeys.spawns] = {[zoneIDs.ARATHI_HIGHLANDS] = {{22.48,24.15}}},
        },
        [424010] = { -- Nailed Plank
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{37.36,50.77}}},
            [objectKeys.questStarts] = {79192},
            [objectKeys.questEnds] = {},
        },
        [424012] = { -- Mound of Dirt
            [objectKeys.spawns] = {[zoneIDs.STONETALON_MOUNTAINS] = {{39.62,49.82}}},
        },
        [441247] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.SWAMP_OF_SORROWS] = {{70,51}}},
            [objectKeys.zoneID] = zoneIDs.SWAMP_OF_SORROWS,
            [objectKeys.questStarts] = {81947},
        },
        [441248] = { -- Book
            [objectKeys.questStarts] = {81949},
        },
        [441249] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.FERALAS] = {{50.6,15.7}}},
            [objectKeys.zoneID] = zoneIDs.FERALAS,
            [objectKeys.questStarts] = {81951},
        },
        [441250] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.AZSHARA] = {{20.7,62}}},
            [objectKeys.zoneID] = zoneIDs.AZSHARA,
            [objectKeys.questStarts] = {81952},
        },
        [441251] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.BURNING_STEPPES] = {{28.96,28.93}}},
            [objectKeys.zoneID] = zoneIDs.BURNING_STEPPES,
            [objectKeys.questStarts] = {81953},
        },
        [441252] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.THE_HINTERLANDS] = {{36,72.8}}},
            [objectKeys.zoneID] = zoneIDs.THE_HINTERLANDS,
            [objectKeys.questStarts] = {81954},
        },
        [441253] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.SEARING_GORGE] = {{37.8,49.3},{37.9,49.6}}},
            [objectKeys.zoneID] = zoneIDs.SEARING_GORGE,
            [objectKeys.questStarts] = {81955},
        },
        [441254] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.BLASTED_LANDS] = {{55.4,32.2},{55.4,32.5},{55.5,32.2}}},
            [objectKeys.zoneID] = zoneIDs.BLASTED_LANDS,
            [objectKeys.questStarts] = {81956},
        },
        [441909] = { -- Head of the Obliterator
            [objectKeys.spawns] = {[zoneIDs.SEARING_GORGE] = {{66.06,45.44}}},
            [objectKeys.questStarts] = {93162},
            [objectKeys.questEnds] = {93162},
        },
        [442688] = { -- Old Crate
            [objectKeys.spawns] = {[zoneIDs.FERALAS] = {{76.61,47.97}}},
        },
        [456682] = { -- Half-Buried Mech
            [objectKeys.spawns] = {[zoneIDs.TANARIS] = {{59.27,91.55}}},
        },
        [456685] = { -- Access Hatch
            [objectKeys.questStarts] = {},
        },
        [456918] = { -- Console
            [objectKeys.name] = "Console",
            [objectKeys.zoneID] = zoneIDs.WESTFALL,
            [objectKeys.spawns] = {
                [zoneIDs.WESTFALL] = {{53.45,40.01}},
                [zoneIDs.TIRISFAL_GLADES] = {{53.56,57.21}},
            },
        },
        [457056] = { -- Red Bag
            [objectKeys.questEnds] = {},
        },
        [459259] = { -- Mech Arm
            [objectKeys.spawns] = {
                [zoneIDs.WESTFALL] = {{53.45,40.01}},
                [zoneIDs.TIRISFAL_GLADES] = {{53.63,57.21}},
            },
            [objectKeys.questEnds_add] = {84213},
        },
        [461155] = { -- Console
            [objectKeys.name] = "Console",
            [objectKeys.spawns] = {[zoneIDs.KALIMDOR] = {{59.145,99.66}}},
            [objectKeys.zoneID] = zoneIDs.KALIMDOR,
        },
        [463206] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.BURNING_STEPPES] = {{26.4,24.45}}},
            [objectKeys.zoneID] = zoneIDs.BURNING_STEPPES,
            [objectKeys.questStarts] = {84396},
        },
        [463207] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.EASTERN_PLAGUELANDS] = {{71.86,48.27}}},
            [objectKeys.zoneID] = zoneIDs.EASTERN_PLAGUELANDS,
            [objectKeys.questStarts] = {84398},
        },
        [463208] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.EASTERN_PLAGUELANDS] = {{47.30,42.23}}},
            [objectKeys.zoneID] = zoneIDs.EASTERN_PLAGUELANDS,
            [objectKeys.questStarts] = {84400},
        },
        [463209] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.FELWOOD] = {{65.2,3.3}}},
            [objectKeys.zoneID] = zoneIDs.FELWOOD,
            [objectKeys.questStarts] = {84397},
        },
        [463211] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.WESTERN_PLAGUELANDS] = {{69.41,72.84}}},
            [objectKeys.zoneID] = zoneIDs.WESTERN_PLAGUELANDS,
            [objectKeys.questStarts] = {84402},
        },
        [463212] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.EASTERN_PLAGUELANDS] = {{26.43,15.13}}},
            [objectKeys.zoneID] = zoneIDs.EASTERN_PLAGUELANDS,
            [objectKeys.questStarts] = {84401},
        },
        [463213] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.WESTERN_PLAGUELANDS] = {{38.2,54.6}}},
            [objectKeys.zoneID] = zoneIDs.WESTERN_PLAGUELANDS,
            [objectKeys.questStarts] = {84395},
        },
        [463214] = { -- Book
            [objectKeys.name] = "Book",
            [objectKeys.spawns] = {[zoneIDs.WINTERSPRING] = {{60.7,37.7}}},
            [objectKeys.zoneID] = zoneIDs.WINTERSPRING,
            [objectKeys.questStarts] = {84399},
        },
        [507825] = { -- Sacrificial Bone Pile
            [objectKeys.name] = "Sacrificial Bone Pile",
            [objectKeys.spawns] = {[zoneIDs.AZSHARA] = {{66.75,18.8}}},
            [objectKeys.zoneID] = zoneIDs.AZSHARA,
        },
        [525441] = { -- Wasp Nest
            [objectKeys.name] = "Wasp Nest",
            [objectKeys.spawns] = {[zoneIDs.AZSHARA] = {{14.84,51.58},{14.98,50.95},{15.36,51.44},{16.05,51.21},{16.28,54.58},{16.53,50.39},{16.68,49.79},{16.73,54.78},{16.81,51.01},{16.97,55.35},{17.11,48.64},{17.12,59.34},{17.18,53.95},{17.19,50.41},{17.31,60.07},{17.32,51.68},{17.36,49.84},{17.37,57.94},{17.41,49.21},{17.58,52.58},{17.63,50.62},{17.64,59.27},{17.73,58.6},{17.76,51.91},{17.78,56.54},{17.78,57.13},{17.8,53.18},{17.9,51.24},{18.03,60.32},{18.09,59.05},{18.19,52.69},{18.19,58.37},{18.2,59.65},{18.21,57.46},{18.29,53.6},{18.35,50.45},{18.42,56.44},{18.43,51.18},{18.44,55.45},{18.54,52.09},{18.58,58.87},{18.62,57.92},{18.69,54.47},{18.71,59.7},{18.79,52.91},{18.85,50.3},{18.86,56.89},{18.91,55.23},{19.02,53.65},{19.03,58.58},{19.12,49.26},{19.16,57.58},{19.24,55.93},{19.27,59.21},{19.29,54.37},{19.36,50.65},{19.36,52.73},{19.41,55.15},{19.41,56.84},{19.45,58.27},{19.46,53.46},{19.54,48.92},{19.76,54.6},{19.86,52.34},{19.9,55.97},{19.92,53.81},{20.01,50.18},{20.06,53.04},{20.15,51.77},{20.28,54.3},{20.31,55.27},{20.45,52.38},{20.54,55.88},{20.57,50.9},{20.6,53.37},{20.61,49.98},{20.84,51.89},{20.85,56.5},{20.96,55.53},{21.08,49.73},{21.32,53.37},{21.37,56.97},{21.66,57.72},{21.67,55.75},{21.69,54.04},{21.69,58.57},{21.86,54.75},{21.9,56.97},{22.17,58.82},{22.18,58},{22.25,55.29},{22.56,56.16},{22.63,56.86},{22.85,57.46},{23.12,56.55},{23.26,57.23},{23.53,57.77}}},
            [objectKeys.zoneID] = zoneIDs.AZSHARA,
        },
        [529161] = { -- Basic Campfire
            [objectKeys.name] = "Basic Campfire",
            [objectKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{46.68,53.84}},[zoneIDs.TIRISFAL_GLADES] = {{57.17,55.55}},[zoneIDs.TELDRASSIL] = {{57.66,56.74}},[zoneIDs.MULGORE] = {{46.21,67.31}},[zoneIDs.DUROTAR] = {{52.09,47.39}},[zoneIDs.ELWYNN_FOREST] = {{44.94,63.2}},[zoneIDs.ZEPHRAS_ISLE] = {{41.73,44.78}}},
            [objectKeys.zoneID] = zoneIDs.ELWYNN_FOREST,
        },
        [532061] = { -- Bone Pile
            [objectKeys.name] = "Bone Pile",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{27.45,57.71}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [553757] = { -- Fel Plant
            [objectKeys.name] = "Fel Plant",
            [objectKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [556646] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{62.38,19.71}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [556693] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.HILLSBRAD_FOOTHILLS] = {{50.42,58.7}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560880] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{18.03,64.88}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560881] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{18.79,66.17}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560883] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{12.56,67.81}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560884] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{14.19,66.78}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560885] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{13.09,63.8}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560886] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{15.06,69.36}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560887] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{18.43,61.86}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560888] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{17.84,71.52}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [560901] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{19.06,73.64}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [561073] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{20.88,66.06}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [561074] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{20.82,64.46}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [561075] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{15.43,63}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [562131] = { -- Applejack Still
            [objectKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{24.55,58.04}}},
            [objectKeys.questStarts] = {91736},
            [objectKeys.questEnds] = {91736},
        },
        [563442] = { -- Kobold Tracks
            [objectKeys.name] = "Kobold Tracks",
            [objectKeys.spawns] = {[zoneIDs.ELWYNN_FOREST] = {{47.73,45.86},{47.94,52.07},{48.38,53.48},{41.96,62.32},{42.74,61.82},{43.43,61.01},{44.11,60.61},{44.81,59.61},{45.15,58.06},{45.76,56.45},{46.53,54.69},{45.95,52.61},{45.4,51.01}}},
            [objectKeys.zoneID] = zoneIDs.ELWYNN_FOREST,
        },
        [570888] = { -- Totem of Ursol
            [objectKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [570890] = { -- Totem of Ursoc
            [objectKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [571511] = { -- Nordrassil Root Cap
            [objectKeys.spawns] = {[zoneIDs.BLACKMAW_HOLD] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.BLACKMAW_HOLD,
        },
        [572897] = { -- Lift Lever
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{60.18,61.22}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [573818] = { -- Empty Drum
            [objectKeys.name] = "Empty Drum",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{59.09,64.15}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [576179] = { -- Supply Cache
            [objectKeys.name] = "Supply Cache",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{48.5,55.8},{49.0,53.6},{49.4,57.1},{49.5,54.8},{49.8,57.3},{49.9,56.0}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [577959] = { -- Shen'dralar Pylon
            [objectKeys.spawns] = {[zoneIDs.SHEN_DRALAS] = {{43.68,34.74}}},
        },
        [577960] = { -- Shen'dralar Pylon
            [objectKeys.spawns] = {[zoneIDs.SHEN_DRALAS] = {{73.62,23.07}}},
        },
        [578937] = { -- Ripe Stormapple
            [objectKeys.name] = "Ripe Stormapple",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{46.2,78.4},{46.3,79.2},{46.4,80.2},{46.5,78.4},{46.5,78.5},{46.6,80.3},{46.6,80.7},{47.4,83.1},{47.6,83.6},{48.0,83.0},{48.7,83.6},{48.8,83.2},{48.8,84.5}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [578959] = { -- Flutterfly Dust
            [objectKeys.name] = "Flutterfly Dust",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{46.9,76.9},{47.8,76.4},{47.8,76.5},{48.0,79.5},{48.2,78.4},{48.2,78.5},{48.4,73.7},{48.7,75.5},{48.7,79.1},{48.8,75.4},{48.9,82.0},{49.3,74.1},{49.6,77.3},{50.0,75.2},{50.0,81.1},{50.3,72.5},{50.3,73.5},{50.3,79.7},{50.4,77.6},{50.4,82.4},{50.4,82.5},{50.5,77.5},{50.5,79.6},{50.5,82.6},{50.8,80.9},{51.1,83.5},{51.2,81.8},{51.4,76.0},{51.4,77.0},{51.5,75.9},{51.5,77.1},{51.8,83.4},{51.8,83.5},{51.9,82.1},{52.7,79.4},{52.8,79.7},{53.6,81.8},{54.5,80.0}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [581792] = { -- Detonator
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{38.72,83.6}}},
        },
        [581820] = { -- Dusty Bedroll
            [objectKeys.name] = "Dusty Bedroll",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{52.08,69.4}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [586726] = { -- Portal To Rohashi Spires
            [objectKeys.name] = "Portal To Rohashi Spires",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{65.55,50.33}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [587339] = { -- Accursed Skull
            [objectKeys.name] = "Accursed Skull",
            [objectKeys.spawns] = {[zoneIDs.DESOLACE] = {{42.48,82.05}}},
            [objectKeys.zoneID] = zoneIDs.DESOLACE,
        },
        [602722] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{69.16,47.52}}},
        },
        [612179] = { -- Earth Song Splash
            [objectKeys.spawns] = {[zoneIDs.MARAUDON] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.MARAUDON,
        },
        [613286] = { -- Raw Windstone
            [objectKeys.name] = "Raw Windstone",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{35.8,30.77},{39.31,27.71},{38.28,29.99},{38.55,34.39},{40.38,30.47},{42.87,28.75},{45.33,29.14},{44.27,27.28},{41.51,26.94},{43.82,25.43},{44.23,24.95},{43.48,23.85},{42.82,22.27},{41.92,23.71},{44.17,22.29},{44.98,19.78},{46.59,17.83},{48.28,19.05},{46.94,20.9},{47.19,23.55},{46.61,24.6},{49.92,24.2},{48.29,25.67},{47.4,26.43},{46.76,27.94},{48.13,29.3},{46.62,31.21}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [613773] = { -- Ashen Soil
            [objectKeys.name] = "Ashen Soil",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{71.28,48.83}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [613843] = { -- Wall of Fire
            [objectKeys.name] = "Wall of Fire",
            [objectKeys.spawns] = {[zoneIDs.DESOLACE] = {{80.49,76.61},{80.61,76.96}}},
            [objectKeys.zoneID] = zoneIDs.DESOLACE,
        },
        [614524] = { -- Cauldron of Agamaggan's Blood
            [objectKeys.name] = "Cauldron of Agamaggan's Blood",
            [objectKeys.spawns] = {[zoneIDs.THE_BARRENS] = {{49.12,93.47}}},
            [objectKeys.zoneID] = zoneIDs.THE_BARRENS,
        },
        [614679] = { -- Crest of Lordaeron
            [objectKeys.name] = "Crest of Lordaeron",
            [objectKeys.spawns] = {[zoneIDs.RUINS_OF_LORDAERON] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.RUINS_OF_LORDAERON,
        },
        [616466] = { -- Construct Parts
            [objectKeys.name] = "Construct Parts",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{49.4,46.0},{49.6,45.9},{50.0,44.8},{50.7,44.3},{50.7,44.5},{51.6,46.6},{52.4,45.8},{52.5,45.8},{52.8,49.7},{52.9,51.7},{53.1,47.7},{53.1,51.4},{53.5,50.4},{53.6,50.5}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [616467] = { -- Construct Parts
            [objectKeys.name] = "Construct Parts",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.3,74.5},{43.9,75.4},{43.9,75.5},{44.7,73.4},{44.8,74.2},{44.8,76.7}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [616468] = { -- Construct Parts
            [objectKeys.name] = "Construct Parts",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{51.4,67.5},{51.5,67.6},{51.9,65.6},{51.9,67.1},{52.8,64.8},{52.9,66.1}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [617129] = { -- Dried Hanging Herbs
            [objectKeys.name] = "Dried Hanging Herbs",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{20.3,78.3},{20.3,78.5},{20.9,78.9}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [617854] = { -- Forge
            [objectKeys.name] = "Forge",
            [objectKeys.spawns] = {[zoneIDs.SHEN_DRALAS] = {{41.89,78.95}}},
            [objectKeys.zoneID] = zoneIDs.SHEN_DRALAS,
        },
        [617856] = { -- Blacksmith's Anvil
            [objectKeys.name] = "Blacksmith's Anvil",
            [objectKeys.spawns] = {[zoneIDs.SHEN_DRALAS] = {{42,78.93}}},
            [objectKeys.zoneID] = zoneIDs.SHEN_DRALAS,
        },
        [617674] = { -- Arvensus Shadowsong
            [objectKeys.name] = "Arvensus Shadowsong",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{40.98,64.09}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [617675] = { -- Raani Windgazer
            [objectKeys.name] = "Raani Windgazer",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{41.13,64.07}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [617704] = { -- Bloody Note
            [objectKeys.name] = "Bloody Note",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.37,62.07}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [617839] = { -- Hippogryph Down
            [objectKeys.name] = "Hippogryph Down",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{36.63,59.11},{33.19,54.37},{33.99,55.29},{35.11,54.07},{35.79,55.33},{36.02,54.29},{36.75,54.67},{36.84,53.31},{36.82,52.45},{36.03,52},{36.5,50.88},{37.19,51.2},{37.84,51.04}}}, -- WIP
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [621767] = { -- Loamy Soil
            [objectKeys.name] = "Loamy Soil",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{37.3,65.3},{37.4,63.4},{37.5,65.6},{37.7,61.4},{37.9,60.1},{38.2,63.3},{38.2,65.2},{38.3,63.5},{38.4,58.9},{38.7,62.3},{38.7,62.7},{39,59.8},{39.1,64.3},{39.1,64.7},{39.5,60.6},{39.7,62.9}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [621813] = { -- Loose Soil
            [objectKeys.name] = "Loose Soil",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{46.9,44.4},{47.2,44.9},{48.4,43.2},{48.4,44.1},{48.4,44.8},{48.5,43.3},{48.5,44.7},{48.6,43.8}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [621892] = { -- Mishandled Seed Pod
            [objectKeys.name] = "Mishandled Seed Pod",
        },
        [623295] = { -- Abandoned Belongings
            [objectKeys.name] = "Abandoned Belongings",
        },
        [629065] = { -- Enchanted Silver Ingot
            [objectKeys.spawns] = {[zoneIDs.SHADOWFANG_KEEP] = {{-1,-1}}},
        },
        [629302] = { -- Moonlight Lantern
            [objectKeys.name] = "Moonlight Lantern",
        },
        [629425] = { -- Cannon Ammunition
            [objectKeys.name] = "Cannon Ammunition",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{88.27,25.77}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [629426] = { -- Cannon Ammunition
            [objectKeys.name] = "Cannon Ammunition",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{90.63,29.45}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [629427] = { -- Cannon Ammunition
            [objectKeys.name] = "Cannon Ammunition",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{90.87,39.35}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [630533] = { -- Fresh Wreckage
            [objectKeys.name] = "Fresh Wreckage",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{74.4,72.4}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [630604] = { -- Perfumed Note
            [objectKeys.name] = "Perfumed Note",
            [objectKeys.spawns] = {[zoneIDs.ALCAZ_PRISON] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.ALCAZ_PRISON,
            [objectKeys.questStarts] = {95263,96369},
            [objectKeys.questEnds] = {95262,95454},
        },
        [630760] = { -- Deadwood Cauldron
            [objectKeys.name] = "Deadwood Cauldron",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{31.24,56.62}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [630780] = { -- Deadwood Cauldron
            [objectKeys.name] = "Deadwood Cauldron",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{30.48,58.14}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [630887] = { -- Venture Co. Ledger
            [objectKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{42.77,18.54}}},
        },
        [631299] = { -- Skyborne Portal to Stormwind
            [objectKeys.name] = "Skyborne Portal to Stormwind",
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{12.04,56.21}}},
            [objectKeys.zoneID] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [639870] = { -- Bloodsail Trunk
            [objectKeys.name] = "Bloodsail Trunk",
            [objectKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{29.85,71}}},
            [objectKeys.zoneID] = zoneIDs.STRANGLETHORN_VALE,
        },
        [642327] = { -- Ruined War Machinery
            [objectKeys.name] = "Ruined War Machinery",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{66.37,78.98}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [642498] = { -- Ruined War Machinery
            [objectKeys.name] = "Ruined War Machinery",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{62.81,82.82}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [642501] = { -- Ruined War Machinery
            [objectKeys.name] = "Ruined War Machinery",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{66.23,83.32}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [642517] = { -- Burned Memorial Candle
            [objectKeys.name] = "Burned Memorial Candle",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{61.7,83.65},{61.89,83.9},{61.95,83.79},{62.02,83.7},{62.09,83.61},{62.02,83.49},{61.95,83.6},{61.89,83.69}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [642518] = { -- Druidic Shrine
            [objectKeys.name] = "Druidic Shrine",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{66.7,84.3}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [642744] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{30.38,49.19}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [642745] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{30.32,25.52}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [642943] = { -- The First Tablet of I'lalai
            [objectKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [642944] = { -- The Second Tablet of I'lalai
            [objectKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [642945] = { -- The Third Tablet of I'lalai
            [objectKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [642946] = { -- The Fourth Tablet of I'lalai
            [objectKeys.spawns] = {[zoneIDs.THE_DROWNED_CITY] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_DROWNED_CITY,
        },
        [644436] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{71.42,61.6}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644437] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{69.72,51.71}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644438] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{62.17,51.64}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644439] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{62.23,36.4}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644440] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{69.76,36.5}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644441] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{66.53,50.48}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644464] = { -- Anvil
            [objectKeys.name] = "Anvil", -- generic Anvil object ID
            [objectKeys.spawns] = {
                [zoneIDs.ZEPHRAS_ISLE] = {{53.91,39.08},{44.9,44.4},{65.51,80.32},{65.5,80.25}},
            },
        },
        [644488] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{68.16,38.26}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [644494] = { -- Forge
            [objectKeys.name] = "Forge", -- generic Forge object ID
            [objectKeys.spawns] = {
                [zoneIDs.ZEPHRAS_ISLE] = {{53.96,39.12},{44.88,44.49},{65.5,80.07}},
            },
        },
        [648579] = { -- Drained Crystal Fragment
            [objectKeys.name] = "Drained Crystal Fragment",
            [objectKeys.spawns] = {[zoneIDs.THE_SHAPERS_TERRACE] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [649051] = { -- Wanted: Incinerator Gar'im
            [objectKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{24.29,46.18}}},
        },
        [649094] = { -- Rock Pile
            [objectKeys.name] = "Rock Pile",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{65.2,25},{66.4,25.5},{67.1,29},{68.4,29.2},{68.5,29.1},{74.8,39.6}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [649097] = { -- Charged Crystal Fragment
            [objectKeys.spawns] = {[zoneIDs.THE_SHAPERS_TERRACE] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [649099] = { -- Fiery Crystal Fragment
            [objectKeys.spawns] = {[zoneIDs.THE_SHAPERS_TERRACE] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [649100] = { -- Noxious Crystal Fragment
            [objectKeys.spawns] = {[zoneIDs.THE_SHAPERS_TERRACE] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [649103] = { -- Moist Crystal Fragment
            [objectKeys.spawns] = {[zoneIDs.THE_SHAPERS_TERRACE] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_SHAPERS_TERRACE,
        },
        [649370] = { -- Freshwater Spout
            [objectKeys.name] = "Freshwater Spout",
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{61.97,56.26}}},
            [objectKeys.zoneID] = zoneIDs.RIVERGLADES,
        },
        [650234] = { -- Loose Cog
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{19.4,62.7},{58.28,84.19},{66.2,78.97},{66.17,83.28},{66.18,85.41},{75.26,77.39}}},
        },
        [650428] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.IRONFORGE] = {{71.32,72.15}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [650577] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.IRONFORGE] = {{20.95,52.41}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [650593] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.IRONFORGE] = {{33.21,64.66}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [650666] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.IRONFORGE] = {{72.27,49.08}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [650929] = { -- The Lost Magic of the Runemasters
            [objectKeys.spawns] = {[zoneIDs.SCARLET_MONASTERY] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.SCARLET_MONASTERY,
        },
        [651604] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{12.83,52.82}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [651979] = { -- Northern Sentinel Stone
            [objectKeys.name] = "Northern Sentinel Stone",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{83.15,26.61}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [651986] = { -- Southern Sentinel Stone
            [objectKeys.name] = "Southern Sentinel Stone",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{84.78,36.53}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [651987] = { -- Western Sentinel Stone
            [objectKeys.name] = "Western Sentinel Stone",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{68.33,27.24}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [652140] = { -- Bony Remains
            [objectKeys.name] = "Bony Remains",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{69.35,21.74}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [652323] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{43.34,44.2}}},
        },
        [652324] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{62.28,73.74}}},
        },
        [656700] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{26.7,76.36}}},
        },
        [656748] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{27.28,77.41}}},
        },
        [656804] = { -- Bony Remains
            [objectKeys.name] = "Bony Remains",
            --[objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{50,50}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [656808] = { -- Bony Remains
            [objectKeys.name] = "Bony Remains",
            --[objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{50,50}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [652227] = { -- Dwarven Heirloom
            [objectKeys.name] = "Dwarven Heirloom",
            [objectKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [652228] = { -- Dwarven Heirloom
            [objectKeys.name] = "Dwarven Heirloom",
            [objectKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [653847] = { -- Loose Floorboard
            [objectKeys.name] = "Loose Floorboard",
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{43.37,67.83}}}, -- wowhead, adjust
            [objectKeys.zoneID] = zoneIDs.WESTFALL,
        },
        [654846] = { -- Lost Journal
            [objectKeys.spawns] = {[zoneIDs.TELDRASSIL] = {{59.07,39.55}}},
        },
        [655669] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{70.96,49.82}}},
        },
        [656180] = { -- Raider's Bow
            [objectKeys.spawns] = {[zoneIDs.DUROTAR] = {{59.39,56.41}}},
        },
        [656181] = { -- Raider's Battleaxe
            [objectKeys.spawns] = {[zoneIDs.DUROTAR] = {{57.37,56.43}}},
        },
        [656182] = { -- Raider's Shield
            [objectKeys.spawns] = {[zoneIDs.DUROTAR] = {{56.54,53}}},
        },
        [656668] = { -- South Bonfire
            [objectKeys.name] = "South Bonfire",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{48.97,36.15}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [656669] = { -- Southeast Bonfire
            [objectKeys.name] = "Southeast Bonfire",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{54.9,10.11}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [656681] = { -- Dalaran Tome
            [objectKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        [656786] = { -- Troll Remains
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{61.64,41.5}}},
        },
        [656809] = { -- Pile of Nails
            [objectKeys.name] = "Pile of Nails",
        },
        [656812] = { -- Bracket
            [objectKeys.name] = "Bracket",
        },
        [658827] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{33.82,21.96}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658919] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{53.66,65.86}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658920] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{38.15,74.81}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658921] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{81.52,21.1}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658922] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{48.38,37.93}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658923] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{51.79,59.21}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658924] = { -- Mailbox
            [objectKeys.questStarts_remove] = {5725},
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{60.84,55.49}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658925] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{45.65,54.08}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658926] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{51.81,47}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658927] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{49.45,71.24}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [658970] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{62.27,40.51}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [659159] = { -- Mailbox
            [objectKeys.questStarts_remove] = {1486},
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{50.68,70.38}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [659199] = { -- Ashen Soil
            [objectKeys.name] = "Ashen Soil",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{69.31,45.55}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [659200] = { -- Ashen Soil
            [objectKeys.name] = "Ashen Soil",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{70.13,48.62}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [659816] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{78.6,53.77}}},
        },
        [659829] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{58.68,45.46}}},
            [objectKeys.factionID] = 29, -- horde only
        },
        [659837] = { -- Mailbox
            --[objectKeys.spawns] = {[zoneIDs.RIVERGLADES] = {{58.68,45.46}}}, -- TODO
            [objectKeys.factionID] = 80, -- alliance only
        },
        [660600] = { -- Gatehouse Door
            [objectKeys.name] = "Gatehouse Door",
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{66.48,74.8}}},
            [objectKeys.zoneID] = zoneIDs.STORMWIND_CITY,
        },
        [660624] = { -- The Coldbringer's Eye
            [objectKeys.name] = "The Coldbringer's Eye",
            [objectKeys.spawns] = {[zoneIDs.RAZORFEN_DOWNS] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.RAZORFEN_DOWNS,
        },
        [660652] = { -- Shard of Pure Light
            [objectKeys.spawns] = {[zoneIDs.MARAUDON] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.MARAUDON,
        },
        [660729] = { -- The Forsaken Ally
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{76.48,30.4}}},
        },
        [660730] = { -- Trollbane Conquests
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{75.62,30.49}}},
        },
        [660731] = { -- Field Accounts of Horde Razings
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{76.02,31.01}}},
        },
        [660732] = { -- Cycles of Morality
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{76.25,29.19}}},
        },
        [660739] = { -- Ritual Fire
            [objectKeys.questEnds_add] = {95805},
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{56.61,88.7}}},
        },
        [660848] = { -- Kuramaa's Stump
            [objectKeys.name] = "Kuramaa's Stump",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{42.35,68.82}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [661516] = { -- Thoroughly Scavenged Supplies
            [objectKeys.spawns] = {[zoneIDs.STRANGLETHORN_VALE] = {{31.47,12.88}}},
        },
        [664122] = { -- Gozwin's Mechanic's Log
            [objectKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{27.27,62.86}}},
        },
        [665289] = { -- Discarded Fishing Toolbox
            [objectKeys.spawns] = {[zoneIDs.LOCH_MODAN] = {{45.68,43.29},{48.1,39.4},{48.9,54.1},{50.5,53.5}}},
        },
        [665373] = { -- Incense Burner
            [objectKeys.name] = "Incense Burner",
            [objectKeys.spawns] = {[zoneIDs.THUNDER_BLUFF] = {{53.02,87.84}}},
            [objectKeys.zoneID] = zoneIDs.THUNDER_BLUFF,
        },
        [668003] = { -- Etched Stone
            [objectKeys.name] = "Etched Stone",
            [objectKeys.spawns] = {[zoneIDs.BADLANDS] = {{31.72,60.99}}},
            [objectKeys.zoneID] = zoneIDs.BADLANDS,
        },
        [668004] = { -- Etched Stone
            [objectKeys.name] = "Etched Stone",
            [objectKeys.spawns] = {[zoneIDs.BADLANDS] = {{28.38,60.69}}},
            [objectKeys.zoneID] = zoneIDs.BADLANDS,
        },
        [668183] = { -- Argent Wayfinder
            [objectKeys.spawns] = {[zoneIDs.EASTERN_PLAGUELANDS] = {{4.04,32.99}}},
        },
        [670359] = { -- Forgotten Brazier
            [objectKeys.name] = "Forgotten Brazier",
            [objectKeys.spawns] = {[zoneIDs.BURNING_STEPPES] = {{72.5,69.09}}},
            [objectKeys.zoneID] = zoneIDs.BURNING_STEPPES,
        },
        [670427] = { -- Warden's Footlocker
            [objectKeys.name] = "Warden's Footlocker",
            [objectKeys.spawns] = {[zoneIDs.ALTERAC_MOUNTAINS] = {{16.3,89.31}}},
            [objectKeys.zoneID] = zoneIDs.ALTERAC_MOUNTAINS,
        },
        [670962] = { -- Nord'el
            [objectKeys.name] = "Nord'el",
        },
        [672628] = { -- Othmar's Head
            [objectKeys.name] = "Othmar's Head",
            [objectKeys.spawns] = {[zoneIDs.UNDERCITY] = {{45.98,61.92}}},
            [objectKeys.zoneID] = zoneIDs.UNDERCITY,
        },
        [673101] = { -- Tarantula Egg
            [objectKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{46.0,42.1},{46.1,37.3},{46.3,40.4},{46.3,40.8},{46.4,37.8},{46.4,44.3},{46.5,37.7},{46.5,40.6},{46.6,37.2},{46.6,39.7},{46.6,42.0},{46.8,45.2},{47.1,43.5},{47.2,43.3},{47.4,38.7},{47.6,44.5},{48.3,37.7},{48.3,46.1},{48.4,38.5},{48.4,44.4},{48.5,38.2},{49.3,44.6},{49.4,38.5},{49.5,37.8},{49.6,39.0},{49.7,44.9},{50.5,38.8},{50.7,40.4},{50.7,40.5},{50.7,44.6},{52.0,45.9},{52.2,42.2},{52.2,42.5},{52.2,43.7},{52.5,42.3}}},
            [objectKeys.zoneID] = zoneIDs.REDRIDGE_MOUNTAINS,
        },
        [673378] = { -- Oracle Tree Bark
            [objectKeys.questStarts_add] = {940},
        },
        [673385] = { -- Blackrock Supplies
            [objectKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{63.8,78.4},{63.8,78.5},{67.4,78.9},{67.7,78.8},{68.8,79.4},{68.9,78.1},{69.0,80.3},{69.2,80.5},{69.3,83.7},{69.7,77.9},{69.7,80.4},{69.7,80.9},{69.8,77.4},{70.1,82.8},{70.4,85.0},{70.5,85.0},{70.7,78.7},{70.8,80.9},{71.0,80.4},{72.0,83.3},{72.2,69.5},{72.4,69.4},{72.5,69.3},{72.6,69.5},{72.7,66.4},{72.7,86.6},{72.8,73.2},{72.8,73.5},{72.9,67.0},{73.0,85.9}}},
        },
        [673390] = { -- Weapon Rack
            [objectKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{68.2,79.0},{68.4,79.8},{68.6,79.7},{69.4,82.3},{69.6,82.1},{69.9,82.5},{70.4,73.6},{70.6,73.9},{70.7,73.4},{70.7,81.4},{70.7,81.5},{70.9,84.4},{70.9,84.5},{72.1,67.1},{72.4,86.1},{72.5,86.2},{73.4,68.6},{73.6,68.4},{73.6,69.0},{73.8,71.2},{73.8,71.5}}},
        },
        [673399] = { -- Stolen Weapon
            [objectKeys.spawns] = {[zoneIDs.REDRIDGE_MOUNTAINS] = {{63.4,78.5},{63.7,78.4},{63.8,78.6},{65.2,76.0},{67.2,80.2},{67.2,80.5},{67.5,80.2},{68.8,78.3},{69.0,79.8},{69.1,79.1},{71.4,73.4},{71.4,73.6},{71.5,73.4},{71.5,73.5},{72.5,86.4},{72.6,86.5},{72.7,69.3},{72.8,69.7}}},
        },
        [673474] = { -- Treaty of Understanding
            [objectKeys.name] = "Treaty of Understanding",
            [objectKeys.spawns] = {[zoneIDs.THE_HALL_OF_THANES] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.THE_HALL_OF_THANES,
        },
        [673494] = { -- Shredder Operation Instructions
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{58.63,47.31}}},
            [objectKeys.zoneID] = zoneIDs.MULGORE,
        },
        [673496] = { -- Barrens Operations Best Practices
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{61.67,47.31}}},
            [objectKeys.zoneID] = zoneIDs.MULGORE,
        },
        [673497] = { -- One "Gerenzo", of Stonetalon
            [objectKeys.spawns] = {[zoneIDs.MULGORE] = {{59.02,46.41}}},
            [objectKeys.zoneID] = zoneIDs.MULGORE,
        },
        [676059] = { -- Ancient Hilt
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{58.16,24.01}}},
        },
        [677486] = { -- Wilting Dreamfoil
            [objectKeys.name] = "Wilting Dreamfoil",
        },
        [678585] = { -- Essene's Waterskin
            [objectKeys.name] = "Essene's Waterskin",
        },
        [678590] = { -- Essene's Spellbook
            [objectKeys.name] = "Essene's Spellbook",
        },
        [687845] = { -- Essene's Necklace
            [objectKeys.name] = "Essene's Necklace",
        },
        [693669] = { -- Weapon Piece
            [objectKeys.spawns] = {[zoneIDs.DUROTAR] = {{60.11,44.8}}},
        },
        [693670] = { -- Strange Debris
            [objectKeys.spawns] = {[zoneIDs.DUROTAR] = {{60.08,42.45}}},
        },
        [693674] = { -- Abandoned Dagger
            [objectKeys.spawns] = {[zoneIDs.DUROTAR] = {{58.85,44.35}}},
        },
        [694801] = { -- Winter Veil Gift
            [objectKeys.questStarts_add] = {99145},
            [objectKeys.questEnds_add] = {99145},
        },
        [694895] = { -- Glowing Crystal Fragment
            [objectKeys.spawns] = {[zoneIDs.TIRISFAL_GLADES] = {{9.74,69.43}}},
        },
        [695222] = { -- Coalbeard's Rifle
            [objectKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{52.1,44.04}}},
        },
        [695223] = { -- Sunhammer's Rifle
            [objectKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{59.92,50.1}}},
        },
        [695277] = { -- Stoneanvil's Rifle
            [objectKeys.spawns] = {[zoneIDs.DUN_MOROGH] = {{53.16,58.78}}},
        },
        [696264] = { -- Mailbox
            [objectKeys.questStarts_remove] = {151},
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{61.58,70.74}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696265] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{62.51,74.73}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696266] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{72.85,48.62}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696267] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{75.72,64.63}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696268] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{64.65,36.96}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696269] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{72.48,69.21}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696270] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{54.59,57.57}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696271] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{49.63,87}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696272] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{40.84,61.91}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696273] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{45.66,53.97}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696274] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{37.9,34.35}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696275] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{50.92,70.4}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696276] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{57.4,71.71}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696277] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{54.64,62.89}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696278] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{60.66,50.57}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696279] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{67.35,49.78}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696280] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{61.5,43.37}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696281] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{66.63,65.39}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696374] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{74.54,55.39}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696434] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{50.58,89.74}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696607] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{36.8,69.2}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [696751] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.STORMWIND_CITY] = {{61.63,76.07}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [697118] = { -- Windstone Formation
            [objectKeys.name] = "Windstone Formation",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{47.0,69.0},{47.3,69.7},{47.4,68.3},{47.5,68.6},{47.7,70.0},{47.8,67.5},{48.6,68.5}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [703257] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{58.24,76.47}}},
        },
        [703896] = { -- Mailbox
            [objectKeys.spawns] = {[zoneIDs.DARNASSUS] = {{59.02,56.11}}},
            [objectKeys.factionID] = 80, -- alliance only
        },
        [707086] = { -- Crow Effigy
            [objectKeys.name] = "Crow Effigy",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{41.5,45.38}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [708078] = { -- Fragmented Sentry
            [objectKeys.name] = "Fragmented Sentry",
            [objectKeys.spawns] = {[zoneIDs.CITY_OF_DALARAN] = {{-1,-1}}},
            [objectKeys.zoneID] = zoneIDs.CITY_OF_DALARAN,
        },
        -- For Forever fixes 460001-469999
        [460001] = { -- Elemental Convergence
            [objectKeys.name] = "Elemental Convergence",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{48.28,20.62}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [460002] = { -- Leyline
            [objectKeys.name] = "Leyline",
            [objectKeys.spawns] = {[zoneIDs.ZEPHRAS_ISLE] = {{46.29,17.87}}},
            [objectKeys.zoneID] = zoneIDs.ZEPHRAS_ISLE,
        },
        [460004] = { -- Deadwood Pond
            [objectKeys.name] = "Deadwood Pond",
            [objectKeys.spawns] = {[zoneIDs.MOUNT_HYJAL] = {{23.47,67.04}}},
            [objectKeys.zoneID] = zoneIDs.MOUNT_HYJAL,
        },
        [460005] = { -- Jansen Stead Water Well
            [objectKeys.name] = "Jansen Stead Water Well",
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{56.62,18.69}}},
            [objectKeys.zoneID] = zoneIDs.WESTFALL,
        },
        [460006] = { -- Molsen Farm Water Well
            [objectKeys.name] = "Molsen Farm Water Well",
            [objectKeys.spawns] = {[zoneIDs.WESTFALL] = {{46.08,38.14}}},
            [objectKeys.zoneID] = zoneIDs.WESTFALL,
        },
    }
end

-- Dynamic Corrections: selected from character/game facts such as faction, race or class.
-- These override legacy Dynamic Corrections and all Static Corrections at query time.
function ForeverObjectFixes:LoadDynamic()
    local objectKeys = QuestieDB.objectKeys
    local zoneIDs = ZoneDB.zoneIDs

    local objectFixesHorde = {
        [644464] = { -- Anvil
            [objectKeys.zoneID] = zoneIDs.ORGRIMMAR,
        },
        [694801] = { -- Winter Veil Gift
            [objectKeys.spawns] = {[zoneIDs.ORGRIMMAR] = {{52.43,69.27}}},
            [objectKeys.zoneID] = zoneIDs.ORGRIMMAR,
        },
    }

    local objectFixesAlliance = {
        [644464] = { -- Anvil
            [objectKeys.zoneID] = zoneIDs.IRONFORGE,
        },
        [694801] = { -- Winter Veil Gift
            [objectKeys.spawns] = {[zoneIDs.IRONFORGE] = {{33.71,65.85}}},
            [objectKeys.zoneID] = zoneIDs.IRONFORGE,
        },
    }

    if UnitFactionGroup("Player") == "Horde" then
        return objectFixesHorde
    else
        return objectFixesAlliance
    end
end
