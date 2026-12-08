-- src/deprecation.lua
--
-- Deprecation warnings and per-contract views (ADR 0017). The names QuestieDB deprecates or
-- removes are listed in deprecations.lua at the repository root; this file applies them.
--
-- A consumer that asks GetLibQuestieDB for a contract gets either the library itself or, when
-- names it may use were deprecated or removed since, a view of the library. The view keeps the
-- library's tables except along the path to each changed name, where a wrapper warns the
-- player to update that addon and, once the name is removed, answers with its fallback instead
-- of crashing the addon. A consumer with nothing to warn about gets the library itself, at full
-- speed.

local _, LibQuestieDB = ...

local deprecation = {}

--------------------------------------------------------------------------------------------
-- Warnings
--------------------------------------------------------------------------------------------

--- Seconds after PLAYER_LOGIN before warning, so the message isn't lost on a slow login.
local WARNING_DELAY = 20

local pendingWarnings = {} -- addon name -> { contract = oldest deprecated contract?, text = first reason? }
local warnedAddons = {} -- addon name -> true once warned this session
local warningScheduled = false
local loggedIn = false -- Set by our own PLAYER_LOGIN handler, so later handlers don't wait again.
local loginCallbacks

---Run `callback` once the player is logged in: now if already, else on PLAYER_LOGIN.
function deprecation.WhenLoggedIn(callback)
  if loggedIn or (IsLoggedIn and IsLoggedIn()) then
    callback()
    return
  end
  if not loginCallbacks then
    loginCallbacks = {}
    local frame = CreateFrame("Frame")
    frame:RegisterEvent("PLAYER_LOGIN")
    frame:SetScript("OnEvent", function(self)
      self:UnregisterEvent("PLAYER_LOGIN")
      loggedIn = true
      local callbacks = loginCallbacks
      loginCallbacks = nil
      for _, fn in ipairs(callbacks) do fn() end
    end)
  end
  loginCallbacks[#loginCallbacks + 1] = callback
end

---The addon whose code called into QuestieDB: the first addon other than QuestieDB and
---Blizzard's own in the stack's file paths, such as `Interface/AddOns/Questie/Modules/X.lua`.
---Several frames are read, so a consumer calling through pcall or a helper is still found.
---Only files carry an addon path: code from an inline XML handler or `loadstring` names none,
---and a path that `loadstring` code mentions reads as one (docs/debugstack.md).
---@return string addonName Empty when the stack names no other addon.
function deprecation.RequestingAddon()
  if type(debugstack) ~= "function" then return "" end
  local stack = debugstack(2, 6, 0) or ""
  for addonName in stack:gmatch("[Aa][Dd][Dd][Oo][Nn][Ss][/\\]([^/\\]+)[/\\]") do
    if addonName ~= LibQuestieDB.addonName and addonName:sub(1, 9) ~= "Blizzard_" then return addonName end
  end
  return ""
end

local function printWarnings()
  warningScheduled = false
  for addonName, reason in pairs(pendingWarnings) do
    pendingWarnings[addonName] = nil
    if not warnedAddons[addonName] then
      warnedAddons[addonName] = true
      local who = addonName ~= "" and addonName or "An addon"
      local fix = addonName ~= "" and ("Update " .. addonName) or "Update your addons"
      local what = reason.text
      if reason.contract then
        what = ("uses QuestieDB contract %d, which an upcoming QuestieDB release no longer supports"):format(reason.contract)
      end
      local message = ("|cffff8000QuestieDB:|r %s %s. %s to keep it working."):format(who, what, fix)
      if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(message) else print(message) end
    end
  end
end

---Queue a warning for an addon; each addon is warned at most once per session. A deprecated
---contract is named in preference to other reasons, since updating the addon fixes them all.
---@param addonName string Empty when unknown.
---@param contract integer? A deprecated contract the addon asked for.
---@param text string? Otherwise, what the addon does, such as "reads … through the global".
function deprecation.Warn(addonName, contract, text)
  if warnedAddons[addonName] then return end
  local reason = pendingWarnings[addonName] or {}
  if contract then reason.contract = math.min(reason.contract or contract, contract) end
  reason.text = reason.text or text
  pendingWarnings[addonName] = reason
  if warningScheduled then return end
  warningScheduled = true
  deprecation.WhenLoggedIn(function() C_Timer.After(WARNING_DELAY, printWarnings) end)
end

--------------------------------------------------------------------------------------------
-- Per-contract views
--------------------------------------------------------------------------------------------

local entries = LibQuestieDB.deprecations or {}

-- The list is checked when the addon loads, so a malformed entry fails during development.
local function isContract(value) return type(value) == "number" and value >= 1 and value % 1 == 0 end
for index, entry in ipairs(entries) do
  local problem
  if type(entry.name) ~= "string" or not entry.name:match("^[%a_][%w_]*[%.%w_]*$") then
    problem = "name must be a dotted path below LibQuestieDB"
  elseif not isContract(entry.deprecatedIn) then
    problem = "deprecatedIn must be a positive integer"
  elseif entry.removedIn ~= nil and (not isContract(entry.removedIn) or entry.removedIn <= entry.deprecatedIn) then
    problem = "removedIn must be a positive integer above deprecatedIn"
  elseif entry.field and not entry.name:match("^[%a_][%w_]*%.[%a_][%w_]*$") then
    problem = "a field is named Entity.field"
  end
  if problem then error(("QuestieDB: deprecations.lua entry %d: %s"):format(index, problem), 0) end
end

---The entries a consumer of `contract` should be warned about: deprecated by this release, and
---not yet removed in the contract it asked for.
local function entriesFor(contract)
  local current = LibQuestieDB.config.contractVersion
  local found = {}
  for _, entry in ipairs(entries) do
    if entry.deprecatedIn <= current and (entry.removedIn == nil or contract < entry.removedIn) then
      found[#found + 1] = entry
    end
  end
  return found
end

---A table that holds its own values first and reads and writes everything else through `base`,
---so values added to the library later still reach the view.
local function layer(base)
  local copy = {}
  for key, value in pairs(base) do copy[key] = value end
  return setmetatable(copy, { __index = base, __newindex = base })
end

local function split(name)
  local parts = {}
  for part in name:gmatch("[^%.]+") do parts[#parts + 1] = part end
  return parts
end

---Build the view a consumer of `contract` gets, or the library itself when nothing applies.
---@param contract integer
---@param addonName string? Nil for the global's readers, who are named from the stack.
local function buildView(contract, addonName)
  local applicable = entriesFor(contract)
  if #applicable == 0 then return LibQuestieDB end

  local current = LibQuestieDB.config.contractVersion
  local function warnAbout(entry)
    local name = addonName or deprecation.RequestingAddon()
    if name == "" then return end
    local when = entry.removedIn and entry.removedIn <= current and "which QuestieDB removed"
      or "which an upcoming QuestieDB release removes"
    deprecation.Warn(name, nil, ("uses LibQuestieDB.%s, %s"):format(entry.name, when))
  end

  local view = layer(LibQuestieDB)
  local layered = { [LibQuestieDB] = view } -- library table -> its layer in this view
  ---The view's layer for the table at `parts[1..depth]`, made along the way.
  local function layerAt(parts, depth)
    local viewTable, libraryTable = view, LibQuestieDB
    for index = 1, depth do
      libraryTable = libraryTable and rawget(libraryTable, parts[index])
      if type(libraryTable) ~= "table" then return nil end
      local own = layered[libraryTable]
      if not own then
        own = layer(libraryTable)
        layered[libraryTable] = own
        rawset(viewTable, parts[index], own)
      end
      viewTable = own
    end
    return viewTable, libraryTable
  end

  local fieldsByEntity = {} -- entity name -> { field name -> entry }
  local valuesByTable = {} -- view layer -> { key -> entry } for deprecated non-function values

  for _, entry in ipairs(applicable) do
    local parts = split(entry.name)
    local leaf = parts[#parts]
    local parent, libraryParent = layerAt(parts, #parts - 1)
    if parent then
      local real = libraryParent[leaf]
      if entry.field then
        fieldsByEntity[parts[1]] = fieldsByEntity[parts[1]] or {}
        fieldsByEntity[parts[1]][leaf] = entry
      end
      if type(real) == "function" or (real == nil and (entry.field or entry.callable)) then
        -- Field accessors and functions keep working, then answer the fallback once removed.
        rawset(parent, leaf, function(...)
          warnAbout(entry)
          if real then return real(...) end
          return entry.fallback
        end)
      else
        rawset(parent, leaf, nil)
        valuesByTable[parent] = valuesByTable[parent] or {}
        valuesByTable[parent][leaf] = entry
      end
    end
  end

  -- Values other than functions are served from __index, which only runs for missing keys.
  for viewTable, byKey in pairs(valuesByTable) do
    local base = getmetatable(viewTable).__index
    getmetatable(viewTable).__index = function(_, key)
      local entry = byKey[key]
      if entry then
        warnAbout(entry)
        local value = base[key]
        if value == nil then return entry.fallback end
        return value
      end
      return base[key]
    end
  end

  -- Fields are also read by name or index through Get, GetAll, GetRaw and GetByIndex.
  for entityName, byField in pairs(fieldsByEntity) do
    local entityView, entity = layerAt({ entityName }, 1)
    if entityView then
      local keys = LibQuestieDB.Meta[entityName] and LibQuestieDB.Meta[entityName].keys or {}
      local byKey = {}
      for fieldName, entry in pairs(byField) do
        byKey[fieldName] = entry
        if keys[fieldName] then byKey[keys[fieldName]] = entry end
      end
      local function read(original)
        return function(id, key)
          local entry = byKey[key]
          if entry then
            warnAbout(entry)
            if keys[entry.name:match("[^%.]+$")] == nil then return entry.fallback end
          end
          return original(id, key)
        end
      end
      rawset(entityView, "Get", read(entity.Get))
      rawset(entityView, "GetRaw", read(entity.GetRaw))
      rawset(entityView, "GetByIndex", read(entity.GetByIndex))
      local getAll = entity.GetAll
      rawset(entityView, "GetAll", function(id, requestedKeys)
        for _, key in ipairs(requestedKeys) do
          if byKey[key] then warnAbout(byKey[key]) end
        end
        return getAll(id, requestedKeys)
      end)
    end
  end

  return view
end

local views = {} -- "contract:addon" -> view

---The table a consumer of `contract` gets: the library itself, or a view that warns about the
---names deprecated or removed since that contract.
---@param contract integer
---@param addonName string? Nil for the global's readers, who are named from the stack.
function deprecation.ViewFor(contract, addonName)
  local key = contract .. ":" .. (addonName or "")
  local view = views[key]
  if not view then
    view = buildView(contract, addonName)
    views[key] = view
  end
  return view
end

LibQuestieDB.deprecation = deprecation

return deprecation
