-- src/api.lua
--
-- The public surface. Another addon can read entity fields, discover the schema, register its
-- own Corrections, and detect an incompatible version through this file alone.
--
-- Questie is the first consumer, but nothing here assumes it.

local ADDON_NAME, LibQuestieDB = ...

local config = LibQuestieDB.config
local shared = LibQuestieDB.shared

--------------------------------------------------------------------------------------------
-- Entity globals
--------------------------------------------------------------------------------------------

local mode = LibQuestieDB.mode or "source"
local backendFactory = LibQuestieDB.read[mode]
if not backendFactory then
  error("QuestieDB: no read backend for mode '" .. tostring(mode) .. "'", 0)
end

for _, entityType in ipairs(config.entityTypes) do
  local meta = LibQuestieDB.Meta[entityType.name]
  if meta then
    local entity = shared.CreateEntity(meta, backendFactory.CreateBackend(meta))
    LibQuestieDB[entityType.name] = entity
    -- `QuestDB`, `NpcDB`, `ItemDB`, `ObjectDB` — the shorthand the tracer bullet and
    -- `/dump` use, and what the prototypes exposed.
    _G[entityType.name .. "DB"] = entity
  end
end

--------------------------------------------------------------------------------------------
-- Schema
--------------------------------------------------------------------------------------------
--
-- The schema is public so consumers can name fields rather than index them. Two spellings are
-- exposed: `Meta.Quest` is the internal shape, and `Meta.QuestMeta.questKeys` is the spelling
-- DESIGN.md documents. They are the same tables, not copies.

for _, entityType in ipairs(config.entityTypes) do
  local meta = LibQuestieDB.Meta[entityType.name]
  if meta then
    local lower = entityType.name:sub(1, 1):lower() .. entityType.name:sub(2)
    LibQuestieDB.Meta[entityType.name .. "Meta"] = {
      [lower .. "Keys"] = meta.keys,
      names = meta.names,
      types = meta.types,
      structures = meta.structures,
      compilerTypes = meta.compilerTypes,
      fieldCount = meta.fieldCount,
      l10nFields = meta.l10nFields,
    }
  end
end

-- The provider flavor is already selected by native Source files or Baked metadata.
-- Consumers share these active faction masks; read-only by contract.
local raceKeys = LibQuestieDB.Enum.byExpansion[LibQuestieDB.flavor.expansion].raceKeys
LibQuestieDB.Enum.factionRaceMasks = {
  Alliance = raceKeys.ALL_ALLIANCE,
  Horde = raceKeys.ALL_HORDE,
}

-- Same selection as correction compat: the flavor's own table, else its rules flavor's table.
local flavor = LibQuestieDB.flavor
local byExpansion = LibQuestieDB.Enum.byExpansion

---@param name string The named constants table to return.
---@return table<string, integer> Active provider flavor's named constants, or the rules flavor's if the active flavor lacks them.
local function activeConstants(name)
  return byExpansion[flavor.expansion][name] or byExpansion[flavor.rules][name]
end

LibQuestieDB.Enum.classKeys = activeConstants("classKeys")
LibQuestieDB.Enum.npcFlags = activeConstants("npcFlags")

--------------------------------------------------------------------------------------------
-- Contract
--------------------------------------------------------------------------------------------

--- Independent release cycles make skew inevitable. A hard `## Dependencies: QuestieDB`
--- covers *absence*; it does not cover *presence with the wrong version*. A consumer checks
--- this at init and fails with a specific message.
LibQuestieDB.contractVersion = config.contractVersion
LibQuestieDB.minSupportedContract = config.minSupportedContract
LibQuestieDB.plannedMinSupportedContract = config.plannedMinSupportedContract

LibQuestieDB.addonName = ADDON_NAME

local deprecation = LibQuestieDB.deprecation

