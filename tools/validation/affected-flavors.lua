-- Prints the flavors whose checks a change requires, one per line.
--
-- Reads changed paths from stdin. A path the Source TOC lists for specific flavors affects
-- only those; any other path (generator, tools, shared runtime, unknown) affects every flavor.
--
-- Usage: git diff --name-only BASE HEAD | lua5.1 tools/validation/affected-flavors.lua

local config = dofile("src/config.lua")
config.correctionManifest = dofile("src/corrections/manifest.lua")

local flavorByGameType = {}
for _, flavor in ipairs(config.flavors) do flavorByGameType[flavor.gameType] = flavor.name end

local scopedPaths = {}
for _, entry in ipairs(config.sourceFileEntries()) do
  if #entry.gameTypes > 0 then scopedPaths[entry.path] = entry.gameTypes end
end

local affected, any = {}, false
for path in io.stdin:lines() do
  -- Keep reading after an unscoped path: closing stdin early would fail the writer under pipefail.
  if path ~= "" and affected then
    any = true
    local gameTypes = scopedPaths[path]
    if (not gameTypes) then
      affected = nil
    else
      for _, gameType in ipairs(gameTypes) do affected[flavorByGameType[gameType]] = true end
    end
  end
end

for _, flavor in ipairs(config.flavors) do
  if (not any) or (not affected) or affected[flavor.name] then print(flavor.name) end
end
