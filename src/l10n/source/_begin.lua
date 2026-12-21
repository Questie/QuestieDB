-- src/l10n/source/_begin.lua
--
-- Opens the Source-mode lookup block. The raw l10n/ files keep their Questie format and
-- locale guards, so only the client locale's payloads are captured. A scoped `QuestieLoader`
-- and `Questie` stand-in exist only until _end.lua hands the previous globals back.

local _, LibQuestieDB = ...
local config = LibQuestieDB and LibQuestieDB.config or dofile("src/config.lua")

-- Only Source and the offline generator consume the imported lookup layout.
-- The input tuple positions are independent of the public localization columns.
local lookup = {}
lookup.types = {
  Quest = { dir = "lookupQuests", field = "questLookup", override = "questLookupOverrides",
    from = { name = 1, objectivesText = 2 } },
  Npc = { dir = "lookupNpcs", field = "npcNameLookup", from = { name = 1, subName = 2 } },
  Item = { dir = "lookupItems", field = "itemLookup", override = "itemLookupOverrides" },
  Object = { dir = "lookupObjects", field = "objectLookup" },
}

---@class QuestieDBLookupField
---@field name string
---@field list? boolean
---@field from? integer Tuple position. Omitted for a scalar lookup.

for name, cfg in pairs(lookup.types) do
  cfg.fields = config.l10nFields[name]
  ---@type QuestieDBLookupField[]
  cfg.lookupFields = {}
  for _, field in ipairs(cfg.fields) do
    if not field.textIndex then
      cfg.lookupFields[#cfg.lookupFields + 1] = {
        name = field.name, list = field.list,
        from = cfg.from and assert(cfg.from[field.name], "Missing lookup position for " .. name .. "." .. field.name),
      }
    end
  end
end

---Make a fresh capture for one client or generator locale.
function lookup.newModule()
  local module = { translations = {} }
  for _, cfg in pairs(lookup.types) do module[cfg.field] = {} end
  return module
end

---Read a raw name or objective list. The caller decides how missing values
---affect base rows, trace updates and whole-row overrides.
---@param source string|table
---@param field QuestieDBLookupField
---@return string|string[]?
function lookup.value(source, field)
  local value = source
  if field.from then value = source[field.from] end
  if field.list then
    if type(value) == "string" and value ~= "" then return { value } end
    if type(value) == "table" and next(value) then return value end
    return nil
  end
  if type(value) == "string" then
    value = value:gsub("[%z\1-\31\127]", ""):match("^[ \t\r\n]*(.-)[ \t\r\n]*$")
    if value == "" then return nil end
  end
  return value
end

-- Offline imports use their own sandbox and never install the client shim.
if not LibQuestieDB then return lookup end

local capture = {
  locale = GetLocale(),
  previousLoader = rawget(_G, "QuestieLoader"),
  previousQuestie = rawget(_G, "Questie"),
  lookup = lookup,
  module = lookup.newModule(),
}
LibQuestieDB.__l10nSourceCapture = capture

local modules = { l10n = capture.module, QuestieDB = {} }
---@param _ table
---@param name string
local function importModule(_, name)
  modules[name] = modules[name] or {}
  return modules[name]
end
_G.QuestieLoader = { ImportModule = importModule }
_G.Questie = {}
