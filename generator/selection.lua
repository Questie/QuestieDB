-- Shared selection rules for generation, round-trip verification and equivalence.
local config = dofile("src/config.lua")
local schema = dofile("generator/schema.lua")
local selection = {}

---Empty entries must fail even when other names would still select some data.
---@param option string
---@param value string
---@return table<string, boolean>
local function names(option, value)
  local selected = {}
  for name in (value .. ","):gmatch("(.-),") do
    if name == "" then error(option .. " requires a nonempty comma-separated list", 0) end
    selected[name] = true
  end
  return selected
end

---@param value string
---@return table<string, boolean>
function selection.types(value)
  local types = names("--types", value)
  for name in pairs(types) do
    if not config.entityTypeByName[name] then error("Unknown entity type: " .. name, 0) end
  end
  return types
end

---Resolve fields after all arguments so --types can come before or after --fields.
---A field need only exist on one selected type. Use the same names as the row writer.
---@param value string?
---@param types table<string, boolean>?
---@return table<string, boolean>?
function selection.fields(value, types)
  if not value then return nil end
  local fields = names("--fields", value)
  local known = {}
  for _, entity in ipairs(config.entityTypes) do
    if not types or types[entity.name] then
      local meta = schema.loadMaterialized(entity)
      for index = 1, meta.fieldCount do known[meta.names[index]] = true end
    end
  end
  for name in pairs(fields) do
    if not known[name] then error("Unknown field for selected entity types: " .. name, 0) end
  end
  return fields
end

---@param value string
---@return integer
function selection.sampleSize(value)
  local size = value:match("^%d+$") and tonumber(value)
  if not size or size < 1 or size == math.huge then
    error("--sample requires a positive integer, got '" .. value .. "'", 0)
  end
  return size
end

---Pick one ID per equal interval. Rounding the stride first can overshoot the limit.
---@param ids integer[] Ascending IDs.
---@param size integer? Omit to keep the full input.
---@return integer[]
function selection.sampleIds(ids, size)
  if not size or #ids <= size then return ids end
  local sampled = {}
  for i = 1, size do
    sampled[i] = ids[1 + math.floor((i - 1) * #ids / size)]
  end
  return sampled
end

return selection
