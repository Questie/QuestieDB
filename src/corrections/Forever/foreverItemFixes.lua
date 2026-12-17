---@class ForeverItemFixes
local ForeverItemFixes = QuestieLoader:CreateModule("ForeverItemFixes")

---@type QuestieDB
local QuestieDB = QuestieLoader:ImportModule("QuestieDB")

-- Static Corrections: shared by all characters and folded in during Generation.
function ForeverItemFixes:Load()
    local itemKeys = QuestieDB.itemKeys
    local itemClasses = QuestieDB.itemClasses

    return {
        [159] = { -- Refreshing Spring Water
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [414] = { -- Dalaran Sharp
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [422] = { -- Dwarven Mild
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [750] = { -- Tough Wolf Meat
            [itemKeys.npcDrops_remove] = {238425,238426,238427,247809},
        },
        [769] = { -- Chunk of Boar Meat
            [itemKeys.npcDrops_add] = {255851},
        },
        [780] = { -- Torn Murloc Fin
            [itemKeys.npcDrops_remove] = {202060},
        },
        [915] = { -- Red Silk Bandana
            [itemKeys.npcDrops_remove] = {234979},
        },
        [1179] = { -- Ice Cold Milk
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [1205] = { -- Melon Juice
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [1645] = { -- Moonberry Juice
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [1707] = { -- Stormwind Brie
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [1708] = { -- Sweet Nectar
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [2070] = { -- Darnassian Bleu
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [2320] = { -- Coarse Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [2321] = { -- Fine Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [2325] = { -- Black Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [2604] = { -- Red Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [2678] = { -- Mild Spices
            [itemKeys.vendors_add] = {255701},
        },
        [2692] = { -- Hot Spices
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [2880] = { -- Weak Flux
            [itemKeys.vendors_add] = {255701},
        },
        [2901] = { -- Mining Pick
            [itemKeys.vendors_add] = {255701},
        },
        [2928] = { -- Dust of Decay
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [3371] = { -- Empty Vial
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [3372] = { -- Leaded Vial
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [3466] = { -- Strong Flux
            [itemKeys.vendors_add] = {255701},
        },
        [3713] = { -- Soothing Spices
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [3825] = { -- Elixir of Lesser Fortitude
            [itemKeys.name] = "Elixir of Lesser Fortitude",
        },
        [3830] = { -- Recipe: Elixir of Lesser Fortitude
            [itemKeys.name] = "Recipe: Elixir of Lesser Fortitude",
        },
        [3857] = { -- Coal
            [itemKeys.vendors_add] = {255701},
        },
        [3927] = { -- Fine Aged Cheddar
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [4289] = { -- Salt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [4291] = { -- Silken Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [4340] = { -- Gray Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [4341] = { -- Yellow Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [4342] = { -- Purple Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [4399] = { -- Wooden Stock
            [itemKeys.vendors_add] = {255701},
        },
        [4400] = { -- Heavy Stock
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [4536] = { -- Shiny Red Apple
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [4537] = { -- Tel'Abim Banana
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [4538] = { -- Snapvine Watermelon
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [4539] = { -- Goldenbark Apple
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [4602] = { -- Moon Harvest Pumpkin
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [4871] = { -- Searing Collar
            [itemKeys.npcDrops_remove] = {232994},
        },
        [5078] = { -- Theramore Medal
            [itemKeys.npcDrops_remove] = {261485},
        },
        [5085] = { -- Bristleback Quilboar Tusk
            [itemKeys.npcDrops_remove] = {268624},
        },
        [5220] = { -- Gnarlpine Fang
            [itemKeys.npcDrops] = {2006,2007,2008,2009,2010,2011,2012,2013,2014,2152,7235,14428,14429},
        },
        [5803] = { -- Speck of Dream Dust
            [itemKeys.npcDrops_remove] = {743},
        },
        [5805] = { -- Heart of Zeal
            [itemKeys.npcDrops_remove] = {245507},
        },
        [6217] = { -- Copper Rod
            [itemKeys.vendors_add] = {255701},
        },
        [6256] = { -- Fishing Pole
            [itemKeys.vendors_add] = {255701},
        },
        [6529] = { -- Shiny Bauble
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
        },
        [6530] = { -- Nightcrawlers
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [6532] = { -- Bright Baubles
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [6889] = { -- Small Egg
            [itemKeys.npcDrops_add] = {251261,251284,251291},
        },
        [7005] = { -- Skinning Knife
            [itemKeys.vendors_add] = {255701},
        },
        [8343] = { -- Heavy Silken Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [8766] = { -- Morning Glory Dew
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [8925] = { -- Crystal Vial
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255701},
        },
        [8932] = { -- Alterac Swiss
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [8953] = { -- Deep Fried Plantains
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.vendors_add] = {255703},
        },
        [9299] = { -- Thermaplugg's Safe Combination
            [itemKeys.npcDrops] = {7800},
        },
        [9319] = { -- Nimboya's Laden Pike
            [itemKeys.class] = itemClasses.QUEST,
        },
        [10663] = { -- Essence of Hakkar
            [itemKeys.npcDrops] = {8443},
        },
        [10687] = { -- Empty Vial Labeled #1
            [itemKeys.class] = itemClasses.QUEST,
        },
        [10688] = { -- Empty Vial Labeled #2
            [itemKeys.class] = itemClasses.QUEST,
        },
        [10689] = { -- Empty Vial Labeled #3
            [itemKeys.class] = itemClasses.QUEST,
        },
        [10690] = { -- Empty Vial Labeled #4
            [itemKeys.class] = itemClasses.QUEST,
        },
        [11080] = { -- Gor'tesh's Lopped Off Head
            [itemKeys.npcDrops] = {9176},
        },
        [12263] = { -- Caged Worg Pup
            [itemKeys.npcDrops] = {10221},
        },
        [13545] = { -- Shellfish
            [itemKeys.npcDrops] = {},
        },
        [14395] = { -- Spells of Shadow
            [itemKeys.npcDrops_remove] = {238461},
        },
        [14396] = { -- Incantations from the Nether
            [itemKeys.npcDrops_remove] = {238461},
        },
        [16673] = { -- Cord of Elements
            [itemKeys.npcDrops_add] = {9736},
            [itemKeys.npcDrops_remove] = {9046},
        },
        [16680] = { -- Beaststalker's Belt
            [itemKeys.npcDrops_add] = {9736},
        },
        [16683] = { -- Magister's Bindings
            [itemKeys.npcDrops_add] = {9736},
        },
        [16703] = { -- Dreadmist Bracers
            [itemKeys.npcDrops_add] = {9736},
        },
        [16713] = { -- Shadowcraft Belt
            [itemKeys.npcDrops_add] = {9736},
            [itemKeys.npcDrops_remove] = {9046},
        },
        [16716] = { -- Wildheart Belt
            [itemKeys.npcDrops_add] = {9736},
        },
        [16723] = { -- Lightforge Belt
            [itemKeys.npcDrops_remove] = {12128},
        },
        [16735] = { -- Bracers of Valor
            [itemKeys.npcDrops_add] = {9736},
        },
        [16786] = { -- Black Dragonspawn Eye
            [itemKeys.npcDrops_remove] = {12463,12464,12465,12467,12468,12739,230775},
        },
        [16976] = { -- Murgut's Totem
            [itemKeys.npcDrops] = {},
        },
        [19034] = { -- Lard's Lunch
            [itemKeys.objectDrops] = {},
        },
        [21211] = { -- Pouch of Reindeer Dust
            [itemKeys.npcDrops] = {},
        },
        [206157] = { -- Seaforium Mining Charge
            [itemKeys.name] = "Seaforium Mining Charge",
            [itemKeys.objectDrops] = {403041},
            [itemKeys.class] = itemClasses.QUEST,
        },
        [206159] = { -- Venture Co Disguise
            [itemKeys.name] = "Venture Co Disguise",
            [itemKeys.class] = itemClasses.QUEST,
        },
        [206170] = { -- Windfury Cone
            [itemKeys.name] = "Windfury Cone",
            [itemKeys.objectDrops] = {403105},
        },
        [206175] = { -- Pine Salve
            [itemKeys.name] = "Pine Salve",
            [itemKeys.class] = itemClasses.QUEST,
        },
        [206176] = { -- Mortar and Pestle
            [itemKeys.name] = "Mortar and Pestle",
            [itemKeys.class] = itemClasses.QUEST,
        },
        [206344] = { -- Knife Set
            [itemKeys.name] = "Knife Set",
            [itemKeys.class] = itemClasses.QUEST,
        },
        [206345] = { -- Fish Chunks
            [itemKeys.name] = "Fish Chunks",
            [itemKeys.class] = itemClasses.QUEST,
        },
        [207972] = { -- The Lessons of Ta'zo
            [itemKeys.name] = "The Lessons of Ta'zo",
            [itemKeys.objectDrops] = {405149},
        },
        [211273] = { -- Trapped Critter
            [itemKeys.class] = itemClasses.QUEST,
        },
        [213562] = { -- Bug Catching Net
            [itemKeys.class] = itemClasses.QUEST,
        },
        [213563] = { -- Field Guide
            [itemKeys.class] = itemClasses.QUEST,
        },
        [213565] = { -- Entomology Starter Kit
            [itemKeys.class] = itemClasses.QUEST,
            [itemKeys.vendors] = {217412},
        },
        [213566] = { -- Arbor Tarantula Specimen
            [itemKeys.name] = "Arbor Tarantula Specimen",
            [itemKeys.npcDrops] = {217588},
            [itemKeys.class] = itemClasses.QUEST,
        },
        [213567] = { -- Flesh Picker Specimen
            [itemKeys.name] = "Flesh Picker Specimen",
            [itemKeys.npcDrops] = {217590},
            [itemKeys.class] = itemClasses.QUEST,
        },
        [213568] = { -- Hay Weevil Specimen
            [itemKeys.name] = "Hay Weevil Specimen",
            [itemKeys.npcDrops] = {217589},
            [itemKeys.class] = itemClasses.QUEST,
        },
        [213127] = { -- Partial Mystical Notes
            [itemKeys.startQuest] = 95384,
        },
        [215817] = { -- Demons and You
            [itemKeys.name] = "Demons and You",
            [itemKeys.objectDrops] = {423898},
        },
        [217161] = { -- Torn Mystical Scroll
            [itemKeys.startQuest] = 95385,
        },
        [220346] = { -- Legends of the Tidesages
            [itemKeys.name] = "Legends of the Tidesages",
            [itemKeys.objectDrops] = {441248},
        },
        [220347] = { -- The Liminal and the Arcane
            [itemKeys.name] = "The Liminal and the Arcane",
            [itemKeys.objectDrops] = {441249},
        },
        [221497] = { -- Old Key
            [itemKeys.startQuest] = 95599,
        },
        [228138] = { -- The Knight and the Lady
            [itemKeys.name] = "The Knight and the Lady",
            [itemKeys.objectDrops] = {463208},
        },
        [228140] = { -- Scourge: Undead Menace or Misunderstood?
            [itemKeys.name] = "Scourge: Undead Menace or Misunderstood?",
            [itemKeys.objectDrops] = {463212},
        },
        [243203] = { -- Humongous Crystal
            [itemKeys.startQuest] = 90813,
        },
        [246680] = { -- Mana-Siphoning Wand
            [itemKeys.npcDrops] = {246920},
        },
        [246888] = { -- Humongous Crystal
            [itemKeys.startQuest] = 91607,
        },
        [248003] = { -- Geomancy for Curious Young Wizards
            [itemKeys.npcDrops] = {248474},
        },
        [248004] = { -- Arcane Explainer: Magical Stuff in Simple Words
            [itemKeys.npcDrops] = {471},
        },
        [252760] = { -- Stolen Shen'dar Supplies
            [itemKeys.npcDrops] = {252068,254596,259385,259398},
        },
        [254546] = { -- Jansen Stead Water Sample
            [itemKeys.objectDrops] = {460005},
        },
        [254547] = { -- Molsen Farm Water Sample
            [itemKeys.objectDrops] = {460006},
        },
        [254840] = { -- Imbued Tears
            [itemKeys.vendors] = {5398},
        },
        [254871] = { -- Bloody Note
            [itemKeys.objectDrops] = {617704},
        },
        [257945] = { -- Pilfered Windstone
            [itemKeys.npcDrops] = {251918,255534},
        },
        [258323] = { -- Missing Mail
            [itemKeys.npcDrops] = {7458},
        },
        [259461] = { -- Partially Digested Collar
            [itemKeys.startQuest] = 93568,
        },
        [259893] = { -- Corpsefeeder's Carapace
            [itemKeys.startQuest] = 93574,
        },
        [260247] = { -- Forlorn Necklace
            [itemKeys.startQuest] = 93609,
        },
        [260347] = { -- Tattered Journal
            [itemKeys.startQuest] = 93644,
        },
        [260452] = { -- Courier's Shipment
            [itemKeys.npcDrops] = {255831},
        },
        [260629] = { -- Spectral Spirits
            [itemKeys.vendors_add] = {255705},
        },
        [260631] = { -- Arcane Wine
            [itemKeys.vendors_add] = {255705},
        },
        [260632] = { -- Slushberry Brandy
            [itemKeys.vendors_add] = {255705},
        },
        [260633] = { -- Sip of Lemonale
            [itemKeys.vendors_add] = {255705},
        },
        [260883] = { -- Enchanted Gyrozephyr
            [itemKeys.objectDrops_remove] = {618329},
        },
        [264011] = { -- Craftsman's Writ: Elixir of Ogre's Strength
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264013] = { -- Craftsman's Writ: Lesser Mana Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264044] = { -- Craftsman's Writ: Dark Leather Shoulders
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [268535] = { -- Bloodied Insignia
            [itemKeys.npcDrops_add] = {250618,250622,250623,250624,250626,250627,250630,250656,250689,255109,255964},
        },
        [270887] = { -- Advertising License Application
            [itemKeys.startQuest] = 95819,
        },
        [270888] = { -- Advertising License Application
            [itemKeys.startQuest] = 95816,
        },
        [271612] = { -- Head of Scaldaron
            [itemKeys.startQuest] = 95935,
        },
        [271613] = { -- Head of Scaldaron
            [itemKeys.startQuest] = 95936,
        },
        [271629] = { -- Wood Bundle
            [itemKeys.class] = itemClasses.QUEST,
        },
        [249695] = { -- Fel-Tainted Flesh
            [itemKeys.npcDrops_remove] = {247249,255247,277474},
        },
        [249698] = { -- Feathered Charm Necklace
            [itemKeys.npcDrops_remove] = {247249,255247},
        },
        [273050] = { -- Blackmaw Pouch
            [itemKeys.npcDrops_remove] = {247249,255247,268865,277474},
        },
        [274151] = { -- Tender Nightsaber Haunch
            [itemKeys.class] = itemClasses.QUEST,
        },
        [274286] = { -- Durgen Dirgehammer's Head
            [itemKeys.npcDrops] = {261319},
        },
        [274289] = { -- Dwarven Heirloom
            [itemKeys.objectDrops_remove] = {457387},
        },
        [277154] = { -- Corrupted Gemstone
            [itemKeys.startQuest] = 96265,
        },
        [277194] = { -- Trollbane Conquests
            [itemKeys.objectDrops] = {660730},
        },
        [277195] = { -- The Forsaken Ally
            [itemKeys.objectDrops] = {660729},
        },
        [277196] = { -- Field Accounts of Horde Razings
            [itemKeys.objectDrops] = {660731},
        },
        [277197] = { -- Cycles of Morality
            [itemKeys.objectDrops] = {660732},
        },
        [278744] = { -- Mirage Mirror
            [itemKeys.startQuest] = 97821,
        },
        [280459] = { -- Crystal Infused Scale
            [itemKeys.startQuest] = 87494,
        },
        [281018] = { -- Scroll: RARE SERVICHI RADAR
            [itemKeys.npcDrops_remove] = {255247},
        },
        [281030] = { -- Treaty of Understanding
            [itemKeys.objectDrops] = {673474},
        },
        [281228] = { -- Filled Freshwater Phial
            [itemKeys.objectDrops] = {649370},
        },
        [285356] = { -- Advisor Emerson's Instructions
            [itemKeys.name] = "Advisor Emerson's Instructions",
            [itemKeys.npcDrops] = {275491},
        },
        [285357] = { -- Advisor Nazgrel's Instructions
            [itemKeys.name] = "Advisor Nazgrel's Instructions",
            [itemKeys.npcDrops] = {3230},
        },
        [286200] = { -- Dillinger's Report
            [itemKeys.npcDrops] = {1496},
        },
        [286201] = { -- Kristof's Report
            [itemKeys.npcDrops] = {251001},
        },
        [286202] = { -- Gordo's Report
            [itemKeys.npcDrops] = {10666},
        },
        [287028] = { -- Tormented Cuffs
            [itemKeys.npcDrops_remove] = {255247,277474},
        },
        [287030] = { -- Blackmaw Bindings
            [itemKeys.npcDrops_remove] = {277474},
        },
        [287031] = { -- Spearfisher's Waders
            [itemKeys.npcDrops_remove] = {255247,277474},
        },
        [287033] = { -- Furbolg Berserker's Boots
            [itemKeys.npcDrops_remove] = {255247},
        },
        [287034] = { -- Grove Subjugator's Blade
            [itemKeys.npcDrops_remove] = {255247},
        },
        [287035] = { -- Demon Worshipper's Necklace
            [itemKeys.npcDrops_remove] = {255247,277474},
        },
        [287036] = { -- Satyr's Touch
            [itemKeys.npcDrops_remove] = {255247},
        },
        [287505] = { -- Tender Strider Meat
            [itemKeys.name] = "Tender Strider Meat",
            [itemKeys.npcDrops] = {2956,2957,3068},
            [itemKeys.class] = itemClasses.QUEST,
        },
    }
end

-- Dynamic Corrections: selected from character/game facts such as faction, race or class.
-- These override legacy Dynamic Corrections and all Static Corrections at query time.
function ForeverItemFixes:LoadDynamic()
    local itemKeys = QuestieDB.itemKeys
    local itemClasses = QuestieDB.itemClasses

    local itemFixesHorde = {
        [3713] = { -- Soothing Spices
            [itemKeys.npcDrops] = {},
        },
    }

    local itemFixesAlliance = {
        [3713] = { -- Soothing Spices
            [itemKeys.npcDrops] = {},
        },
    }

    if UnitFactionGroup("Player") == "Horde" then
        return itemFixesHorde
    else
        return itemFixesAlliance
    end
end
