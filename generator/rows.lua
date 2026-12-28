-- generator/rows.lua
--
-- Builds the per-entity Scalar row and Presence mask used by Baked storage.

local encode = dofile("generator/encode.lua")

local rows = {}

---@param meta table Entity metadata.
---@param sourceRow table Raw composed entity row.
---@param fieldFilter table<string, boolean>? Optional tracer-bullet field selection.
---@return table scalarRow Scalar values under field-index keys plus `p`. Empty for a default-only entity.
---@return table<integer, string> tables Encoded table values by field index.
function rows.build(meta, sourceRow, fieldFilter)
  -- Binary64 represents every mask through 2^52 - 1 exactly.
  if meta.fieldCount > 52 then
    error(("%s schema has %d fields; the presence mask supports at most 52")
      :format(meta.entity, meta.fieldCount), 2)
  end

  local scalarRow, tables = {}, {}
  local presence = 0

  for fieldIndex = 1, meta.fieldCount do
    if not fieldFilter or fieldFilter[meta.names[fieldIndex]] then
      local value = encode.field(meta, fieldIndex, sourceRow[fieldIndex])
      if value ~= nil then
        if meta.types[fieldIndex] == "table" then
          tables[fieldIndex] = value
          presence = presence + 2 ^ (fieldIndex - 1)
        else
          scalarRow[fieldIndex] = value
        end
      end
    end
  end

  if presence ~= 0 then scalarRow.p = presence end
  return scalarRow, tables
end

return rows
