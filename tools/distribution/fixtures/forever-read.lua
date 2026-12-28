-- Read the real staged runtime through the Forever TOC.
local stage, filename = assert(arg[1]), assert(arg[2])
local client = dofile("emulator/client.lua")
local metadata = dofile("emulator/metadata.lua")
local locale = assert(arg[3])
client.install({ locale = locale })
metadata.load(stage .. "/" .. filename, "QuestieDB")
local db, files = metadata.loadAddon(stage .. "/" .. filename, "QuestieDB", stage, "forever")
assert(db.flavor.name == "Forever")
local expected = locale == "enUS" and "Sharptalon's Claw" or "Quest 2 in " .. locale
assert(QuestDB.name(2) == expected, "wrong packaged translation for " .. locale)
local languages = 0
local ownedProviders = 0
for _, path in ipairs(files) do
  assert(not path:find("%["), "Baked paths must already be resolved")
  assert(not path:find("src/corrections/Era/", 1, true), "Era provider leaked into Forever")
  if path:find("src/baked/Forever/", 1, true) then
    assert(path == "src/baked/Forever/" .. locale .. ".lua", "loaded another language")
    languages = languages + 1
  end
  if path:find("src/corrections/Forever/", 1, true) then ownedProviders = ownedProviders + 1 end
end
assert(languages == (locale == "enUS" and 0 or 1), "unexpected number of language files")
assert(ownedProviders == 9, "Forever must load four legacy, four authored and one trace Dynamic provider")