---Check a consumer's contract, and queue the deprecation warning when it is below the
---planned floor.
---
---The check is a **range, not an equality** (ADR 0003 D12): a consumer written against an
---older contract keeps working across additive releases, down to `minSupportedContract`.
---Equality would force lockstep updates — the exact thing two independent release streams
---exist to avoid.
---@param required any The contract the consumer was written against.
---@param addonName string? The consumer's name; read from the stack when nil.
---@return boolean ok
---@return string? message
local function checkContract(required, addonName)
  local isContract = type(required) == "number" and required >= 1 and required % 1 == 0
  if isContract and required >= config.minSupportedContract and required <= config.contractVersion then
    if required < config.plannedMinSupportedContract then
      deprecation.WarnContract(addonName or deprecation.RequestingAddon(), required)
    end
    return true
  end
  -- A valid contract outside the range means one side is outdated, which the player can fix, so
  -- QuestieDB tells them as well as the caller. An invalid one is a bug in the caller.
  if isContract then deprecation.WarnRefused(addonName or deprecation.RequestingAddon(), required) end
  return false, ("QuestieDB contract mismatch: this consumer needs version %s, the installed " ..
    "QuestieDB provides %s (supporting consumers back to %s). Update whichever is older.")
    :format(tostring(required), tostring(config.contractVersion),
            tostring(config.minSupportedContract))
end

local function checkAddonName(functionName, addonName)
  if type(addonName) ~= "string" or addonName == "" then
    error(("%s: pass your addon's name, the first value of `...` in your files, as the second " ..
      "argument"):format(functionName), 3)
  end
end

-- Addons that asked GetLibQuestieDB for a contract newer than this release. Such an addon may
-- read the global only to finish loading, and its own message says to update QuestieDB, so it
-- isn't told to update itself.
local newerAddons = {}

