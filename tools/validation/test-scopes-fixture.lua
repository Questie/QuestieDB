-- Tiny Baked witnesses for the scope-selection test, not a flavor Generation.
-- Require an explicit disposable directory and refuse existing artifacts.
local output = assert(arg[1], "provide a disposable fixture directory")
local lib = dofile("generator/lib.lua")
local fixture = dofile("tools/validation/storage-fixture.lua")
local db = fixture.namespace()
local quest, npc, object, item = db.Meta.Quest.keys, db.Meta.Npc.keys, db.Meta.Object.keys, db.Meta.Item.keys
local path = output .. "/QuestieDB_Forever.toc"
assert(not lib.fileExists(path), "refusing to overwrite an artifact")

-- These literals satisfy forever-delta-base.test.lua's public Baked witnesses.
-- No raw entity payloads, correction providers, or production Generation are needed.
local payload = db.config.payloadPath(db.config.flavorByName.Forever)
assert(not lib.fileExists(output .. "/" .. payload), "refusing to overwrite an existing payload")
for _, locale in ipairs(db.config.locales) do
  assert(not lib.fileExists(db.config.localePath(output .. "/" .. payload, locale)),
    "refusing to overwrite an existing locale file")
end
local data = fixture.write(output .. "/" .. payload, {
  Quest = {
    [86585] = {
      [quest.name] = "Banner of the Fallen",
      [quest.questLevel] = 17,
      [quest.requiredLevel] = 17,
      [quest.requiredRaces] = 4294967373,
      [quest.objectives] = {{{269185}}},
      [quest.startedBy] = {{269153}},
      [quest.finishedBy] = {{1092}},
      [quest.reputationReward] = {{47, 100}, {54, 25}, {69, 25}, {72, 25}, {469, 25}},
    },
    [8368] = {
      [quest.reputationReward] = {{889, 150}},
    },
    [6562] = {
      [quest.reputationReward] = {{530, 25}, {2787, 100}},
    },
    [93226] = {
      [quest.requiredMinRep] = {93, 0},
    },
    [93227] = {
      [quest.requiredMinRep] = {92, 0},
    },
    [94872] = {
      [quest.requiredMinRep] = {93, 0},
    },
    [94873] = {
      [quest.requiredMinRep] = {92, 0},
    },
    [1471] = {
      [quest.name] = "The Binding",
      [quest.requiredRaces] = 16,
      [quest.requiredClasses] = 256,
    },
    [94004] = {
      [quest.name] = "Craftsman's Writ: Elixir of Ogre's Strength",
      [quest.requiredRaces] = 0,
      [quest.startedBy] = {nil, nil, {264011}},
    },
    [92743] = {
      [quest.name] = "A Conqueror's Crown",
      [quest.reputationReward] = {{93, 1000}, {92, -5000}},
    },
    [94003] = {
      [quest.name] = "The Skybreaker Bulwark",
      [quest.requiredRaces] = 12884901888,
    },
    [97286] = {
      [quest.name] = "Research Access",
      [quest.requiredRaces] = 0,
      [quest.requiredClasses] = 128,
    },
  },
  Npc = {
    [211033] = {
      [npc.name] = "Garion Wendell",
      [npc.friendlyToFaction] = "A",
    },
    [205729] = {
      [npc.name] = "Boarton Shadetotem",
      [npc.friendlyToFaction] = "H",
    },
    [202093] = {
      [npc.name] = "Polymorphed Apprentice",
      [npc.friendlyToFaction] = "AH",
    },
    [251428] = {
      [npc.zoneID] = 16593,
    },
    [269153] = {
      [npc.name] = "Mountaineer Ylva",
      [npc.zoneID] = 38,
      [npc.questStarts] = {86585},
      [npc.spawns] = {[38] = {{31.76, 86.21}}},
    },
  },
  Object = {
    [424005] = {
      [object.zoneID] = 406,
    },
    [375548] = {
      [object.zoneID] = 331,
    },
    [175725] = {
      [object.name] = "The Old Gods and the Ordering of Azeroth",
      [object.spawns] = {[11] = {{9.9, 20}}},
    },
  },
  Item = {
    [264011] = {
      [item.name] = "Craftsman's Writ: Elixir of Ogre's Strength",
      [item.startQuest] = 94004,
    },
    [286647] = {
      [item.name] = "Depleted Crystal Heart",
      [item.itemLevel] = 1,
      [item.requiredLevel] = 1,
      [item.class] = 12,
      [item.subClass] = 0,
      [item.npcDrops] = {252711},
    },
  },
}, {}, "Forever")

local content = "## X-Flavor: Forever\n## X-Mode: baked\n## X-BUILD-ID: " .. data.buildId .. "\n"
local files = {}
for _, file in ipairs(db.config.runtimeFiles.head) do files[#files + 1] = file end
for _, file in ipairs(db.config.enumFiles) do files[#files + 1] = file end
files[#files + 1] = payload
for _, line in ipairs(db.config.bakedLocaleFiles(db.config.flavorByName.Forever)) do files[#files + 1] = line end
for _, file in ipairs({
  db.config.runtimeFiles.bakedReader,
  "src/read/shared.lua",
  "src/corrections/registry.lua",
  "src/l10n/overlay.lua",
  "deprecations.lua",
  "src/deprecation.lua",
  "src/api.lua",
  "src/corrections/compat.lua",
  "src/corrections/register.lua",
  "src/corrections/_begin.lua",
  "src/corrections/Forever/traces/foreverQuestDynamicTraces.lua",
  "src/corrections/manifest.lua",
  "src/corrections/_end.lua",
}) do files[#files + 1] = file end
content = table.concat(files, "\n") .. "\n" .. content
local out = assert(io.open(path, "wb"))
assert(out:write(content))
assert(out:close())
