-- Shared Baked format. The generator, package preflight and client use the same
-- payload shape and admission checks. Only the generator computes the build ID.
local _, db = ...
local codec = { version = 3 }
local floor = math.floor
-- Part of the payload format. Revisit the sparse item workload in ADR 0018 before changing.
local pageSize = 64

---@class BakedPayload
---@field format integer
---@field flavor string
---@field buildId string Set after composition and before writing any file.
---@field localized boolean False for an explicit --no-l10n build.
---@field entities table<string, BakedEntityData>
---@field locales table<string, table<string, string>> Loaded language blocks, including their buildId.

---The chunk supplies its own format version. Never upgrade an old file by
---silently substituting the current reader version. Only loaded files populate locales.
---@param format integer
---@param flavor string
---@param localized boolean
---@param buildId? string Omitted while the generator is composing the columns.
---@param entities? table<string, BakedEntityData>
---@return BakedPayload
function codec.newPayload(format, flavor, localized, buildId, entities)
  return {
    format = format, flavor = flavor, localized = localized, buildId = buildId,
    entities = entities or {}, locales = {},
  }
end

---@param data BakedPayload
---@param locale string
---@param blocks table<string, string>
local function checkLocale(data, locale, blocks)
  if not data or data.format ~= codec.version or not data.localized or type(blocks) ~= "table"
      or not data.buildId or blocks.buildId ~= data.buildId then
    error(("QuestieDB: incompatible %s localization for %s. Regenerate or reinstall the complete build.")
      :format(locale, data and data.flavor or "missing entity data"), 0)
  end
end

---A translation column is addressed by position in this build's ordered ID list.
---Check compatibility before making any part of the language visible.
---@param data BakedPayload
---@param locale string
---@param blocks table<string, string>
function codec.attachLocale(data, locale, blocks)
  checkLocale(data, locale, blocks)
  assert(not data.locales[locale], "QuestieDB: duplicate localization file for " .. locale)
  data.locales[locale] = blocks
end

---Admit the selected files before constructing backends. Also check direct assignments
---from stale pre-v3 locale chunks, which bypass attachLocale entirely.
---@param data BakedPayload
---@param config table
---@param flavor string TOC flavor.
---@param buildId string TOC build ID.
function codec.validatePayload(data, config, flavor, buildId)
  if not data or data.format ~= codec.version or data.flavor ~= flavor or not config.flavorByName[flavor]
      or type(buildId) ~= "string" or buildId == "" or data.buildId ~= buildId
      or type(data.localized) ~= "boolean" or type(data.locales) ~= "table" or type(data.entities) ~= "table" then
    error(("QuestieDB: missing or incompatible Baked payload for %s. Regenerate or reinstall the complete build.")
      :format(tostring(flavor)), 0)
  end
  for locale, blocks in pairs(data.locales) do checkLocale(data, locale, blocks) end
  for _, entity in ipairs(config.entityTypes) do
    local name = entity.name
    local stored = data.entities[name]
    assert(stored and type(stored.ids) == "string" and type(stored.rows) == "table"
      and type(stored.tables) == "table", "QuestieDB: invalid " .. flavor .. "/" .. name .. " data")
    if next(stored.rows) then
      for locale, blocks in pairs(data.locales) do
        assert(type(blocks[name]) == "string", "QuestieDB: missing localization block " .. locale .. "/" .. name)
      end
    end
  end
end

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

---Decode a replacement language into a temporary table. Missing language files
---are normal for custom locales. Missing columns within a loaded language are errors.
---@param data BakedPayload?
---@param locale string
---@param availableTypes table<string, boolean> Entity types with base IDs.
---@return table<string, table> blocks
function codec.decodeLocale(data, locale, availableTypes)
  local blocks = {}
  local loaded = data and data.locales[locale]
  if not loaded or locale == "enUS" then return blocks end
  for name, available in pairs(availableTypes) do
    if available then
      local encoded = loaded[name]
      if not encoded then error("QuestieDB: missing localization block " .. locale .. "/" .. name, 0) end
      local block = codec.decodeBlock(encoded)
      if type(block) ~= "table" then
        error("QuestieDB: invalid localization block " .. locale .. "/" .. name, 0)
      end
      blocks[name] = block
    end
  end
  return blocks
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
