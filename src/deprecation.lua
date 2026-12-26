-- src/deprecation.lua
--
-- Deprecation warnings and per-contract views (ADR 0017). The names QuestieDB deprecates or
-- removes are listed in deprecations.lua at the repository root; this file applies them.
--
-- A consumer that asks GetLibQuestieDB for a contract gets either the library itself or, when
-- names it may use were deprecated or removed since, a view of the library. The view keeps the
-- library's tables except along the path to each changed name, where a wrapper warns the
-- player to update that addon and, once the name is removed, answers with its fallback instead
-- of crashing the addon. A field whose value changed shape is served to older consumers in its
-- old shape, without a warning. A consumer with nothing to warn about gets the library itself,
-- at full speed.

local ADDON_NAME, LibQuestieDB = ...

local deprecation = {}

--------------------------------------------------------------------------------------------
-- Warnings
--------------------------------------------------------------------------------------------

--- Seconds after PLAYER_LOGIN before warning, so the message isn't lost on a slow login.
local WARNING_DELAY = 20

local pendingWarnings = {} -- addon name -> reason key -> reason, until printed
local warnedReasons = {} -- addon name -> reason key -> true once printed this session
local warningHandlers = {} -- addon name -> the function it gave GetLibQuestieDB for its warnings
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

--- Stack levels searched for the caller. QuestieDB's own frames, C functions and tail calls
--- come first, a handful at most; a tail-recursive loop leaves one level per lost call.
local CALLER_SEARCH_LEVELS = 20

---The addon whose code called into QuestieDB. The stack is read one frame at a time, past
---QuestieDB's own frames, C functions such as pcall, and frames lost to tail calls. The first
---frame after those is the caller, and it names an addon when it runs code from one of that
---addon's files, printed as `[Interface/AddOns/<Name>/…]`. Frames below the caller aren't read,
---since they belong to whoever called it (docs/debugstack.md). A caller that tail-called into
---QuestieDB has left the stack, so the frame below it, its own caller, is named instead.
---@return string addonName Empty when the caller is Blizzard's code or code outside any addon's
---files, such as an inline XML handler or `loadstring` code, or when the stack ends first.
function deprecation.RequestingAddon()
  if type(debugstack) ~= "function" then return "" end
  for level = 2, CALLER_SEARCH_LEVELS + 1 do -- Level 2 is the function that called this one.
    local frame = debugstack(level, 1, 0)
    if not frame or frame == "" then return "" end
    local addonName = frame:match("^%[Interface/AddOns/([^/]+)/")
    local passedOver = addonName == ADDON_NAME or frame:find("^%[C%]") or frame:find("^%[tail call%]")
    if not passedOver then
      if addonName and addonName:sub(1, 9) ~= "Blizzard_" then return addonName end
      return ""
    end
  end
  return ""
end

-- Chat colours: the addon to update, what it uses, and a name QuestieDB already removed.
local ADDON_COLOR, SUBJECT_COLOR, REMOVED_COLOR = "ff8000", "ffd100", "ff2020"
local function paint(color, text) return ("|cff%s%s|r"):format(color, text) end

--- An addon's lines print most urgent first: a refused contract stops it, and a removed name
--- already changes how it behaves.
local RANK_REFUSED, RANK_REMOVED, RANK_CONTRACT, RANK_DEPRECATED, RANK_GLOBAL = 1, 2, 3, 4, 5

---What the addon does, and what updating it achieves.
---@return string what
---@return string outcome
local function describe(reason)
  if reason.refused then
    return ("uses %s, which %s"):format(paint(SUBJECT_COLOR, "QuestieDB contract " .. reason.contract),
      paint(REMOVED_COLOR, "QuestieDB no longer supports")), "fix it"
  elseif reason.contract then
    return ("uses %s, which an upcoming QuestieDB release no longer supports")
      :format(paint(SUBJECT_COLOR, "QuestieDB contract " .. reason.contract)), "keep it working"
  elseif reason.global then
    return ("reads QuestieDB through the %s, which an upcoming QuestieDB release removes")
      :format(paint(SUBJECT_COLOR, "LibQuestieDB global")), "keep it working"
  elseif reason.removed then
    return ("uses %s, which %s"):format(paint(SUBJECT_COLOR, "LibQuestieDB." .. reason.name),
      paint(REMOVED_COLOR, "QuestieDB removed")), "fix it"
  end
  return ("uses %s, which an upcoming QuestieDB release removes")
    :format(paint(SUBJECT_COLOR, "LibQuestieDB." .. reason.name)), "keep it working"
