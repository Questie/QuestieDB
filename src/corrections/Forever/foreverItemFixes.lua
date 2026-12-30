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
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [414] = { -- Dalaran Sharp
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [422] = { -- Dwarven Mild
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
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
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [1205] = { -- Melon Juice
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [1645] = { -- Moonberry Juice
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [1707] = { -- Stormwind Brie
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [1708] = { -- Sweet Nectar
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [2070] = { -- Darnassian Bleu
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [2320] = { -- Coarse Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [2321] = { -- Fine Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [2325] = { -- Black Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [2604] = { -- Red Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [2678] = { -- Mild Spices
            [itemKeys.vendors_add] = {255701},
        },
        [2692] = { -- Hot Spices
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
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
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [3371] = { -- Empty Vial
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [3372] = { -- Leaded Vial
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [3466] = { -- Strong Flux
            [itemKeys.vendors_add] = {255701},
        },
        [3713] = { -- Soothing Spices
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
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
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [4289] = { -- Salt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [4291] = { -- Silken Thread
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [4340] = { -- Gray Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [4341] = { -- Yellow Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [4342] = { -- Purple Dye
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [4399] = { -- Wooden Stock
            [itemKeys.vendors_add] = {255701},
        },
        [4400] = { -- Heavy Stock
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [4536] = { -- Shiny Red Apple
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [4537] = { -- Tel'Abim Banana
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [4538] = { -- Snapvine Watermelon
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [4539] = { -- Goldenbark Apple
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [4602] = { -- Moon Harvest Pumpkin
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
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
            [itemKeys.itemDrops] = {},
        },
        [6530] = { -- Nightcrawlers
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [6532] = { -- Bright Baubles
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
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
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [8766] = { -- Morning Glory Dew
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255704},
            [itemKeys.vendors_remove] = {14624},
        },
        [8925] = { -- Crystal Vial
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255701},
        },
        [8932] = { -- Alterac Swiss
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [8953] = { -- Deep Fried Plantains
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {}, -- only show vendors
            [itemKeys.itemDrops] = {},
            [itemKeys.vendors_add] = {255703},
        },
        [9224] = { -- Potion of Demon Slaying
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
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
        [10834] = { -- Felhound Tracker Kit
            [itemKeys.class] = itemClasses.QUEST,
        },
        [11080] = { -- Gor'tesh's Lopped Off Head
            [itemKeys.npcDrops] = {9176},
        },
        [11568] = { -- Torwa's Pouch
            [itemKeys.class] = itemClasses.QUEST,
        },
        [12241] = { -- Collected Dragon Egg
            [itemKeys.objectDrops] = {175124},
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
        [249695] = { -- Fel-Tainted Flesh
            [itemKeys.npcDrops_remove] = {247249,255247,277474},
        },
        [249698] = { -- Feathered Charm Necklace
            [itemKeys.npcDrops_remove] = {247249,255247},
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
        [263030] = { -- Filled Hyjal Waterskin
            [itemKeys.objectDrops] = {460004},
        },
        [264011] = { -- Craftsman's Writ: Elixir of Ogre's Strength
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264012] = { -- Craftsman's Writ: Elixir of Wisdom
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264013] = { -- Craftsman's Writ: Lesser Mana Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264014] = { -- Craftsman's Writ: Shadow Protection Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264015] = { -- Craftsman's Writ: Free Action Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264016] = { -- Craftsman's Writ: Elixir of Lesser Agility
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264017] = { -- Craftsman's Writ: Lesser Troll's Blood Elixir
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264018] = { -- Craftsman's Writ: Elixir of Defense
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264019] = { -- Craftsman's Writ: Draught of Water Breathing
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264020] = { -- Craftsman's Writ: Pearl-Handled Dagger
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264021] = { -- Craftsman's Writ: Golden Rod
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264022] = { -- Craftsman's Writ: Iridescent Hammer
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264023] = { -- Craftsman's Writ: Silver Skeleton Key
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264024] = { -- Craftsman's Writ: Heavy Bronze Mace
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264025] = { -- Craftsman's Writ: Rough Bronze Leggings
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264026] = { -- Craftsman's Writ: Green Iron Gauntlets
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264027] = { -- Craftsman's Writ: Big Bronze Knife
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264028] = { -- Craftsman's Writ: Green Iron Boots
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264029] = { -- Craftsman's Writ: Ornate Spyglass
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264030] = { -- Craftsman's Writ: Explosive Sheep
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264031] = { -- Craftsman's Writ: Moonsight Rifle
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264032] = { -- Craftsman's Writ: Minor Recombobulator
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264033] = { -- Craftsman's Writ: Practice Lock
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264034] = { -- Craftsman's Writ: Shadow Goggles
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264035] = { -- Craftsman's Writ: Gnomish Universal Remote
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264036] = { -- Craftsman's Writ: Big Bronze Bomb
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264037] = { -- Craftsman's Writ: Crafted Solid Shot
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264038] = { -- Craftsman's Writ: Heavy Leather Ball
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264039] = { -- Craftsman's Writ: Fine Leather Pants
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264040] = { -- Craftsman's Writ: Herbalist's Gloves
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264041] = { -- Craftsman's Writ: Dark Leather Tunic
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264042] = { -- Craftsman's Writ: Pilferer's Gloves
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264043] = { -- Craftsman's Writ: Heavy Quiver
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264044] = { -- Craftsman's Writ: Dark Leather Shoulders
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264045] = { -- Craftsman's Writ: Barbaric Gloves
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264046] = { -- Craftsman's Writ: Red Whelp Gloves
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264047] = { -- Craftsman's Writ: Lesser Wizard's Robe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264048] = { -- Craftsman's Writ: Blue Overalls
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264049] = { -- Craftsman's Writ: Azure Silk Hood
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264050] = { -- Craftsman's Writ: Small Silk Pack
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264051] = { -- Craftsman's Writ: Phoenix Pants
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264052] = { -- Craftsman's Writ: Red Woolen Boots
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264053] = { -- Craftsman's Writ: Colorful Kilt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264054] = { -- Craftsman's Writ: Greater Adept's Robe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264055] = { -- Craftsman's Writ: Spider Silk Slippers
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264056] = { -- Craftsman's Writ: Frost Protection Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264057] = { -- Craftsman's Writ: Lesser Invisibility Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264058] = { -- Craftsman's Writ: Lesser Stoneshield Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264059] = { -- Craftsman's Writ: Nature Protection Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264060] = { -- Craftsman's Writ: Catseye Draught
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264061] = { -- Craftsman's Writ: Great Rage Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264062] = { -- Craftsman's Writ: Mana Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264063] = { -- Craftsman's Writ: Fire Protection Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264064] = { -- Craftsman's Writ: Shadow Oil
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264065] = { -- Craftsman's Writ: Goblin Rocket Fuel
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264066] = { -- Craftsman's Writ: Elixir of Agility
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264067] = { -- Craftsman's Writ: Wildvine Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264068] = { -- Craftsman's Writ: Steel Plate Helm
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264069] = { -- Craftsman's Writ: Inlaid Mithril Cylinder
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264070] = { -- Craftsman's Writ: Steel Weapon Chain
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264071] = { -- Craftsman's Writ: Ornate Mithril Shoulders
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264072] = { -- Craftsman's Writ: Blue Glittering Axe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264073] = { -- Craftsman's Writ: Moonsteel Broadsword
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264074] = { -- Craftsman's Writ: Golden Scale Coif
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264075] = { -- Craftsman's Writ: Solid Sharpening Stone
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264076] = { -- Craftsman's Writ: Wicked Mithril Blade
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264077] = { -- Craftsman's Writ: Truesilver Rod
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264078] = { -- Craftsman's Writ: Golden Scale Gauntlets
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264079] = { -- Craftsman's Writ: Heavy Mithril Axe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264080] = { -- Craftsman's Writ: Mechanical Dragonling
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264081] = { -- Craftsman's Writ: Advanced Target Dummy
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264082] = { -- Craftsman's Writ: Craftsman's Monocle
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264083] = { -- Craftsman's Writ: Goblin Land Mine
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264084] = { -- Craftsman's Writ: Catseye Ultra Goggles
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264085] = { -- Craftsman's Writ: Unstable Trigger
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264086] = { -- Craftsman's Writ: Flash Bomb
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264087] = { -- Craftsman's Writ: Fire Goggles
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264088] = { -- Craftsman's Writ: Mithril Frag Bomb
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264089] = { -- Craftsman's Writ: Gyromatic Micro-Adjuster
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264090] = { -- Craftsman's Writ: Mechanical Repair Kit
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264091] = { -- Craftsman's Writ: Dark Iron Bomb
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264092] = { -- Craftsman's Writ: Comfortable Leather Hat
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264093] = { -- Craftsman's Writ: Guardian Cloak
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264094] = { -- Craftsman's Writ: Dusky Bracers
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264095] = { -- Craftsman's Writ: Wild Leather Helmet
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264096] = { -- Craftsman's Writ: Wild Leather Shoulders
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264097] = { -- Craftsman's Writ: Quickdraw Quiver
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264098] = { -- Craftsman's Writ: Swift Boots
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264099] = { -- Craftsman's Writ: Nightscape Shoulders
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264100] = { -- Craftsman's Writ: Big Voodoo Mask
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264101] = { -- Craftsman's Writ: Big Voodoo Robe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264102] = { -- Craftsman's Writ: Turtle Scale Breastplate
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264103] = { -- Craftsman's Writ: Thick Leather Ammo Pouch
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264104] = { -- Craftsman's Writ: Mageweave Bag
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264105] = { -- Craftsman's Writ: Shadoweave Gloves
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264106] = { -- Craftsman's Writ: Crimson Silk Robe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264107] = { -- Craftsman's Writ: Shadoweave Robe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264108] = { -- Craftsman's Writ: Enchanted Mageweave Pouch
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264109] = { -- Craftsman's Writ: Star Belt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264110] = { -- Craftsman's Writ: Black Mageweave Vest
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264111] = { -- Craftsman's Writ: Red Mageweave Pants
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264112] = { -- Craftsman's Writ: Orange Martial Shirt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264113] = { -- Craftsman's Writ: White Bandit Mask
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264114] = { -- Craftsman's Writ: Cindercloth Robe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264115] = { -- Craftsman's Writ: Earthen Silk Belt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264116] = { -- Craftsman's Writ: Potion of Demonslaying
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264117] = { -- Craftsman's Writ: Dreamless Sleep Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264118] = { -- Craftsman's Writ: Greater Fire Protection Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264119] = { -- Craftsman's Writ: Draught of Detect Demon
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264120] = { -- Craftsman's Writ: Gift of Arthas
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264121] = { -- Craftsman's Writ: Flask of Chromatic Resistance
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264122] = { -- Craftsman's Writ: Limited Invulnerability Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264123] = { -- Craftsman's Writ: Major Rejuvenation Potion
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264124] = { -- Craftsman's Writ: Distilled Firewater
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264125] = { -- Craftsman's Writ: Radiant Circlet
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264126] = { -- Craftsman's Writ: Radiant Belt
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264127] = { -- Craftsman's Writ: Orcish War Leggings
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264128] = { -- Craftsman's Writ: Mithril Spurs
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264129] = { -- Craftsman's Writ: Imperial Plate Chest
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264130] = { -- Craftsman's Writ: Darkrune Gauntlets
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264131] = { -- Craftsman's Writ: Huge Thorium Battleaxe
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264132] = { -- Craftsman's Writ: Arcanite Skeleton Key
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264133] = { -- Craftsman's Writ: Ebon Shiv
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264134] = { -- Craftsman's Writ: Masterwork Target Dummy
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264135] = { -- Craftsman's Writ: Green Lens
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264136] = { -- Craftsman's Writ: Lifelike Mechanical Toad
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264137] = { -- Craftsman's Writ: Gnomish Alarm-O-Bot
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264138] = { -- Craftsman's Writ: Goblin Jumper Cables XL
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264139] = { -- Craftsman's Writ: Field Repair Bot 74A
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264140] = { -- Craftsman's Writ: Truesilver Transformer
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264141] = { -- Craftsman's Writ: Sniper Scope
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264142] = { -- Craftsman's Writ: Tranquil Mechanical Yeti
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264143] = { -- Craftsman's Writ: Wicked Leather Pants
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264144] = { -- Craftsman's Writ: Gordok Ogre Suit
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264145] = { -- Craftsman's Writ: Volcanic Breastplate
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264146] = { -- Craftsman's Writ: Runic Leather Headband
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264147] = { -- Craftsman's Writ: Wicked Leather Bracers
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264148] = { -- Craftsman's Writ: Chimeric Vest
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264149] = { -- Craftsman's Writ: Heavy Scorpid Helm
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264150] = { -- Craftsman's Writ: Runic Leather Bracers
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264151] = { -- Craftsman's Writ: Frostsaber Boots
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264152] = { -- Craftsman's Writ: Wizardweave Turban
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264153] = { -- Craftsman's Writ: Runecloth Bag
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264154] = { -- Craftsman's Writ: Runecloth Boots
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264155] = { -- Craftsman's Writ: Tuxedo Jacket
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264156] = { -- Craftsman's Writ: Felcloth Boots
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264157] = { -- Craftsman's Writ: Cenarion Herb Bag
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264158] = { -- Craftsman's Writ: Shadoweave Mask
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264159] = { -- Craftsman's Writ: Ghostweave Vest
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [264160] = { -- Craftsman's Writ: Soul Pouch
            [itemKeys.npcDrops] = {},
            [itemKeys.objectDrops] = {},
            [itemKeys.itemDrops] = {},
        },
        [266143] = { -- Hexxed Cloth
            [itemKeys.name] = "Hexxed Cloth",
        },
        [266217] = { -- Seed of the World Tree
            [itemKeys.name] = "Seed of the World Tree",
        },
        [268501] = { -- Moonlit Lantern
            [itemKeys.name] = "Moonlit Lantern",
        },
        [268535] = { -- Bloodied Insignia
            [itemKeys.npcDrops_add] = {250618,250622,250623,250624,250626,250627,250630,250656,250689,255109,255964},
        },
        [269027] = { -- Sonya's Darkened Glaive
            [itemKeys.name] = "Sonya's Darkened Glaive",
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
        [272025] = { -- Dathrohan's Correspondance
            [itemKeys.npcDrops] = {10812},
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
        [275957] = { -- Tuft of Fox Fur
            [itemKeys.class] = itemClasses.QUEST,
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
        [277558] = { -- Mushgog's Crown of Thorns
            [itemKeys.startQuest] = 99234,
        },
        [278464] = { -- Gloves of Bitter Service
            [itemKeys.name] = "Gloves of Bitter Service",
        },
        [278608] = { -- Demonhide Harness
            [itemKeys.name] = "Demonhide Harness",
        },
        [278744] = { -- Mirage Mirror
            [itemKeys.startQuest] = 97821,
        },
        [278923] = { -- Grips of Tortured Worlds
            [itemKeys.name] = "Grips of Tortured Worlds",
        },
        [278924] = { -- Mooncrusher Handguards
            [itemKeys.name] = "Mooncrusher Handguards",
        },
        [278925] = { -- Skullforged Pauldrons
            [itemKeys.name] = "Skullforged Pauldrons",
        },
        [278951] = { -- Darklash Girdle
            [itemKeys.name] = "Darklash Girdle",
        },
        [278974] = { -- Dreadbound Sabatons
            [itemKeys.name] = "Dreadbound Sabatons",
        },
        [278976] = { -- Footpads of Final Judgment
            [itemKeys.name] = "Footpads of Final Judgment",
        },
        [278981] = { -- Signet of Darkhallow
            [itemKeys.name] = "Signet of Darkhallow",
        },
        [278985] = { -- Felbrand
            [itemKeys.name] = "Felbrand",
        },
        [278986] = { -- Defiance Waistcord
            [itemKeys.name] = "Defiance Waistcord",
        },
        [278988] = { -- Legionmaster's Handgrips
            [itemKeys.name] = "Legionmaster's Handgrips",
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
