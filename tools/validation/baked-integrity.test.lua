-- Two valid ID lists of equal length can assign different positions to the same ID.
-- Exercise the emitted files through both the client and the offline preflight.
---@param check fun(condition: boolean, message: string)
---@param equal fun(actual: any, expected: any, message: string)
return function(check, equal)
  local config = dofile("src/config.lua")
  local artifact = dofile("generator/artifact.lua")
  local fixture = dofile("tools/validation/storage-fixture.lua")
  local files = dofile("tools/validation/test-files.lua")
  local lib = dofile("generator/lib.lua")
  local root = files.temporaryDirectory()
  local ok, err = pcall(function()
    local path = root .. "/Forever.lua"
    local german = config.localePath(path, "deDE")
    -- Identical column values in both builds. Only the order of the IDs matters.
    local previous = fixture.write(path, { Item = { [2] = { "A" }, [3] = { "B" } } }, {
      Item = { [2] = { { "Zwei" } }, [3] = { { "Drei" } } },
    }, "Forever")
    local oldLanguage = lib.readAll(german)
    local rows = { Item = { [1] = { "A" }, [2] = { "B" } } }
    local translations = { Item = { [1] = { { "Zwei" } }, [2] = { { "Drei" } } } }
    local current = fixture.write(path, rows, translations, "Forever")
    equal(current.locales.deDE.Item, previous.locales.deDE.Item, "both language columns have the same encoded values")
    check(current.buildId ~= previous.buildId, "different ordered IDs require a new build ID")
    equal(fixture.build(rows, translations, "Forever").buildId, current.buildId, "build ID is deterministic")
    check(fixture.build(rows, translations, "Vanilla").buildId ~= current.buildId, "flavor participates in build ID")
    translations.Item[1][1][1] = "Eins"
    check(fixture.build(rows, translations, "Forever").buildId ~= current.buildId,
      "translation-only edits also produce a new build ID")

    local db = fixture.namespace()
    assert(loadfile(path))(config.addonName, db)
    local good = assert(loadfile(german))
    local wrongToc = pcall(artifact.readPayload, path, "Forever", previous.buildId)
    check(not wrongToc, "a stale selector cannot select the new entity data")
    lib.writeAll(german, oldLanguage)
    local accepted, failure = pcall(artifact.readPayload, path, "Forever", current.buildId)
    check(not accepted and tostring(failure):find("deDE", 1, true) ~= nil, "preflight rejects a shifted column")
    local attached, reason = pcall(assert(loadfile(german)), config.addonName, db)
    check(not attached and tostring(reason):find("deDE", 1, true) ~= nil, "the client rejects a shifted column")
    equal(next(db.bakedData.locales), nil, "a rejected file installs no translations")
    good(config.addonName, db)
    equal(db.bakedData.locales.deDE.Item, current.locales.deDE.Item, "the matching file attaches normally")
    check(not pcall(good, config.addonName, db), "a second file cannot replace an attached locale")

    -- A pre-v3 file could assign directly, bypassing attachLocale.
    db.bakedData.locales.deDE.buildId = nil
    check(not pcall(db.Meta.codec.validatePayload, db.bakedData, config, "Forever", current.buildId),
      "an unmarked language cannot enter the reader")
  end)
  files.removeTree(root)
  assert(ok, err)
end
