-- Baked mode. The preceding generated Lua file installs only encoded blocks.
-- The four ID lists are the only entity values decoded at addon load.
local addonName, db = ...
local codec = db.Meta.codec
local deserialize = C_EncodingUtil.DeserializeCBOR
local floor = math.floor

local data = db.bakedData
local metadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
local flavor = metadata(addonName, "X-Flavor")
if not data or data.format ~= codec.version or data.flavor ~= flavor or
   not db.config.flavorByName[flavor] or type(data.localized) ~= "boolean" or type(data.locales) ~= "table" then
  error(("QuestieDB: missing or incompatible Baked payload for %s. Regenerate or reinstall QuestieDB.")
    :format(tostring(flavor)), 0)
end

if not data.localized and next(data.locales) then
  error("QuestieDB: unexpected localization files in unlocalized " .. flavor .. " payload", 0)
end

local baked = {}

---Read a required entry. Only the ID list and Presence mask can declare an absence.
---@param column BakedColumn?
---@param name string Entity type.
---@param id integer
---@param field integer|string Field index or "row".
---@return string bytes
local function readBytes(column, name, id, field)
  local page, slot = codec.address(id)
  local slots = column and codec.openPage(column, page)
  local bytes = slots and slots[slot]
  if type(bytes) ~= "string" then
    error(("QuestieDB: missing Baked %s %d %s (page %d)"):format(name, id, field, page), 0)
  end
  return bytes
end

---Build a backend over the selected flavor's ID list and independent field columns.
---@param meta table Entity schema.
---@return table backend
function baked.CreateBackend(meta)
  local name = meta.entity
  local stored = assert(data.entities[name], "QuestieDB: missing Baked data for " .. name)
  local ids = codec.decodeBlock(stored.ids)
  local idMap = {}
  for index = 1, #ids do idMap[ids[index]] = true end

  -- readField deserializes a new tree. Only the encoded bytes belong to the backend.
  local backend = { mode = "baked", hasScalarRows = true, returnsFreshTables = true }
  local constants, bits = meta.constantValues, {}
  for index = 1, meta.fieldCount do
    if meta.types[index] == "table" then bits[index] = 2 ^ (index - 1) end
  end

  ---The shared cache composes corrections and translations directly into this fresh row.
  ---@param id integer
  ---@return table?
  function backend.scalarRow(id)
    if not idMap[id] then return nil end
    local row = deserialize(readBytes(stored.rows, name, id, "row"))
    if constants then
      for index in pairs(constants) do row[index] = nil end
    end
    return row
  end

  ---A clear bit avoids even opening the field's page.
  ---@param id integer
  ---@param index integer
  ---@param row table?
  ---@return string?
  local function tableBytes(id, index, row)
    local bit = bits[index]
    if not bit or not row or not row.p or floor(row.p / bit) % 2 == 0 then return nil end
    return readBytes(stored.tables[index], name, id, index)
  end

  ---Read the base field without consulting the composed cache, including for GetRaw.
  ---@param id integer
  ---@param index integer
  ---@return any
  function backend.readField(id, index)
    if constants and constants[index] ~= nil then return nil end
    local row = backend.scalarRow(id)
    if not bits[index] then return row and row[index] or nil end
    local bytes = tableBytes(id, index, row)
    if bytes then return deserialize(bytes) end
    return nil
  end

  ---Only the immutable bytes survive between reads. Each call returns a fresh tree.
  ---@param id integer
  ---@param index integer
  ---@param row table
  ---@return function?
  function backend.tableProducer(id, index, row)
    local bytes = tableBytes(id, index, row)
    if bytes then return function() return deserialize(bytes) end end
    return nil
  end

  ---@return integer[] ids
  ---@return table<integer, boolean> membership
  function backend.getAllIds()
    return ids, idMap
  end

  return backend
end

-- Dynamic Correction registration needs the selected flavor before the public API loads.
db.flavor = db.config.flavorByName[flavor]
db.read = db.read or {}
db.read.baked = baked
db.mode = "baked"

return baked
