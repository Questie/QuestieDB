-- generator/lib.lua
--
-- Offline utilities shared by generate.lua, verify.lua, test.lua and the validators.
-- Pure Lua 5.1. No C dependencies — in particular no `lfs`; inputs are enumerated in
-- src/config.lua rather than discovered by scanning directories.

-- Everything offline relies on 5.1 semantics (setfenv, loadstring, unpack). LuaJIT reports
-- "Lua 5.1" and works. Fail here, with the fix, rather than somewhere deep in a generator.
if _VERSION ~= "Lua 5.1" then
  error("QuestieDB tooling needs Lua 5.1 or LuaJIT; this interpreter is " .. tostring(_VERSION) ..
    ". See README.md, 'Working on corrections', for install commands.", 0)
end

local lib = {}

local floor = math.floor
local rep, format = string.rep, string.format
local concat = table.concat

--------------------------------------------------------------------------------------------
-- File helpers
--------------------------------------------------------------------------------------------

function lib.fileExists(path)
  local f = io.open(path, "rb")
  if f then f:close(); return true end
  return false
end

function lib.readAll(path)
  local f = assert(io.open(path, "rb"), "Cannot open: " .. tostring(path))
  local content = f:read("*a")
  f:close()
  return content
end

---Returns a file's byte size without materializing its contents.
---@param path string File to measure.
---@return integer bytes
function lib.fileSize(path)
  local f = assert(io.open(path, "rb"), "Cannot open: " .. tostring(path))
  local size = assert(f:seek("end"))
  f:close()
  return size
end

function lib.writeAll(path, content)
  local f = assert(io.open(path, "wb"))
  local ok, err = f:write(content)
  local closed, reason = f:close()
  assert(ok, err)
  assert(closed, reason)
end

function lib.copyFile(src, dst)
  lib.writeAll(dst, lib.readAll(src))
end

lib.isWindows = package.config:sub(1, 1) == "\\"
lib.nullDevice = lib.isWindows and "NUL" or "/dev/null"

---Nested checks should use the same interpreter as the parent script, including
---direct invocations of the bundled Lua on a machine without lua5.1 on PATH.
---@return string
function lib.luaExecutable()
  local override = os.getenv("LUA")
  if override and override ~= "" then return override end

  -- Interpreter options precede the script at negative indices in Lua 5.1.
  local index = 0
  while arg and arg[index - 1] do index = index - 1 end
  local exe = index < 0 and arg[index] or nil
  -- WSL may pass only the basename when it launches a Windows executable.
  if lib.isWindows and exe == "lua.exe" and lib.fileExists("tools/lua-binary/lua.exe") then
    return "tools\\lua-binary\\lua.exe"
  end
  return exe or "lua5.1"
end

---Quote a shell argument for direct Lua tooling. Python orchestration uses argument lists.
---@param value string
---@param nativeArgument boolean? False for cmd builtins rather than native executable argv.
---@return string quoted
function lib.shellQuote(value, nativeArgument)
  if lib.isWindows then
    -- cmd expands these even inside quotes. Reject rather than reinterpret a caller's path.
    assert(not value:find('[%%!"\r\n]'), "cmd.exe argument contains an unsupported quote, newline, % or !")
    -- Native argument parsers consume backslash-quote pairs; preserve a trailing separator.
    if nativeArgument ~= false then value = value:gsub("(\\+)$", "%1%1") end
    return '"' .. value .. '"'
  end
  return "'" .. value:gsub("'", "'\\''") .. "'"
end

---cmd.exe needs outer quotes when the executable itself is quoted.
---@param command string
---@return string commandLine
local function commandLine(command)
  return lib.isWindows and command:sub(1, 1) == '"' and ('"' .. command .. '"') or command
end

---@param command string
---@return number|boolean? status
---@return string? kind
---@return number? code
function lib.execute(command)
  return os.execute(commandLine(command))
end

---@param command string
---@return file*? pipe
function lib.popen(command)
  return io.popen(commandLine(command), "r")
end

---Create directories with the platform's native command, without LuaFileSystem.
---@param path string
---@return nil
function lib.mkdirp(path)
  if path == "" or path == "." then return end
  local quoted = lib.shellQuote(lib.isWindows and path:gsub("/", "\\") or path, false)
  local command = lib.isWindows and ("if not exist " .. quoted .. " mkdir " .. quoted)
    or ("mkdir -p " .. quoted)
  local ok = lib.execute(command)
  assert(ok == 0 or ok == true, "Cannot create directory: " .. path)