end

-- A line starts with the addon's name: the fix is in that addon, and players report a chat line
-- to the name it starts with. The sentence still names QuestieDB, so the addon's author can tell
-- where it comes from. When updating doesn't help, often because no update exists yet, the
-- player is asked to tell the author.
local function message(addonName, reason)
  if reason.newer then
    -- The addon is newer than QuestieDB, so QuestieDB is what to update and starts the line.
    return ("%s %s needs %s, which this version doesn't support yet. To use %s, update %s.")
      :format(paint(ADDON_COLOR, "QuestieDB:"), addonName ~= "" and addonName or "An addon",
        paint(SUBJECT_COLOR, "QuestieDB contract " .. reason.contract), addonName ~= "" and addonName or "it",
        paint(ADDON_COLOR, "QuestieDB"))
  end
  local what, outcome = describe(reason)
  if addonName == "" then
    return ("%s An addon %s. To %s, update your addons. If that doesn't help, tell their authors.")
      :format(paint(ADDON_COLOR, "QuestieDB:"), what, outcome)
  end
  return ("%s this version %s. To %s, update %s. If that doesn't help, tell its author.")
    :format(paint(ADDON_COLOR, addonName .. ":"), what, outcome, paint(ADDON_COLOR, addonName))
end

local function byRankThenKey(a, b)
  if a.reason.rank ~= b.reason.rank then return a.reason.rank < b.reason.rank end
  return a.key < b.key
end

---The reason as an addon's warning handler sees it: what kind of warning, and the contract or
---name it is about.
local function publicReason(reason)
  if reason.refused then return { kind = "refused", contract = reason.contract, newer = reason.newer } end
  if reason.contract then return { kind = "contract", contract = reason.contract } end
  if reason.global then return { kind = "global" } end
  return { kind = reason.removed and "removed" or "deprecated", name = reason.name }
end

local function show(text)
  if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(text) else print(text) end
end

---Give the line to the addon's own handler, if it has one. Returns whether the handler took it.
---A handler that raises hasn't taken it, so the caller prints it. The error goes to the client's
---error handler from inside the failing call, so its report shows the handler's own stack. When
---the client can't take it, because it has no error handler or that fails too, the error is
---printed in chat instead, so it can't be lost.
local function handOver(addonName, text, reason)
  local handler = warningHandlers[addonName]
  if not handler then return false end
  local publicView = publicReason(reason)
  local function report(problem)
    local errorHandler = type(geterrorhandler) == "function" and geterrorhandler()
    if not (errorHandler and pcall(errorHandler, problem)) then
      show(("%s %s's warning handler failed: %s"):format(paint(ADDON_COLOR, "QuestieDB:"), addonName,
        tostring(problem)))
    end
    return problem
  end
  return (xpcall(function() return handler(text, publicView) end, report))
end

