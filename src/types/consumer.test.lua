---@diagnostic disable: unused-local

-- Consumers can inspect the complete supported range before checking a requirement.
---@type integer
local contractVersion = LibQuestieDB.contractVersion
---@type integer
local minimumContract = LibQuestieDB.minSupportedContract
local supported, mismatch = LibQuestieDB.RequireContract(minimumContract)
---@type boolean
local contractSupported = supported
---@type string?
local contractMessage = mismatch

-- Contract 6: consumers ask by name, and GetLibQuestieDB returns the library or nil and why.
---@type integer
local plannedMinimum = LibQuestieDB.plannedMinSupportedContract
local namedSupported, namedMismatch = LibQuestieDB.RequireContract(minimumContract, "ConsumerTest")
---@type boolean
local namedContractSupported = namedSupported
---@type string?
local namedContractMessage = namedMismatch
local requested, refusal = GetLibQuestieDB(contractVersion, "ConsumerTest")
---@type LibQuestieDB?
local maybeLibrary = requested
---@type string?
local refusalMessage = refusal
if requested then
  ---@type integer
  local requestedContract = requested.contractVersion
end

-- Literal arguments must select one concrete GetAllIds result shape.
---@type QuestId
local questId = QuestDB.GetAllIds()[1]
---@type QuestId
local questIdFromFalse = QuestDB.GetAllIds(false)[1]
---@type true
local questPresent = QuestDB.GetAllIds(true)[1]

---@type NpcId
local npcId = NpcDB.GetAllIds()[1]
---@type NpcId
local npcIdFromFalse = NpcDB.GetAllIds(false)[1]
---@type true
local npcPresent = NpcDB.GetAllIds(true)[1]

---@type ItemId
local itemId = ItemDB.GetAllIds()[1]
---@type ItemId
local itemIdFromFalse = ItemDB.GetAllIds(false)[1]
---@type true
local itemPresent = ItemDB.GetAllIds(true)[1]

---@type ObjectId
local objectId = ObjectDB.GetAllIds()[1]
---@type ObjectId
local objectIdFromFalse = ObjectDB.GetAllIds(false)[1]
---@type true
local objectPresent = ObjectDB.GetAllIds(true)[1]

-- Representative reads cover nilability and nested tuple aliases.
---@type string?
local questName = QuestDB.name(2)
---@type QuestieDBExtraObjective[]?
local extraObjectives = QuestDB.extraObjectives(2)
---@type QuestieDBReference
local itemReference = { "item", 6948 }

-- Correction methods are dot-called. Registrar methods already bind their owner.
---@type QuestieDBCorrectionProvider
local correctionProvider = function()
  return { [2] = { [1] = "Sharptalon's Claw" } }
end

local registrar = LibQuestieDB.GetRegistrar("ConsumerAddon")
---@type QuestieDBCorrectionEntry
local correctionEntry = registrar.RegisterRuntimeCorrection(
  "quest", "rename-quest", correctionProvider, 10)
---@type integer
local registrationSequence = correctionEntry.sequence
---@type integer
local applied = registrar.Apply()
---@type boolean
local removed = LibQuestieDB.Corrections.UnregisterCorrection(
  "ConsumerAddon", "Quest", "rename-quest")
---@type QuestieDBCanonicalDatatype?
local canonical = LibQuestieDB.Corrections.CanonicalDatatype("quest")
LibQuestieDB.Corrections.debug = true

-- The Name index answers in the entity's own ID alias, or nil when no entity has the name.
---@type ObjectId[]?
local objectIdsByName = ObjectDB.IdsByName("Old Lion Statue")
---@type QuestId[]?
local questIdsByName = QuestDB.IdsByName("Sharptalon's Claw")
ObjectDB.BuildNameIndex()

-- Async builders stay sequential inside a caller-owned coroutine; no scheduling is created.
local indexThread = coroutine.create(function()
  ObjectDB.BuildNameIndexAsync()
  QuestDB.BuildNameIndexAsync(100)
  NpcDB.BuildNameIndexAsync()
  ItemDB.BuildNameIndexAsync(500)
end)

-- Data-shaped write-through corrections publish immediately; nil removes the slot.
---@type boolean
local setChanged = registrar.Set("Npc", "darkmoon-location", { [14828] = { [1] = "Gelvas Grimegate" } })
---@type boolean
local setRemoved = LibQuestieDB.SetCorrection("ConsumerAddon", "Npc", "darkmoon-location", nil)