end

---Print a script's leading comment block, which is also its usage text, then exit. One
---source of truth: the header contributors already read in the editor. A `-- ##` heading
---ends the usage part, so design notes below it stay in the file but out of `--help`.
---@param scriptPath string `arg[0]` of the running script
---@return nil
function lib.printUsage(scriptPath)
  local file = assert(io.open(scriptPath, "rb"), "Cannot read usage from " .. tostring(scriptPath))
  for line in file:lines() do
    line = line:gsub("\r$", "")
    if line:sub(1, 5) == "-- ##" then
      break
    elseif line:sub(1, 2) == "--" then
      print((line:gsub("^%-%-%s?", "")))
    elseif line:sub(1, 2) ~= "#!" then
      break
    end
  end
  file:close()
  os.exit(0)
end

--------------------------------------------------------------------------------------------
-- Build provenance
--------------------------------------------------------------------------------------------

---@param str string
---@return string trimmed
local function trim(str)
  return (str:gsub("^%s+", ""):gsub("%s+$", ""))
end

--- `git rev-parse HEAD`, or forty zeros when git is unavailable. With `dir`, the commit of
--- that checkout instead.
--- See docs/storage-format.md, "Build metadata".
---@param dir string? Git checkout, defaulting to the current directory.
---@return string commit
function lib.gitCommit(dir)
  local cmd = dir and ("git -C " .. lib.shellQuote(dir) .. " rev-parse HEAD") or "git rev-parse HEAD"
  local pipe = lib.popen(cmd .. " 2>" .. lib.nullDevice)
  if pipe then
    local output = trim(pipe:read("*a") or "")
    pipe:close()
    if output:match("^[0-9a-fA-F]+$") and #output == 40 then return output end
  end
  return rep("0", 40)
end

--- SOURCE_DATE_EPOCH is honoured so a release build can be byte-reproducible.
function lib.buildTime()
  local epoch = os.getenv("SOURCE_DATE_EPOCH")
  if epoch and tonumber(epoch) then
    return os.date("!%Y-%m-%dT%H:%M:%SZ", tonumber(epoch))
  end
  return os.date("!%Y-%m-%dT%H:%M:%SZ")
end

--------------------------------------------------------------------------------------------
-- Comparison and display
--------------------------------------------------------------------------------------------

--- Deep structural equality. Treats nil and absent identically, which is what the storage
--- format's nil semantics require.
function lib.deepEqual(a, b)
  if a == b then return true end
  if type(a) ~= type(b) then return false end
  if type(a) ~= "table" then return false end
  for k, v in pairs(a) do
    if not lib.deepEqual(v, b[k]) then return false end
  end
  for k in pairs(b) do
    if a[k] == nil then return false end
  end
  return true
end

--- Human-readable rendering for mismatch reports. Not a storage encoder.
function lib.show(v, depth)
  depth = depth or 0
  if v == nil then return "nil" end
  local t = type(v)
  if t == "string" then return format("%q", v) end
  if t ~= "table" then return tostring(v) end
  if depth > 6 then return "{...}" end

  local maxIndex = 0
  for k in pairs(v) do
    if type(k) == "number" and k > 0 and k == floor(k) and k > maxIndex then maxIndex = k end
  end

  local parts = {}
  for i = 1, maxIndex do
    parts[#parts + 1] = lib.show(v[i], depth + 1)
  end
  local extra = {}
  for k in pairs(v) do
    if not (type(k) == "number" and k > 0 and k <= maxIndex and k == floor(k)) then
      extra[#extra + 1] = k
    end
  end
  table.sort(extra, function(x, y) return tostring(x) < tostring(y) end)
  for _, k in ipairs(extra) do
    parts[#parts + 1] = "[" .. lib.show(k, depth + 1) .. "]=" .. lib.show(v[k], depth + 1)
  end
  return "{" .. concat(parts, ",") .. "}"
end

--------------------------------------------------------------------------------------------
-- Misc
--------------------------------------------------------------------------------------------

--- Numerically sorted list of a table's integer keys.
function lib.sortedIds(tbl)
  local ids = {}
  for id in pairs(tbl) do
    if type(id) == "number" then ids[#ids + 1] = id end
  end
  table.sort(ids)
  return ids
end

function lib.count(tbl)
  local n = 0
  for _ in pairs(tbl) do n = n + 1 end
  return n
end

return lib
