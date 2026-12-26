-- A flavor has fixed filenames so the client can reuse a previous TOC. Keep that
-- selector out of the way until every file it can load belongs to the same build.
local config = dofile("src/config.lua")
local lib = dofile("generator/lib.lua")
local payload = dofile("generator/payload.lua")
local artifact = dofile("generator/artifact.lua")
local publish = {}

---@class BuildFile
---@field path string Addon-relative destination.
---@field staged string? Absent when retiring a previous language file.
---@field backup string
---@field exists? boolean
---@field saved? boolean
---@field installed? boolean

---Reserve a private directory per flavor. A previous interrupted run may still
---hold the only good copy of the user's build, so never reuse that directory.
---@param stage string
local function reserve(stage)
  lib.mkdirp(".out")
  local status = lib.execute("mkdir " .. lib.shellQuote(lib.isWindows and stage:gsub("/", "\\") or stage, false))
  assert(status == true or status == 0, "Cannot reserve " .. stage .. ". Check for another generator or saved files.")
end

---@param stage string
local function cleanup(stage)
  local quoted = lib.shellQuote(lib.isWindows and stage:gsub("/", "\\") or stage, false)
  local status = lib.execute((lib.isWindows and "rmdir /s /q " or "rm -rf -- ") .. quoted)
  if status ~= true and status ~= 0 then io.stderr:write("Could not remove staging directory ", stage, "\n") end
end

---Check every existing destination before moving the selector. On POSIX a rename
---can replace a read-only file even when the file itself cannot be opened for writing.
---@param files BuildFile[]
local function preflight(files)
  for _, file in ipairs(files) do
    local handle, reason, code = io.open(file.path, "r+b")
    if handle then
      assert(handle:close())
      file.exists = true
    elseif code ~= 2 then -- ENOENT on the supported Lua 5.1 platforms.
      error(reason, 0)
    end
  end
end

---@param file BuildFile
local function install(file)
  if file.staged then
    assert(os.rename(file.staged, file.path))
    file.installed = true
  end
end

---@param files BuildFile[] Selector first, then the payload files.
local function replace(files)
  for _, file in ipairs(files) do
    if file.exists then
      assert(os.rename(file.path, file.backup))
      file.saved = true
    end
  end
  for i = 2, #files do install(files[i]) end
  install(files[1])
end

---Restore the selector last, and only if every data file is back in place.
---@param files BuildFile[]
---@return string? failure
local function restore(files)
  local failure
  for i = #files, 1, -1 do
    if i == 1 and failure then break end
    local file = files[i]
    local ok, reason = true, nil
    if file.installed then ok, reason = os.remove(file.path) end
    if ok and file.saved then ok, reason = os.rename(file.backup, file.path) end
    if not ok then failure = failure or reason end
  end
  return failure
end

---Write and read back a complete flavor before replacing any live files.
---@param flavor table
---@param data BakedPayload
---@param text string Generated TOC.
---@return integer bytes Total bytes including the selector.
function publish.flavor(flavor, data, text)
  local stage = ".out/generate-" .. flavor.name
  local path = config.payloadPath(flavor)
  local selector = config.tocPath(flavor)
  local files = {}
  ---@param relative string
  ---@param wanted boolean
  local function add(relative, wanted)
    files[#files + 1] = {
      path = relative, staged = wanted and (stage .. "/" .. relative) or nil,
      backup = stage .. "/previous/" .. relative,
    }
  end
  add(selector, true)
  add(path, true)
  for _, locale in ipairs(config.locales) do add(config.localePath(path, locale), data.localized) end

  reserve(stage)
  local ok, result = pcall(function()
    local bytes = payload.write(stage .. "/" .. path, data)
    lib.writeAll(stage .. "/" .. selector, text)
    local staged = artifact.read(flavor, stage)
    assert(lib.deepEqual(data, staged), "Staged payload differs from " .. flavor.name .. " generation")
    assert(lib.readAll(stage .. "/" .. selector) == text, "Staged TOC differs from " .. selector)
    lib.mkdirp(stage .. "/previous/" .. config.localeDirectory(path))
    lib.mkdirp(data.localized and config.localeDirectory(path) or "src/baked")
    preflight(files)
    replace(files)
    return bytes + #text
  end)
  if not ok then
    local failure = restore(files)
    if failure then
      error(("%s\nRollback failed: %s. Saved files remain in %s."):format(result, failure, stage), 0)
    end
  end
  cleanup(stage)
  if not ok then error(result, 0) end
  return result
end

return publish