local function printWarnings()
  warningScheduled = false
  local addonNames = {}
  for addonName in pairs(pendingWarnings) do addonNames[#addonNames + 1] = addonName end
  table.sort(addonNames)
  for _, addonName in ipairs(addonNames) do
    local lines = {}
    for key, reason in pairs(pendingWarnings[addonName]) do lines[#lines + 1] = { key = key, reason = reason } end
    pendingWarnings[addonName] = nil
    table.sort(lines, byRankThenKey)
    warnedReasons[addonName] = warnedReasons[addonName] or {}
    -- Marked before any handler runs, so a handler that trips one of its own addon's warnings
    -- doesn't queue that line again.
    for _, line in ipairs(lines) do warnedReasons[addonName][line.key] = true end
    for _, line in ipairs(lines) do
      local text = message(addonName, line.reason)
      local handled = handOver(addonName, text, line.reason)
      -- What already broke is printed even when the addon handles its warnings: the handler is
      -- the addon's own code, which is the outdated part when these lines matter most.
      if not handled or line.reason.refused or line.reason.removed then show(text) end
    end
  end
end

---Queue a line for an addon, unless it already has one for the same reason this session.
---@param addonName string Empty when unknown.
---@param key string What the line is about; one line per addon and key.
---@param reason table What describe() reads, with the line's rank.
local function queue(addonName, key, reason)
  if warnedReasons[addonName] and warnedReasons[addonName][key] then return end
  pendingWarnings[addonName] = pendingWarnings[addonName] or {}
  local pending = pendingWarnings[addonName][key]
  if key == "contract" and pending then reason.contract = math.min(pending.contract, reason.contract) end
  pendingWarnings[addonName][key] = reason
  if warningScheduled then return end
  warningScheduled = true
  deprecation.WhenLoggedIn(function() C_Timer.After(WARNING_DELAY, printWarnings) end)
end

-- Each addon gets one line per reason per session, so its author sees everything to fix at once.

---Let an addon handle its own warnings: `handler(message, reason)` is called with each line
---instead of printing it, when it would have printed. A refused contract or a removed name is
---printed as well. A later handler from the same addon replaces an earlier one.
---@param addonName string
---@param handler fun(message: string, reason: table)
function deprecation.SetWarningHandler(addonName, handler)
  warningHandlers[addonName] = handler
end

---Warn that an addon asked for a contract below the planned floor. One line names the oldest
---contract it asked for.
---@param addonName string Empty when unknown.
---@param contract integer
function deprecation.WarnContract(addonName, contract)
  queue(addonName, "contract", { rank = RANK_CONTRACT, contract = contract })
end

---Warn that a contract check refused an addon's contract: newer than this release, or older than
---it still supports. The check's caller also gets the reason; this tells the player.
---@param addonName string Empty when unknown.
---@param contract integer
function deprecation.WarnRefused(addonName, contract)
  queue(addonName, "refused", { rank = RANK_REFUSED, contract = contract,
    newer = contract > LibQuestieDB.config.contractVersion, refused = true })
end

---Warn that an addon reads the LibQuestieDB global.
---@param addonName string
function deprecation.WarnGlobal(addonName)
  queue(addonName, "global", { rank = RANK_GLOBAL, global = true })
end

---Warn that an addon uses a name listed in deprecations.lua.
---@param addonName string
---@param name string The path below LibQuestieDB, such as "Quest.questLevel".
---@param removed boolean True once QuestieDB removed it, so updating fixes the addon.
function deprecation.WarnName(addonName, name, removed)
  queue(addonName, "name:" .. name,
    { rank = removed and RANK_REMOVED or RANK_DEPRECATED, name = name, removed = removed })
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
  elseif entry.legacyValue ~= nil and (type(entry.legacyValue) ~= "function" or entry.removedIn ~= nil) then
    problem = "legacyValue must be a function and can't be combined with removedIn"
  end
  if problem then error(("QuestieDB: deprecations.lua entry %d: %s"):format(index, problem), 0) end
end

---Whether a name in deprecations.lua is an entity field, such as "Quest.disabledByQuest": a
---lowercase name directly below Quest, Npc, Item or Object. Fields are lowercase and entity
---methods uppercase (the contract-surface suite checks it), so a removed field is still known.
---@param name string
function deprecation.IsEntityField(name)
  local entityName, fieldName = name:match("^([%a_][%w_]*)%.([%a_][%w_]*)$")
  local meta = entityName and LibQuestieDB.Meta and LibQuestieDB.Meta[entityName]
  return type(meta) == "table" and type(meta.keys) == "table" and fieldName:match("^%l") ~= nil
end

---The entries a consumer of `contract` is served differently: deprecated by this release, and
---not yet removed in the contract it asked for. An entry with `legacyValue` is no deprecation,
---but a field whose value changed shape in `deprecatedIn`; only consumers below that contract
---are served the old shape.
local function entriesFor(contract)
  local current = LibQuestieDB.config.contractVersion
  local found = {}
  for _, entry in ipairs(entries) do
    local applies
    if entry.legacyValue then
      applies = entry.deprecatedIn <= current and contract < entry.deprecatedIn
    else
      applies = entry.deprecatedIn <= current and (entry.removedIn == nil or contract < entry.removedIn)
    end
    if applies then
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

---A copy of `value`, so a consumer changing a table it read can't change what others read, as
---with every other read. Fallbacks are literals in deprecations.lua, so they hold no cycles.
local function copyValue(value)
  if type(value) ~= "table" then return value end
  local copy = {}
  for key, inner in pairs(value) do copy[key] = copyValue(inner) end
  return copy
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
  local warned = {} -- entry -> true once this view's addon has been warned about it
  local function warnAbout(entry)
    if warned[entry] or entry.legacyValue then return end
    local name = addonName or deprecation.RequestingAddon()
    if name == "" then return end
    deprecation.WarnName(name, entry.name, entry.removedIn ~= nil and entry.removedIn <= current)
    -- A named view has one reader, so once it's warned every later use can skip the work. The
    -- global's view serves every addon that reads the global, so it keeps asking who calls.
    if addonName then warned[entry] = true end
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
    local field = deprecation.IsEntityField(entry.name)
    local parent, libraryParent = layerAt(parts, #parts - 1)
    if parent then
      local real = libraryParent[leaf]
      if field then
        fieldsByEntity[parts[1]] = fieldsByEntity[parts[1]] or {}
        fieldsByEntity[parts[1]][leaf] = entry
      end
      if type(real) == "function" or (real == nil and (field or entry.callable)) then
        -- Field accessors and functions keep working, then answer the fallback once removed.
        rawset(parent, leaf, function(...)
          warnAbout(entry)
          if real and entry.legacyValue then
            local value = real(...)
            -- An unknown id reads nil for every field, in the old shape too.
            if value == nil and not libraryParent.Exists((...)) then return nil end
            return entry.legacyValue(value)
          end
          if real then return real(...) end
          -- An unknown id reads nil for every field, so a fallback can't pass for a real row.
          if field and not libraryParent.Exists((...)) then return nil end
          return copyValue(entry.fallback)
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
        if value == nil then return copyValue(entry.fallback) end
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
      local removed = {} -- entry -> true when the library no longer knows the field
      for fieldName, entry in pairs(byField) do
        byKey[fieldName] = entry
        if keys[fieldName] then byKey[keys[fieldName]] = entry else removed[entry] = true end
      end
      local function read(original)
        return function(id, key)
          local entry = byKey[key]
          if entry then
            warnAbout(entry)
            if removed[entry] then
              if not entity.Exists(id) then return nil end
              return copyValue(entry.fallback)
            end
            if entry.legacyValue then
              local value = original(id, key)
              if value == nil and not entity.Exists(id) then return nil end
              return entry.legacyValue(value)
            end
          end
          return original(id, key)
        end
      end
      rawset(entityView, "Get", read(entity.Get))
      rawset(entityView, "GetRaw", read(entity.GetRaw))
      rawset(entityView, "GetByIndex", read(entity.GetByIndex))
      local getAll = entity.GetAll
      rawset(entityView, "GetAll", function(id, requestedKeys)
        local values = getAll(id, requestedKeys)
        -- Counted as the library counts them, so a hole in the list doesn't end the walk early.
        for index = 1, #requestedKeys do
          local entry = byKey[requestedKeys[index]]
          if entry then
            warnAbout(entry)
            -- The library no longer knows a removed field, so it left the slot empty.
            if values and removed[entry] then
              values[index] = copyValue(entry.fallback)
            elseif values and entry.legacyValue then
              values[index] = entry.legacyValue(values[index])
            end
          end
        end
        return values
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