-- Coordinate helpers are dot-called and return two percentage numbers, not a tuple table.
local areaX, areaY = LibQuestieDB.EraToForever(215, 44.18, 76.06)
local mapX, mapY = LibQuestieDB.EraToForeverByUiMapId(1412, 44.18, 76.06)
---@type number[]
local foreverCoordinates = { areaX, areaY, mapX, mapY }

-- Zone symbols identify areas, including Forever dungeons with no UiMap.
---@type AreaId
local excavationSite = LibQuestieDB.Enum.zoneIDs.EXCAVATION_SITE_WETLANDS
---@type AreaId
local excavationExterior = LibQuestieDB.Enum.zoneIDs.EXCAVATION_SITE_WETLANDS_EXTERIOR

-- Phase constants include Blizzard IDs and Questie-defined fake visibility IDs.
---@type integer
local blizzardPhase = LibQuestieDB.Enum.phases.HYJAL_CHAPTER_1
---@type integer
local questiePhase = LibQuestieDB.Enum.phases.HYJAL_IAN_AND_TARIK_NOT_IN_CAGE

-- Schema and objective-hint reads stay typed, and localization controls stay dot-called.
---@type integer
local npcNameField = LibQuestieDB.Meta.NpcMeta.npcKeys.name
---@type true?
local spellObjectiveFirst = LibQuestieDB.ObjectiveFirst.spellObjectiveFirst[2]
---@type string
local currentLocale = LibQuestieDB.l10n.currentLocale
---@type string
local selectedLocale = LibQuestieDB.l10n.SetLocale("deDE")

-- Translation corrections are locale-specific, data-shaped slots using entity field indices.
local translated = LibQuestieDB.l10n.SetCorrection("Consumer", "deDE", "Quest", "names", {
  [2] = { [LibQuestieDB.Meta.QuestMeta.questKeys.name] = "Übersetzter Name" },
})
local translationOwner = LibQuestieDB.l10n.GetProvenance("Quest", 2, "name")
LibQuestieDB.l10n.SetCorrection("Consumer", "deDE", "Quest", "names", nil)
---@type boolean
local translationChanged = translated
---@type string?
local translatedBy = translationOwner

-- External translations can target a locale without generated Localization blocks.
---@type QuestieDBTranslationLocale
local customLocale = "ukUA"
LibQuestieDB.l10n.SetCorrection("Consumer", customLocale, "Quest", "names", {
  [2] = { [LibQuestieDB.Meta.QuestMeta.questKeys.name] = "Перекладена назва" },
})
LibQuestieDB.l10n.SetLocale(customLocale)
LibQuestieDB.l10n.SetCorrection("Consumer", customLocale, "Quest", "names", nil)

-- Operation aliases are authoring keys, not additional entity getter fields.
local questKeys = LibQuestieDB.Enum.questKeys
local itemKeys = LibQuestieDB.Enum.itemKeys
registrar.Set("Quest", "finishers", {
  [2] = { [questKeys.finishedBy_add] = { [2] = {424005} } },
})
registrar.Set("Item", "relations", {
  [6948] = { [itemKeys.relatedQuests_remove] = {7786} },
})
---@type integer
local spawnOperation = LibQuestieDB.Enum.npcKeys.spawns_add
---@type integer
local pathOperation = LibQuestieDB.Enum.objectKeys.waypoints_remove

-- Race-map reads are typed as nullable integers.
---@type integer?
local skyborneMask = LibQuestieDB.Enum.raceMaskById[95]

-- Consumers use the provider's active faction membership rather than selecting a flavor.
---@type QuestieDBFactionRaceMasks
local factionRaceMasks = LibQuestieDB.Enum.factionRaceMasks
---@type integer
local allianceRaceMask = factionRaceMasks.Alliance
---@type integer
local hordeRaceMask = factionRaceMasks.Horde

-- Support modules are selected by name, and a flavor does not have all of them.
---@type table?
local zoneData = LibQuestieDB.Support.Get("ZoneDB")
local petFood = LibQuestieDB.Support.Get("PetFood")
if petFood then
  ---@type ItemId[]?
  local meatItemIds = petFood.itemIdsByFoodType[1]
  ---@type integer[]?
  local wolfFoodTypes = petFood.foodTypesByFamily[1]
  ---@type integer?
  local meat = petFood.foodTypesByName["Fleisch"]
end
