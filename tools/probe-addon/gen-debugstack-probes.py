"""Generate the ZZSP* debugstack probe addons (docs/debugstack.md).

Usage: uv run python tools/probe-addon/gen-debugstack-probes.py <WoW>/_forever_/Interface/AddOns

Every addon is prefixed ZZSP so the set is easy to find and delete. Results land in the
ZZSP global (see ZZStackProbeLib/Lib.lua) and are read back through the dev bridge.
"""
import os
import sys

INTERFACE = "16001"
REL_PREFIX = "Interface/AddOns/"  # chunk names are relative to the WoW root

out = sys.argv[1]


def write(path, text):
    full = os.path.join(out, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w", newline="\n") as f:
        f.write(text)


def toc(name, files, deps="ZZStackProbeLib"):
    lines = [f"## Interface: {INTERFACE}", f"## Title: {name}", "## Notes: debugstack probe, safe to delete"]
    if deps:
        lines.append(f"## Dependencies: {deps}")
    return "\n".join(lines + files) + "\n"


# --------------------------------------------------------------------------------------
# The library: what QuestieDB is in this experiment
# --------------------------------------------------------------------------------------

LIB = r'''
local addonName = ...
ZZSP = { addonName = addonName, results = {}, order = {}, loaded = {} }

-- The PR's RequestingAddon scan, verbatim except for the library's own name.
local function prScan(stack)
  for name in stack:gmatch("[Aa][Dd][Dd][Oo][Nn][Ss][/\\]([^/\\]+)[/\\]") do
    if name ~= addonName and name:sub(1, 9) ~= "Blizzard_" then return name end
  end
  return ""
end
ZZSP.prScan = prScan

function ZZSP.Probe(label)
  local stack = debugstack(2, 6, 0)
  local entry = {
    stack = stack,
    pr = prScan(stack),
    loc = GetSourceLocation(),
    height = GetCallstackHeight(),
    errLevel3 = select(2, pcall(error, "e", 3)),
  }
  ZZSP.results[label] = entry
  ZZSP.order[#ZZSP.order + 1] = label
  return entry
end

-- A shared helper that calls back into another addon's function, like a callback library
-- living in one addon's Libs folder and serving every addon (LibStub picks one copy).
function ZZSP.RunCallback(fn)
  local result = fn()
  return result
end
'''

EXCLUDED = r'''
-- Untainted, file-loaded test of AddSourceLocationExclude: once this file is excluded,
-- does GetSourceLocation called from here report our caller instead?
AddSourceLocationExclude("ZZSPExcluded.lua")

function ZZSP.WhereExcluded()
  return GetSourceLocation()
end

function ZZSP.WhereExcludedNested()
  local location = ZZSP.WhereExcluded()
  return location
end

function ZZSP.FrameLocationExcluded()
  local frame = CreateFrame("Frame")
  return frame:GetSourceLocation()
end
'''

NOT_EXCLUDED = r'''
function ZZSP.WhereNotExcluded()
  return GetSourceLocation()
end
'''

write("ZZStackProbeLib/ZZStackProbeLib.toc", toc("ZZStackProbeLib", ["Lib.lua", "ZZSPExcluded.lua", "NotExcluded.lua"], deps=None))
write("ZZStackProbeLib/Lib.lua", LIB)
write("ZZStackProbeLib/ZZSPExcluded.lua", EXCLUDED)
write("ZZStackProbeLib/NotExcluded.lua", NOT_EXCLUDED)

# --------------------------------------------------------------------------------------
# ZZSPShort: one short path, every calling convention
# --------------------------------------------------------------------------------------

SHORT = r'''
local addonName = ...
ZZSP.loaded[addonName] = true

ZZSP.Probe("short:load")
pcall(ZZSP.Probe, "short:pcall-direct")
pcall(function() ZZSP.Probe("short:pcall-anon") end)
local function tail() return ZZSP.Probe("short:tail") end
tail()
local function helper() local e = ZZSP.Probe("short:helper") return e end
helper()
xpcall(function() ZZSP.Probe("short:xpcall") end, geterrorhandler())
securecallfunction(ZZSP.Probe, "short:securecallfunction")
coroutine.wrap(function() ZZSP.Probe("short:coroutine") end)()
loadstring("ZZSP.Probe('short:loadstring-unnamed')")()
loadstring("ZZSP.Probe('short:loadstring-named')", "ZZSPShort custom chunk")()
loadstring("-- texture Interface\\AddOns\\FakeAddonInComment\\x.blp\nZZSP.Probe('short:loadstring-mentions-path')")()
loadstring("ZZSP.Probe('short:loadstring-at-name')", "@Interface/AddOns/SpoofedAddon/file.lua")()

ZZSP.results["short:sourceloc"] = {
  excluded = ZZSP.WhereExcluded(),
  excludedNested = ZZSP.WhereExcludedNested(),
  notExcluded = ZZSP.WhereNotExcluded(),
  frameExcluded = ZZSP.FrameLocationExcluded(),
  frameHere = CreateFrame("Frame"):GetSourceLocation(),
}

C_Timer.After(0, function() ZZSP.Probe("short:timer") end)
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event) ZZSP.Probe("short:" .. event) end)
'''

write("ZZSPShort/ZZSPShort.toc", toc("ZZSPShort", ["Main.lua"]))
write("ZZSPShort/Main.lua", SHORT)

# --------------------------------------------------------------------------------------
# ZZSPDeep: chunk names of growing length, forward and back slashes
# --------------------------------------------------------------------------------------

def deep_file(label):
    return f'''
ZZSP.loaded["{label}"] = true
ZZSP.Probe("{label}:load")
ZZSP.RunCallback(function() local e = ZZSP.Probe("{label}:viaCallbackLib") return e end)
ZZSP.results["{label}:extra"] = {{
  err1 = select(2, pcall(error, "boom", 1)),
  loc = GetSourceLocation(),
  excluded = ZZSP.WhereExcluded(),
  stackFull = debugstack(1, 1, 0),
}}
'''


def deep_path(addon, total_len, sep, tag):
    """A file path below the addon whose chunk name (relative to the WoW root) is total_len long."""
    head = f"{REL_PREFIX}{addon}/"
    name = f"{tag}.lua"
    budget = total_len - len(head) - len(name)
    parts = []
    while budget > 41:  # whole 40-character directories, each with its slash
        prefix = f"d{len(parts)}"
        parts.append(prefix + "x" * (40 - len(prefix)))
        budget -= 41
    name = "x" * budget + name  # the remainder pads the file name
    rel = "/".join(parts + [name])
    assert len(head) + len(rel) == total_len, (total_len, len(head) + len(rel))
    toc_line = rel.replace("/", sep)
    return rel, toc_line


deep_lines = []
for total in [60, 61, 80, 100, 150, 200, 222, 223, 240, 260, 300]:
    tag = f"L{total}"
    rel, line = deep_path("ZZSPDeep", total, "/", tag)
    write(f"ZZSPDeep/{rel}", deep_file(f"deep:{tag}"))
    deep_lines.append(line)
for total in [80, 150]:
    tag = f"B{total}"
    rel, line = deep_path("ZZSPDeep", total, "\\", tag)
    write(f"ZZSPDeep/{rel}", deep_file(f"deep:{tag}"))
    deep_lines.append(line)
write("ZZSPDeep/ZZSPDeep.toc", toc("ZZSPDeep", deep_lines))

# --------------------------------------------------------------------------------------
# Long addon folder names
# --------------------------------------------------------------------------------------

for length in [60, 120]:
    name = "ZZSPLong" + "n" * (length - len("ZZSPLong"))
    write(f"{name}/{name}.toc", toc(name, ["Main.lua"]))
    write(f"{name}/Main.lua", f'ZZSP.loaded["long:{length}"] = true\nZZSP.Probe("long:{length}:load")\n')

# --------------------------------------------------------------------------------------
# XML-loaded code
# --------------------------------------------------------------------------------------

write("ZZSPXml/ZZSPXml.toc", toc("ZZSPXml", ["ZZSPXml.xml"]))
write("ZZSPXml/ZZSPXml.xml", '''<Ui xmlns="http://www.blizzard.com/wow/ui/">
  <Script file="Code\\Inner.lua"/>
  <Frame name="ZZSPXmlInline">
    <Scripts>
      <OnLoad>
        ZZSP.Probe("xml:inline-onload")
      </OnLoad>
    </Scripts>
  </Frame>
  <Frame name="ZZSPXmlFunction">
    <Scripts>
      <OnLoad function="ZZSPXml_OnLoad"/>
    </Scripts>
  </Frame>
</Ui>
''')
write("ZZSPXml/Code/Inner.lua", 'ZZSP.loaded["xml"] = true\nZZSP.Probe("xml:script-file")\nfunction ZZSPXml_OnLoad(self) ZZSP.Probe("xml:onload-function") end\n')

# --------------------------------------------------------------------------------------
# End to end against the real QuestieDB on this branch
# --------------------------------------------------------------------------------------

QDB = r'''
local addonName = ...
ZZSP.loaded["qdb:" .. addonName] = true
-- Read the global the way a contract-5 consumer does, from a deeply nested file.
local Quest = LibQuestieDB.Quest
ZZSP.results["qdb:" .. addonName] = {
  questType = type(Quest),
  require5 = { LibQuestieDB.RequireContract(5) },
}
'''
rel, line = deep_path("ZZSPQDBDeep", 222, "/", "ReadsGlobal")  # the longest path this install loads
write(f"ZZSPQDBDeep/{rel}", QDB)
write("ZZSPQDBDeep/ZZSPQDBDeep.toc", toc("ZZSPQDBDeep", [line], deps="QuestieDB, ZZStackProbeLib"))

# An inline XML handler: its chunk name is "*ZZSPQDBXml.xml:<line>_OnLoad", no addon folder.
write("ZZSPQDBXml/ZZSPQDBXml.toc", toc("ZZSPQDBXml", ["ZZSPQDBXml.xml"], deps="QuestieDB, ZZStackProbeLib"))
write("ZZSPQDBXml/ZZSPQDBXml.xml", '''<Ui xmlns="http://www.blizzard.com/wow/ui/">
  <Frame name="ZZSPQDBXmlFrame">
    <Scripts>
      <OnLoad>
        ZZSP.results["qdb:xml"] = { questType = type(LibQuestieDB.Quest) }
      </OnLoad>
    </Scripts>
  </Frame>
</Ui>
''')

# A loadstring chunk is named by its own source text, which here mentions another addon's path.
write("ZZSPQDBLoadstring/ZZSPQDBLoadstring.toc", toc("ZZSPQDBLoadstring", ["Main.lua"], deps="QuestieDB, ZZStackProbeLib"))
write("ZZSPQDBLoadstring/Main.lua", '''
local code = "-- icon Interface\\\\AddOns\\\\SomeOtherAddon\\\\icon.blp\\nZZSP.results['qdb:loadstring'] = { questType = type(LibQuestieDB.Quest) }"
loadstring(code)()
''')

# --------------------------------------------------------------------------------------
# QuestieDB's own RequestingAddon, called from real files in every calling convention.
# Each result sits next to the answer it should give.
# --------------------------------------------------------------------------------------

WALK = r'''
local addonName = ...
local who = GetLibQuestieDB(6, addonName).deprecation.RequestingAddon
ZZSPWalk_Who = who
local r = {}
ZZSP.results["walk"] = r
local function expect(label, expected, actual) r[label] = { expected = expected, actual = actual } end

expect("direct", addonName, who())
expect("pcall", addonName, select(2, pcall(who)))
expect("xpcall", addonName, select(2, xpcall(who, geterrorhandler())))
expect("securecallfunction", addonName, securecallfunction(who))
local function helper() local name = who() return name end
expect("helper", addonName, helper())
local function tailCaller() return who() end
expect("tail call", addonName, tailCaller())
expect("coroutine", addonName, coroutine.wrap(function() local name = who() return name end)())
-- A tail call at the bottom of a coroutine leaves no caller on its stack.
expect("coroutine tail call", "", coroutine.wrap(function() return who() end)())
expect("loadstring", "", loadstring("local who = ... local name = who() return name")(who))
expect("loadstring mentioning a path", "",
  loadstring("-- Interface\\AddOns\\MentionedAddon\\x.blp\nlocal who = ... local name = who() return name")(who))
expect("callback run by another addon", addonName, ZZSP.RunCallback(function() local name = who() return name end))
-- Handing QuestieDB's function to another addon's library makes that library the caller.
expect("called by another addon's library", "ZZStackProbeLib", ZZSP.RunCallback(who))
C_Timer.After(0, function() local name = who() expect("timer", addonName, name) end)
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function() local name = who() expect("PLAYER_LOGIN", addonName, name) end)
'''

WALK_DEEP = 'local name = ZZSPWalk_Who()\nZZSP.results["walk"]["222-character path"] = { expected = "ZZSPWalk", actual = name }\n'

WALK_XML = '''<Ui xmlns="http://www.blizzard.com/wow/ui/">
  <Script>
    local name = ZZSPWalk_Who()
    ZZSP.results["walk"]["XML Script block"] = { expected = "ZZSPWalk", actual = name }
  </Script>
  <Frame name="ZZSPWalkInline">
    <Scripts>
      <OnLoad>
        local name = ZZSPWalk_Who()
        ZZSP.results["walk"]["XML inline OnLoad"] = { expected = "", actual = name }
      </OnLoad>
    </Scripts>
  </Frame>
</Ui>
'''

walk_rel, walk_line = deep_path("ZZSPWalk", 222, "/", "Deep")
write("ZZSPWalk/Main.lua", WALK)
write(f"ZZSPWalk/{walk_rel}", WALK_DEEP)
write("ZZSPWalk/Walk.xml", WALK_XML)
write("ZZSPWalk/ZZSPWalk.toc", toc("ZZSPWalk", ["Main.lua", walk_line, "Walk.xml"], deps="QuestieDB, ZZStackProbeLib"))

print("generated into", out)
