-- TOCs select files and carry small addon headers. The PTR metadata limits apply
-- to directive lines. A long Source file list does not consume that budget.
local toc = {}

---Check generated text before replacing a selector, or inspect a TOC already on disk.
---Count complete directive lines, including localized variants and their line endings.
---@param path string Used in errors.
---@param text string
---@return table<string, string> custom X- headers for GetAddOnMetadata.
---@return table<string, string> headers All directives.
---@return string[] files Ordered file lines, retaining conditions and normalizing separators.
function toc.parse(path, text)
  local custom, headers, files, seen = {}, {}, {}, {}
  local lineNumber, count, bytes = 0, 0, 0

  ---@param message string
  local function invalid(message)
    error(("%s:%d %s"):format(path, lineNumber, message), 0)
  end

  for raw in text:gmatch("[^\n]*\n?") do
    if raw == "" then break end
    lineNumber = lineNumber + 1
    local line = raw:gsub("\r?\n$", "")
    if #line > 1023 then invalid("TOC line exceeds 1023 bytes") end
    if line:sub(1, 2) == "##" then
      local key, value = line:match("^##%s*([^:]-)%s*:%s*(.-)%s*$")
      if not key or key == "" then invalid("malformed metadata directive") end
      count, bytes = count + 1, bytes + #raw
      if count > 64 then invalid("TOC metadata exceeds 64 variables") end
      if bytes > 16384 then invalid("TOC metadata exceeds 16 KiB") end
      if seen[key:lower()] then invalid("duplicate metadata key " .. key) end
      seen[key:lower()] = true
      headers[key] = value
      if key:sub(1, 2) == "X-" then custom[key] = value end
    elseif line:sub(1, 1) ~= "#" and line:find("%S") then
      files[#files + 1] = line:gsub("\\", "/")
    end
  end
  return custom, headers, files
end

---@param path string
function toc.read(path)
  local file = assert(io.open(path, "rb"))
  local text = assert(file:read("*a"))
  file:close()
  return toc.parse(path, text)
end

---Return the ordered file list with conditions intact and normalized separators.
---@param path string
---@return string[]
function toc.files(path)
  local _, _, files = toc.read(path)
  return files
end

return toc
