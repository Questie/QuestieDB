-- Package preflight uses the runtime configuration and the same artifact inspection
-- as the scoped tests. Run from the checkout root and pass the requested flavor names.
local config = dofile("src/config.lua")
local artifact = dofile("generator/artifact.lua")

for _, name in ipairs(arg) do
  local flavor = assert(config.flavorByName[name], "Unknown flavor: " .. name)
  artifact.read(flavor)
end
io.write(config.contractVersion, "\n", config.minSupportedContract, "\n", config.plannedMinSupportedContract, "\n")