--- Get QuestieDB for the contract a consumer was written against. This is how consumers reach
--- QuestieDB: the failure message is specific rather than an obscure nil index three files
--- later, and QuestieDB knows each consumer by name, for example to warn the player when a
--- release will stop supporting its contract. Published as the global `GetLibQuestieDB` at the
--- end of this file, once the library is complete.
---
--- A contract below `plannedMinSupportedContract` is returned, and the player is warned once per
--- session, 20 seconds after login, to update that addon. When names the consumer may use were
--- deprecated or removed since its contract (deprecations.lua), it gets a view of the library
--- that warns about them; otherwise the library itself.
---@param contract integer The positive contract version the consumer was written against.
---@param addonName string The consumer's addon name, the first value of `...` in its files.
---@param onWarning? fun(message: string, reason: table) Shows the consumer's warnings its own way
--- instead of in chat; a refused contract or a removed name still prints. A consumer that passes
--- one takes over telling its players that it needs an update (docs/api.md, "Showing the
--- warnings yourself").
---@return LibQuestieDB? lib Nil when this release doesn't support `contract`.
---@return string? message Why, when `lib` is nil.
local function getLibQuestieDB(contract, addonName, onWarning)
  checkAddonName("GetLibQuestieDB", addonName)
  if onWarning ~= nil and type(onWarning) ~= "function" then
    error("GetLibQuestieDB: the third argument, when given, must be a function that shows your " ..
      "addon's warnings", 2)
  end
  if onWarning then deprecation.SetWarningHandler(addonName, onWarning) end
  local ok, message = checkContract(contract, addonName)
  if ok then return deprecation.ViewFor(contract, addonName) end
  if type(contract) == "number" and contract > config.contractVersion then newerAddons[addonName] = true end
  return nil, message
end

--- Check whether this release supports a consumer's contract. Prefer `GetLibQuestieDB`, which
--- also returns the library. Consumers released before it read the `LibQuestieDB` global and
--- call this without a name; QuestieDB then reads the name from the stack. It goes away with the
--- global: `GetLibQuestieDB` makes the same check and replaces it.
---@param required integer The positive contract version the consumer was written against.
---@param addonName string? The consumer's addon name.
---@return boolean ok
---@return string? message
function LibQuestieDB.RequireContract(required, addonName)
  -- Released consumers never passed a name. A colon call passes the contract here instead; it
  -- fails on `required` as it always has rather than raising an error.
  if type(addonName) ~= "string" or addonName == "" then addonName = nil end
  return checkContract(required, addonName)
end

--- "source" or "baked". Mode must be unmistakable, so this is public rather than internal.
LibQuestieDB.readMode = mode

--------------------------------------------------------------------------------------------
-- Lifecycle
--------------------------------------------------------------------------------------------

--- Drop cached values for one entity, or for everything when both arguments are omitted.
--- Registering a Correction after `ApplyRegisteredCorrections` has run must stay legal, which
--- is what this is for.
function LibQuestieDB.InvalidateCache(datatype, id)
  if datatype == nil then
    for _, entityType in ipairs(config.entityTypes) do
      local entity = LibQuestieDB[entityType.name]
      if entity then entity.InvalidateCache(nil) end
    end
    return
  end
  -- Accept the same case-insensitive datatype spellings the corrections API accepts;
  -- `InvalidateCache("quest", 2)` silently doing nothing was a live-probed defect.
  local canonical = LibQuestieDB.Corrections.CanonicalDatatype(datatype)
  local entity = canonical and LibQuestieDB[canonical]
  if entity then entity.InvalidateCache(id) end
end

--------------------------------------------------------------------------------------------
-- Own corrections
--------------------------------------------------------------------------------------------

--- QuestieDB applies its own layer at load, so base data is queryable immediately and
--- correctly — step 1 of the initialization order in DESIGN.md. A consumer then registers its
--- policy Corrections and calls `ApplyRegisteredCorrections("<its own name>")` in its staged
--- init; recomposition always includes every live layer, so QuestieDB's stays visible.
LibQuestieDB.ApplyRegisteredCorrections = LibQuestieDB.Corrections.ApplyRegisteredCorrections
LibQuestieDB.RegisterCorrection = LibQuestieDB.Corrections.RegisterCorrection
LibQuestieDB.RegisterRuntimeCorrection = LibQuestieDB.Corrections.RegisterRuntimeCorrection
LibQuestieDB.GetRegistrar = LibQuestieDB.Corrections.GetRegistrar
---Report the owner of the value returned by composed reads, including localization.
---@param datatype string
---@param id number
---@param key string|number
---@return string?
function LibQuestieDB.GetProvenance(datatype, id, key)
  local l10n = LibQuestieDB.l10n
  local translatedOwner = l10n and l10n.GetProvenance and l10n.GetProvenance(datatype, id, key)
  if translatedOwner then return translatedOwner end
  return LibQuestieDB.Corrections.GetProvenance(datatype, id, key)
end
LibQuestieDB.GetOwners = LibQuestieDB.Corrections.GetOwners
LibQuestieDB.SetCorrection = LibQuestieDB.Corrections.Set

LibQuestieDB.Corrections.ApplyRegisteredCorrections(LibQuestieDB.Corrections.OWNER)

--- Localization attaches after the Entity globals exist, and is a no-op when the artifact
--- carries no l10n data.
if LibQuestieDB.l10n and LibQuestieDB.l10n.Initialize then
  LibQuestieDB.l10n.Initialize()
end

--- Mode must be unmistakable in-game, so the indicator comes up as part of loading rather
--- than waiting for a consumer to ask for it.
if LibQuestieDB.ModeIndicator then
  LibQuestieDB.ModeIndicator.Initialize()
end

-- Consumers call GetLibQuestieDB. The LibQuestieDB global stays for consumers released before
-- it, which were all written against contract 5 or older, so it serves the contract 5 view.
-- When the global starts going away, deprecate RequireContract in the same release: it is how
-- the global's readers check their contract, and GetLibQuestieDB replaces it.
local GLOBAL_CONTRACT = 5
_G.GetLibQuestieDB = getLibQuestieDB
local globalView = deprecation.ViewFor(GLOBAL_CONTRACT)
if config.deprecateLibQuestieDBGlobal and type(CreateFrame) == "function" then
  -- The global is a proxy that notes which addons read it, for the whole session: an addon can
  -- first read it long after login, as one loaded on demand does. Each lookup reads the stack,
  -- which makes the global slower than asking by name, but it only lasts until the global goes.
  -- Only the first step pays, since `LibQuestieDB.Quest` returns a plain table.
  local warnedAboutGlobal = {} -- addon name -> true once warned, so later lookups skip the queue
  local proxyMeta = { __newindex = globalView }
  proxyMeta.__index = function(_, key)
    -- Only a named addon is warned: Blizzard's own code, such as /dump, names none, and "update
    -- your addons" would give the player nothing to act on. An addon newer than QuestieDB isn't.
    local addonName = deprecation.RequestingAddon()
    if addonName ~= "" and not newerAddons[addonName] and not warnedAboutGlobal[addonName] then
      warnedAboutGlobal[addonName] = true
      deprecation.WarnGlobal(addonName)
    end
    return globalView[key]
  end
  _G.LibQuestieDB = setmetatable({}, proxyMeta)
else
  _G.LibQuestieDB = globalView
end

return LibQuestieDB
