---@diagnostic disable: unused-local

-- Consumers ask for the contract they were written against, by name. GetLibQuestieDB returns the
-- library, or nil and why, and everything below reads through the library it returned.
local requested, refusal = GetLibQuestieDB(9, "ConsumerTest")
---@type LibQuestieDB?
local maybeLibrary = requested
---@type string?
local refusalMessage = refusal
if not requested then return end
local LibQuestieDB = requested

-- A consumer can show its warnings its own way, from a handler given once.
local _ = GetLibQuestieDB(9, "ConsumerTest", function(message, reason)
  ---@type string
  local line = message
  ---@type "refused"|"removed"|"contract"|"deprecated"|"global"
  local kind = reason.kind
  ---@type integer?
  local askedContract = reason.contract
  ---@type string?
  local deprecatedName = reason.name
end)

-- A consumer can watch only the entity types its index uses.
LibQuestieDB.RegisterCorrectionsChangedCallback("ConsumerTest", function(changed)
  ---@type true?
  local refresh = changed.Quest or changed.Item
end)
LibQuestieDB.RegisterCorrectionsChangedCallback("ConsumerTest", nil)

-- Consumers can inspect the complete supported range.
---@type integer
local contractVersion = LibQuestieDB.contractVersion
---@type integer
local minimumContract = LibQuestieDB.minSupportedContract
---@type integer
local plannedMinimum = LibQuestieDB.plannedMinSupportedContract
local namedSupported, namedMismatch = LibQuestieDB.RequireContract(minimumContract, "ConsumerTest")
---@type boolean
local namedContractSupported = namedSupported
---@type string?
local namedContractMessage = namedMismatch

-- Consumers released before contract 6 read the global, which the declarations mark deprecated.
---@diagnostic disable-next-line: deprecated
local supported, mismatch = _G.LibQuestieDB.RequireContract(minimumContract)
---@type boolean
local contractSupported = supported
---@type string?
local contractMessage = mismatch

-- Literal arguments must select one concrete GetAllIds result shape.
---@type QuestId
local questId = LibQuestieDB.Quest.GetAllIds()[1]
---@type QuestId
local questIdFromFalse = LibQuestieDB.Quest.GetAllIds(false)[1]
---@type true
local questPresent = LibQuestieDB.Quest.GetAllIds(true)[1]

---@type NpcId
local npcId = LibQuestieDB.Npc.GetAllIds()[1]
---@type NpcId
local npcIdFromFalse = LibQuestieDB.Npc.GetAllIds(false)[1]
---@type true
local npcPresent = LibQuestieDB.Npc.GetAllIds(true)[1]

---@type ItemId
local itemId = LibQuestieDB.Item.GetAllIds()[1]
---@type ItemId
local itemIdFromFalse = LibQuestieDB.Item.GetAllIds(false)[1]
---@type true
local itemPresent = LibQuestieDB.Item.GetAllIds(true)[1]

---@type ObjectId
local objectId = LibQuestieDB.Object.GetAllIds()[1]
---@type ObjectId
local objectIdFromFalse = LibQuestieDB.Object.GetAllIds(false)[1]
---@type true
local objectPresent = LibQuestieDB.Object.GetAllIds(true)[1]

-- Representative reads cover nilability and nested tuple aliases.
---@type string?
local questName = LibQuestieDB.Quest.name(2)
---@type QuestieDBExtraObjective[]?
local extraObjectives = LibQuestieDB.Quest.extraObjectives(2)
---@type QuestieDBReference
local itemReference = { "item", 6948 }

-- Contract 9 adds availability checks by expression or quest ID.
local conditions = LibQuestieDB.Conditions
---@type QuestieDBConditionFunctions
local replacements = {
  HasAura = function() error(conditions.UNKNOWN, 0) end,
}
-- Exercise forwarding a nested condition. A real addon also checks the other quest fields.
---@param id QuestId
function replacements.QuestAvailable(id)
  local answer = conditions.EvaluateQuest(id, replacements)
  if answer == nil then error(conditions.UNKNOWN, 0) end
  return answer
end
---@type string?
local rawRule = LibQuestieDB.Quest.conditions(questId)
---@type string?
local expression = conditions.Get(questId)
---@type boolean?
local available = conditions.Evaluate("Not(HasAura(5))", replacements)
---@type boolean?
local questAvailable = conditions.EvaluateQuest(questId)
---@type QuestieDBConditionNode?
local explanation = conditions.Explain("QuestInLog(997)")
---@type QuestieDBConditionNode?
local questExplanation = conditions.ExplainQuest(questId, replacements)
if questExplanation and questExplanation.children then
  for _, child in ipairs(questExplanation.children) do
    ---@type boolean?
    local met = child.result
    if child.call and child.args then
      ---@type number|string
      local firstArgument = child.args[1]
    end
  end
end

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
local objectIdsByName = LibQuestieDB.Object.IdsByName("Old Lion Statue")
---@type QuestId[]?
local questIdsByName = LibQuestieDB.Quest.IdsByName("Sharptalon's Claw")
LibQuestieDB.Object.BuildNameIndex()

-- Async builders stay sequential inside a caller-owned coroutine; no scheduling is created.
local indexThread = coroutine.create(function()
  LibQuestieDB.Object.BuildNameIndexAsync()
  LibQuestieDB.Quest.BuildNameIndexAsync(100)
  LibQuestieDB.Npc.BuildNameIndexAsync()
  LibQuestieDB.Item.BuildNameIndexAsync(500)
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

---@type QuestieDBStartingReputationEntry[]?
local stormwindStarts = LibQuestieDB.Support.Get("StartingReputation").byFaction[72]
if stormwindStarts then
  local entry = stormwindStarts[1]
  ---@type integer, integer, integer
  local raceMask, classMask, reputation = entry[1], entry[2], entry[3]
end
---@type integer
local timbermawStart = LibQuestieDB.GetStartingReputation(576)
---@type integer
local orcAtStormwind = LibQuestieDB.GetStartingReputation(72, 2, 1)
