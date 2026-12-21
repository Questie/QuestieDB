-- Installs small authored rows through the production storage components and real readers.
-- This does not run generate.lua orchestration or production correction/Derived Pass sets.
local lib = dofile("generator/lib.lua")
local payload = dofile("generator/payload.lua")
local emulator = dofile("emulator/metadata.lua")
local config = dofile("src/config.lua")
local fixture = {}

---@param value any
local function copy(value)
  if type(value) ~= "table" then return value end
  local result = {}
  for key, child in pairs(value) do result[key] = copy(child) end
  return result
end

---Loads schema and enums only; fixture.load selects the flavor before src/api.lua publishes faction masks.
function fixture.namespace()
  local db = { Meta = {} }
  for _, path in ipairs(config.runtimeFiles.head) do assert(loadfile(path))("QuestieDB", db) end
  for _, path in ipairs(config.enumFiles) do assert(loadfile(path))("QuestieDB", db) end
  return db
end

---Build a complete set of backends, including empty ID lists for unselected types.
---@param entities table<string, table> Raw rows by type and ID.
---@param translations? table<string, table> Values in l10n.extract format, omitted for --no-l10n.
---@param flavor? string
---@return BakedPayload
function fixture.build(entities, translations, flavor)
  local db = fixture.namespace()
  local data = payload.new(flavor or "Vanilla", translations ~= nil)
  for _, entity in ipairs(config.entityTypes) do
    local name = entity.name
    local records = entities[name] or {}
    local ids = lib.sortedIds(records)
    local stored = payload.buildType(db.Meta[name], records, ids)
    if translations then payload.addLocales(data, name, ids, translations[name] or {}) end
    data.entities[name] = stored
  end
  return data
end

---Round-trip the generated addon chunk, including Lua literal escaping and sparse keys.
---@param path string
---@param entities table<string, table>
---@param translations table<string, table>
---@param flavor? string
---@return BakedPayload
function fixture.write(path, entities, translations, flavor)
  payload.write(path, fixture.build(entities, translations, flavor))
  return fixture.read(path)
end

---Load all language files into a disposable namespace for cross-locale fixtures.
---@param path string
---@return BakedPayload
function fixture.read(path)
  local db = {}
  assert(loadfile(path))(config.addonName, db)
  if db.bakedData.localized then
    for _, locale in ipairs(config.locales) do
      assert(loadfile(config.localePath(path, locale)))(config.addonName, db)
    end
  end
  return db.bakedData
end

---Run the Baked file list with in-memory data in place of its generated Lua file.
---@param data BakedPayload
---@return table db
function fixture.addon(data)
  local flavor = config.flavorByName[data.flavor]
  emulator.install(config.addonName, { ["X-Flavor"] = flavor.name })
  local db = {}
  for _, path in ipairs(config.bakedFileList(flavor, false)) do
    if path == config.payloadPath(flavor) then
      db.bakedData = data
    else
      assert(loadfile(path))(config.addonName, db)
    end
  end
  return db
end

---Each load owns fresh Source payloads, registry state and read caches.
---@param mode "source"|"baked"
---@param entities table<string, table>
---@param data? BakedPayload
function fixture.load(mode, entities, data)
  local db = fixture.namespace()
  assert(loadfile("src/read/shared.lua"))("QuestieDB", db)
  assert(loadfile("src/corrections/registry.lua"))("QuestieDB", db)
  if mode == "source" then
    assert(loadfile("src/flavors/Vanilla.lua"))("QuestieDB", db)
    assert(loadfile(config.runtimeFiles.sourceReader))("QuestieDB", db)
    db.read.source.payloads = copy(entities)
    db.read.source.RemoveLoaderShim()
  else
    -- Do not mutate the caller's metadata API table when installing the emulator.
    _G.C_AddOns = nil
    db.bakedData = copy(data)
    emulator.install("QuestieDB", { ["X-Flavor"] = db.bakedData.flavor })
    assert(loadfile(config.runtimeFiles.bakedReader))("QuestieDB", db)
  end
  assert(loadfile("src/l10n/overlay.lua"))("QuestieDB", db)
  assert(loadfile("deprecations.lua"))("QuestieDB", db)
  assert(loadfile("src/deprecation.lua"))("QuestieDB", db)
  assert(loadfile("src/api.lua"))("QuestieDB", db)
  return db
end

return fixture
