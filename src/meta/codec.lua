-- Baked data uses the same base64 + zlib + CBOR envelope for ID lists, entity pages
-- and locale blocks. Only pages contain another layer of individually readable CBOR.
local _, db = ...
local codec = { version = 2 }
local floor = math.floor
-- Part of the payload format. Revisit the sparse item workload in ADR 0018 before changing.
local pageSize = 64

---Each page covers a fixed ID range. Keep slots one-based for dense CBOR arrays.
---@param id integer Entity ID, independent of the order of the stored IDs.
---@return integer page
---@return integer slot
function codec.address(id)
  return floor(id / pageSize), id % pageSize + 1
end

---@param encoded string
---@return table
function codec.decodeBlock(encoded)
  return C_EncodingUtil.DeserializeCBOR(
    C_EncodingUtil.DecompressString(C_EncodingUtil.DecodeBase64(encoded), 1))
end

---@alias BakedColumn table<integer, string|table<integer, string>> Page number to compressed block or its decoded slots.
---@class BakedEntityData
---@field ids string Compressed ascending ID list.
---@field rows BakedColumn
---@field tables table<integer, BakedColumn> Only table fields with stored values.

---Replace the compressed page on first use. Slots stay encoded so callers can always
---obtain a fresh row or table, even after the composed field cache is invalidated.
---@param column BakedColumn
---@param page integer
---@return table<integer, string>?
function codec.openPage(column, page)
  local slots = column[page]
  if type(slots) == "string" then
    slots = codec.decodeBlock(slots)
    column[page] = slots
  end
  return slots
end

if db then
  db.Meta = db.Meta or {}
  db.Meta.codec = codec
end

return codec
