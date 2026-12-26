-- Run the real generator in a disposable checkout. A forced error is portable
-- across Windows and POSIX, including test runners that can write read-only files.
local failure = table.remove(arg, 1)
local open = io.open
local rename = os.rename
local injected = false

---@param path string
---@param mode string?
io.open = function(path, mode)
  if path:match("/frFR%.lua$") then
    if failure == "write" and mode == "wb" then return nil, "injected write failure" end
    if failure == "read-only" and mode == "r+b" then return nil, "injected read-only file", 13 end
  end
  return open(path, mode)
end

---@param source string
---@param target string
os.rename = function(source, target)
  if failure == "rollback" and target == "src/baked/TBC/frFR.lua" then
    return nil, "injected persistent destination failure"
  end
  if not injected and target:sub(-#failure) == failure and not target:find(".out/", 1, true) then
    injected = true
    return nil, "injected rename failure"
  end
  return rename(source, target)
end

arg[0] = "generate.lua"
dofile(arg[0])
