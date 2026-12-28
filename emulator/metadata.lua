-- emulator/metadata.lua
--
-- Stands in for the WoW client's addon-metadata API so a generated database can be proven
-- correct without launching the game.
--
-- Written as a library because Questie's test harness consumes it too: the same emulator
-- backs QuestieDB's round-trip verification, the source/baked equivalence test, and Questie's
-- own unit tests against a real generated artifact.
--
-- The generated payload runs like any other Lua file. Only small header directives
-- travel through the metadata API.

local emulator = {}
local toc = dofile("generator/toc.lua")

---Return the custom headers and full header set for a generated TOC.
---@param path string
function emulator.parse(path)
  local custom, headers = toc.read(path)
  return custom, headers
end

--------------------------------------------------------------------------------------------
-- Installation
--------------------------------------------------------------------------------------------

--- Install `C_AddOns.GetAddOnMetadata` over a parsed map, matching the client's signature:
--- `GetAddOnMetadata(addonName, key) -> value or nil`.
---
---@param addonName string
---@param map table
function emulator.install(addonName, map)
  local handle = { addonName = addonName, map = map }

  local function getAddOnMetadata(requestedAddon, key)
    if requestedAddon ~= handle.addonName then return nil end
    return handle.map[key]
  end

  _G.C_AddOns = _G.C_AddOns or {}
  _G.C_AddOns.GetAddOnMetadata = getAddOnMetadata
  _G.GetAddOnMetadata = getAddOnMetadata

  handle.get = getAddOnMetadata
  return handle
end

--- Parse and install in one step.
---@return table handle
---@return table header
function emulator.load(path, addonName)
  local map, header = emulator.parse(path)
  local handle = emulator.install(addonName or "QuestieDB", map)
  handle.header = header
  return handle, header
end

--------------------------------------------------------------------------------------------
-- Native file selection (only the subset emitted by QuestieDB)
--------------------------------------------------------------------------------------------

---@alias EmulatorGameType "vanilla"|"tbc"|"wrath"|"cata"|"mists"|"forever"

---@type table<string, boolean>
local gameTypes = { vanilla = true, tbc = true, wrath = true, cata = true, mists = true, forever = true }

---Parse and evaluate a file line; return its normalized path only when selected.
---Blank lines and comments (including metadata) return nil. XML remains ignored by this
---Lua-only loader. Source files use game-type conditions and Baked files use text locale.
---Unknown tokens are rejected, not modeled as a particular client's recognition set.
---@param line string
---@param gameType EmulatorGameType? Required for game-type conditions.
---@param textLocale? string Client locale, or "*" for verification and staging of all locale files.
---@return string? path Selected Lua file path.
function emulator.selectFile(line, gameType, textLocale)
  if gameType ~= nil and not gameTypes[gameType] then
    error("Unknown TOC game-type persona: " .. tostring(gameType), 0)
  end
  line = line:match("^%s*(.-)%s*$")
  if line == "" or line:sub(1, 1) == "#" then return nil end

  local path = line
  if line:find("[%[%]]") then
    local directive, tokens
    path, directive, tokens = line:match("^([^%[%]]-)%s+%[(%a+)%s+([^%[%]]+)%]$")
    if not path or path == "" then
      error("Unsupported or malformed TOC file condition: " .. line, 0)
    end
    if directive == "AllowLoadTextLocale" then
      -- Generation emits exactly one locale per file.
      if not tokens:match("^[a-z][a-z][A-Z][A-Z]$") then
        error("Malformed AllowLoadTextLocale token: " .. tokens, 0)
      end
      if not textLocale then error("Conditional TOC file requires an explicit text locale", 0) end
      if textLocale ~= "*" and textLocale ~= tokens then return nil end
      return (path:gsub("\\", "/"))
    end
    if directive ~= "AllowLoadGameType" and directive ~= "ExcludeLoadGameType" then
      error("Unsupported or malformed TOC file condition: " .. line, 0)
    end
    local selected = false
    -- Validate the entire list, even after a match, so unknown later tokens cannot hide.
    for token in (tokens .. ","):gmatch("(.-),") do
      token = token:match("^%s*(.-)%s*$")
      if not gameTypes[token] then
        error("Unknown or malformed " .. directive .. " token: " .. token, 0)
      end
      if token == gameType then selected = true end
    end
    if gameType == nil then
      error("Conditional TOC file requires an explicit game-type persona", 0)
    end
    if directive == "ExcludeLoadGameType" then selected = not selected end
    if not selected then return nil end
  end

  path = path:gsub("\\", "/")
  if path:find("%.xml$") then return nil end
  return path
end

--------------------------------------------------------------------------------------------
-- Addon bootstrap
--------------------------------------------------------------------------------------------

--- Execute the selected Lua files a Source or Baked TOC lists, in order.
--- This is what makes the offline harness exercise the *shipped* reader rather than a copy of
--- it: the same src/ files the client loads, loaded the same way.
---
--- `baseDir` resolves the listed files against another root — pointing it at an unpacked
--- release zip loads the runtime a user actually installs (with its static correction bodies
--- stripped by tools/distribution/strip-static.lua) instead of the working tree's copies.
---@param tocPath string
---@param addonName string?
---@param baseDir string? Root the TOC's file list resolves against; default the working dir
---@param gameType EmulatorGameType? Explicit native game-type persona.
---@param textLocale? string Uses GetLocale() by default. Offline sweeps pass "*" to exercise all shipped languages.
---@return table addonTable The addon namespace, i.e. LibQuestieDB
---@return table files Selected file paths, in execution order.
function emulator.loadAddon(tocPath, addonName, baseDir, gameType, textLocale)
  gameType = gameType or rawget(_G, "QUESTIEDB_EMULATOR_GAME_TYPE")
  textLocale = textLocale or (GetLocale and GetLocale())
  addonName = addonName or "QuestieDB"
  local addonTable = {}

  local file = assert(io.open(tocPath, "rb"), "Cannot open: " .. tostring(tocPath))
  local files = {}
  local lineNumber = 0
  -- Resolve the whole list before executing anything, and close the TOC on syntax errors.
  for line in file:lines() do
    lineNumber = lineNumber + 1
    local ok, path = pcall(emulator.selectFile, line, gameType, textLocale)
    if not ok then
      file:close()
      error(("%s:%d: %s"):format(tocPath, lineNumber, path), 0)
    end
    if path then files[#files + 1] = path end
  end
  file:close()

  for _, relativePath in ipairs(files) do
    -- --toc-dir may hold just the generated files. Never silently substitute
    -- the checkout's payload for a missing or deliberately corrupted test artifact.
    local root = baseDir
    if not root and relativePath:match("^src/baked/") then root = tocPath:match("^(.*)[/\\]") end
    local path = root and (root .. "/" .. relativePath) or relativePath
    local chunk, err = loadfile(path)
    if not chunk then
      error("Cannot load " .. path .. ": " .. tostring(err), 0)
    end
    local ok, execErr = pcall(chunk, addonName, addonTable)
    if not ok then
      error("Error loading " .. path .. ": " .. tostring(execErr), 0)
    end
  end

  return addonTable, files
end

return emulator
