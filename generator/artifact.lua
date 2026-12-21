-- Inspect a generated build before a flavor test or a package replaces previous output.
-- This checks the Lua/TOC boundary. verify.lua checks the decoded values against their inputs.
local config = dofile("src/config.lua")
local codec = dofile("src/meta/codec.lua")
local toc = dofile("generator/toc.lua")
local lib = dofile("generator/lib.lua")

local artifact = {}

---Verification without arguments discovers local builds. Named builds are required,
---even if another requested flavor is present and passes all checks.
---@param names string[]
---@param directory string
---@return {flavor: table, toc: string}[]
function artifact.select(names, directory)
  local flavors = {}
  for _, name in ipairs(names) do
    flavors[#flavors + 1] = assert(config.flavorByName[name], "Unknown flavor: " .. name)
  end

  local builds = {}
  for _, flavor in ipairs(#names == 0 and config.flavors or flavors) do
    local path = directory .. "/" .. config.tocPath(flavor)
    if lib.fileExists(path) then
      builds[#builds + 1] = { flavor = flavor, toc = path }
    elseif #names > 0 then
      error(path .. " not generated. Run `lua generate.lua " .. flavor.name .. "` first.", 0)
    end
  end
  if #builds == 0 then
    error("No generated builds in " .. directory .. ". Run `lua generate.lua all` first.", 0)
  end
  return builds
end

---Generated chunks only assign data to the addon namespace. Keep them out of _G.
---@param path string
---@param db table
local function loadData(path, db)
  local chunk = assert(loadfile(path))
  setfenv(chunk, {})
  chunk(config.addonName, db)
end

---Load the generated files in TOC order, including languages skipped by this client.
---An intentional --no-l10n build has no locale entries. The caller decides whether
---a partial build is appropriate for its task.
---@param flavor table
---@return BakedPayload data
function artifact.read(flavor)
  local selector = config.tocPath(flavor)
  local header, _, files = toc.read(selector)
  assert(header["X-Mode"] == "baked" and header["X-Flavor"] == flavor.name,
    selector .. " must select Baked mode for " .. flavor.name)

  local path = config.payloadPath(flavor)
  local db = {}
  local start
  for index, file in ipairs(files) do
    if file:match("^src/baked/") or file == config.runtimeFiles.bakedReader then
      start = index
      break
    end
  end
  assert(files[start] == path, selector .. " must load " .. path .. " before the Baked reader")
  loadData(path, db)
  local data = db.bakedData
  assert(data and data.format == codec.version and data.flavor == flavor.name
    and type(data.localized) == "boolean" and type(data.locales) == "table" and not next(data.locales),
    path .. " has a missing or incompatible payload. Regenerate " .. flavor.name .. ".")

  local index = start + 1
  if data.localized then
    for i, line in ipairs(config.bakedLocaleFiles(flavor)) do
      local locale = config.locales[i]
      assert(files[index] == line, selector .. " expected " .. line .. " before the Baked reader")
      local language = config.localePath(path, locale)
      loadData(language, db)
      assert(type(data.locales[locale]) == "table", language .. " did not supply " .. locale)
      index = index + 1
    end
  end
  assert(files[index] == config.runtimeFiles.bakedReader, selector .. " expected the Baked reader after the data")
  for i = index + 1, #files do
    assert(not files[i]:match("^src/baked/"), selector .. " unexpected payload " .. files[i])
  end

  for _, entity in ipairs(config.entityTypes) do
    local name = entity.name
    local stored = data.entities and data.entities[name]
    assert(stored and type(stored.ids) == "string" and type(stored.rows) == "table"
      and type(stored.tables) == "table", path .. " lacks " .. name .. " data")
    if next(stored.rows) then
      for locale, blocks in pairs(data.locales) do
        assert(type(blocks[name]) == "string", selector .. " lacks " .. locale .. "/" .. name)
      end
    end
  end
  return data
end

return artifact
