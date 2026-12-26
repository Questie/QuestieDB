#!/usr/bin/env lua
-- equivalence.lua
--
-- Proof that what a contributor sees in Source mode is exactly what ships in Baked mode.
--
-- Load both modes in one process and compare every entity and field through each public
-- read form.
--
--   * `Get` and `GetRaw`, by field index for every id, and by field name on a deterministic
--     id sample (the two spellings share a lookup, so the sample guards the mapping while the
--     index sweep guards the values).
--   * `GetProvenance` — a Dynamic Correction must be attributed identically in both modes.
--   * Unknown and invalid ids: nil everywhere, `Exists` false, `GetAll` nil, and no read form
--     may raise (ADR 0003 D6).
--   * Fresh-per-read value ownership: two reads return distinct tables with equal content,
--     and mutating one never reaches the next (ADR 0003 D10).
--   * Composed enumeration: an entity added by a runtime Dynamic Correction is readable,
--     enumerable and existing in both modes, and withdrawal removes all three (ADR 0003 D7).
--   * The Name index: `IdsByName` answers identically for every name either mode reads, so
--     the reverse of `name` is proven alongside `name` itself (ADR 0008).
--   * Baked localization shape: every locale block preserves each localized field's type,
--     including list-valued fields (ADR 0003 D3). Cross-mode comparisons run under enUS.
--   * A season pass for Classic: with Season of Discovery active in both modes, the SoD
--     Dynamic sets must register and compose identically (ADR 0003 D9).
--
-- The gate then proves it can fail: one scalar in a valid Baked CBOR row is deliberately
-- mutated, and the affected Get, GetRaw, and Name-index results must all diverge exactly as
-- expected. Equivalence that cannot fail is not a gate.
--
-- Usage:
--   lua equivalence.lua                     every generated flavor
--   lua equivalence.lua Vanilla
--   lua equivalence.lua --sample=2000       a representative subset per entity type
--   lua equivalence.lua --toc-dir=.out/x    test generated files with checkout runtime
--   lua equivalence.lua --baked-root=DIR    test an entire extracted addon including its TOCs
--   lua equivalence.lua --no-self-proof     skip the sensitivity check (negative controls)
--
-- Exits non-zero on any divergence.

local config = dofile("src/config.lua")
local lib = dofile("generator/lib.lua")
local selection = dofile("generator/selection.lua")
local artifact = dofile("generator/artifact.lua")
local cbor = dofile("generator/cbor.lua")
local emulator = dofile("emulator/metadata.lua")
local freezeLib = dofile("emulator/freeze.lua")
local client = dofile("emulator/client.lua")

local MAX_REPORTED = 12

--------------------------------------------------------------------------------------------
-- Arguments
--------------------------------------------------------------------------------------------

---@param argv string[]
local function parseArgs(argv)
  local opts = { flavors = {}, types = nil, sample = nil, quiet = false,
                 selfProof = true }
  for _, value in ipairs(argv or {}) do
    local key, val = value:match("^%-%-([%w%-]+)=(.*)$")
    if value == "--help" or value == "-h" then
      lib.printUsage(arg[0])
    elseif key == "types" then
      opts.types = selection.types(val)
    elseif key == "sample" then
      opts.sample = selection.sampleSize(val)
    elseif key == "toc-dir" then
      opts.tocDir = val
    elseif key == "baked-root" then
      opts.bakedRoot = val
    elseif value == "--freeze" then
      opts.freeze = true
    elseif value == "--no-self-proof" then
      opts.selfProof = false
    elseif value == "--quiet" then
      opts.quiet = true
    elseif value:sub(1, 2) == "--" then
      error("Unknown option: " .. value, 0)
    else
      opts.flavors[#opts.flavors + 1] = value
    end
  end
  opts.tocDir = opts.tocDir or opts.bakedRoot or "."
  return opts
end

local opts = parseArgs(arg)
local entityNames = {}
for _, entityType in ipairs(config.entityTypes) do
  if not opts.types or opts.types[entityType.name] then
    entityNames[#entityNames + 1] = entityType.name
  end
end

local function say(...)
  if not opts.quiet then print(...) end
end

--------------------------------------------------------------------------------------------
-- Divergence classification
--------------------------------------------------------------------------------------------

---Nil versus empty table is a high-risk semantic divergence, so classify it explicitly.
local function classify(sourceValue, bakedValue)
  local function isEmptyTable(v) return type(v) == "table" and next(v) == nil end
  if (sourceValue == nil and isEmptyTable(bakedValue)) or
     (bakedValue == nil and isEmptyTable(sourceValue)) then
    return "NIL-VS-EMPTY-TABLE"
  end
  if type(sourceValue) ~= type(bakedValue) then return "TYPE" end
  if type(sourceValue) == "number" then return "NUMBER" end
  if type(sourceValue) == "string" then return "STRING" end
  return "VALUE"
end

--------------------------------------------------------------------------------------------
-- Reporting
--------------------------------------------------------------------------------------------

local function diverge(report, kind, format, ...)
  report.byKind[kind] = (report.byKind[kind] or 0) + 1
  report.errors = report.errors + 1
  if report.silent then return end
  if report.errors <= MAX_REPORTED then
    io.write("  DIVERGENCE ", format:format(...), "\n")
  elseif report.errors == MAX_REPORTED + 1 then
    io.write("  ... further divergences suppressed\n")
  end
end

local function compareValues(report, kindPrefix, sourceValue, bakedValue, format, ...)
  if lib.deepEqual(sourceValue, bakedValue) then return true end
  local kind = classify(sourceValue, bakedValue)
  local where = format:format(...)
  diverge(report, kindPrefix .. kind, "[%s] %s\n    source: %s\n    baked:  %s",
    kind, where, lib.show(sourceValue):sub(1, 160), lib.show(bakedValue):sub(1, 160))
  return false
end

--------------------------------------------------------------------------------------------
-- Loading both modes
--------------------------------------------------------------------------------------------

local function loadSourceMode(flavor, clientOpts)
  client.reset()
  clientOpts = clientOpts or {}
  clientOpts.expansion = flavor.expansion
  client.install(clientOpts)
  local Lib = emulator.loadAddon(config.addonName .. ".toc", config.addonName)
  if opts.freeze then freezeLib.install(Lib) end
  return Lib
end

---An explicit Baked root exercises an unpacked release alongside the Source checkout.
---@param tocPath string
---@param clientOpts table?
local function loadBakedMode(tocPath, clientOpts)
  client.reset()
  client.install(clientOpts or {})
  emulator.load(tocPath, config.addonName)
  -- Include every locale file for the language sweep. Entity comparisons start in enUS.
  local Lib = emulator.loadAddon(tocPath, config.addonName, opts.bakedRoot, nil, "*")
  if opts.freeze then freezeLib.install(Lib) end
  return Lib
end

--------------------------------------------------------------------------------------------
-- Per-entity comparison pieces
--------------------------------------------------------------------------------------------

--- The core sweep: every field of every given id, through Get and GetRaw by index.
local function compareIdRange(report, entityName, sourceEntity, bakedEntity, meta, ids)
  for _, id in ipairs(ids) do
    report.entities = report.entities + 1
    for fieldIndex = 1, meta.fieldCount do
      report.fields = report.fields + 1
      compareValues(report, "", sourceEntity.Get(id, fieldIndex), bakedEntity.Get(id, fieldIndex),
        "%s %d field %d (%s)", entityName, id, fieldIndex, meta.names[fieldIndex])
      compareValues(report, "RAW-", sourceEntity.GetRaw(id, fieldIndex), bakedEntity.GetRaw(id, fieldIndex),
        "GetRaw %s %d field %d (%s)", entityName, id, fieldIndex, meta.names[fieldIndex])
    end
  end
end

--- Field-name spelling and provenance, on a deterministic sample: the name→index mapping and
--- the provenance table are shared per type, so a stride sample guards them completely.
local function compareNamedForms(report, Lib, entityName, sourceEntity, bakedEntity, meta, ids)
  local sourceLib, bakedLib = Lib.source, Lib.baked
  local stride = math.max(1, math.floor(#ids / 50))
  for i = 1, #ids, stride do
    local id = ids[i]
    for fieldIndex = 1, meta.fieldCount do
      local name = meta.names[fieldIndex]
      compareValues(report, "NAME-", sourceEntity.Get(id, name), bakedEntity.Get(id, name),
        "%s %d by name %s", entityName, id, name)
      compareValues(report, "NAME-RAW-", sourceEntity.GetRaw(id, name), bakedEntity.GetRaw(id, name),
        "GetRaw %s %d by name %s", entityName, id, name)
      local sourceOwner = sourceLib.GetProvenance(entityName, id, name)
      local bakedOwner = bakedLib.GetProvenance(entityName, id, name)
      if sourceOwner ~= bakedOwner then
        diverge(report, "PROVENANCE", "%s %d %s provenance: source %s, baked %s",
          entityName, id, name, tostring(sourceOwner), tostring(bakedOwner))
      end
    end
  end
end

--- The Name index is a public read form too (ADR 0008): both modes must answer name for
--- name. Every name either mode reads is looked up once — reached through the ids, so a name
--- only one mode knows still gets its bucket compared — at the cost of one index build per
--- mode and one lookup per distinct name. Buckets are counted into the report so the summary
--- line shows the form was exercised rather than silently skipped, and a missing method is a
--- divergence, not a skip: the form is part of the contract.
local function compareNameIndex(report, entityName, sourceEntity, bakedEntity, ids)
  if type(sourceEntity.IdsByName) ~= "function" or type(bakedEntity.IdsByName) ~= "function" then
    diverge(report, "NAME-INDEX-MISSING", "%s IdsByName is not a function in both modes", entityName)
    return
  end
  local seen = {}
  local function compareName(name)
    if name == nil or seen[name] then return end
    seen[name] = true
    report.nameBuckets = (report.nameBuckets or 0) + 1
    compareValues(report, "NAME-INDEX-", sourceEntity.IdsByName(name), bakedEntity.IdsByName(name),
      "%s IdsByName(%q)", entityName, name)
  end
  for _, id in ipairs(ids) do
    compareName(sourceEntity.name(id))
    compareName(bakedEntity.name(id))
  end
end

--- Unknown and invalid ids behave identically — nil everywhere, never an error (ADR D6).
local function compareUnknownIds(report, entityName, sourceEntity, bakedEntity, meta, ids)
  local absentId = (ids[#ids] or 0) + 1000000
  for fieldIndex = 1, meta.fieldCount do
    compareValues(report, "UNKNOWN-", sourceEntity.Get(absentId, fieldIndex),
      bakedEntity.Get(absentId, fieldIndex),
      "%s unknown id field %d (%s)", entityName, fieldIndex, meta.names[fieldIndex])
  end
  for _, probe in ipairs({
    { "Exists(unknown)", sourceEntity.Exists(absentId), bakedEntity.Exists(absentId), false },
    { "GetAll(unknown)", sourceEntity.GetAll(absentId, { meta.names[1] }),
                         bakedEntity.GetAll(absentId, { meta.names[1] }), nil },
    { "GetRaw(unknown)", sourceEntity.GetRaw(absentId, 1), bakedEntity.GetRaw(absentId, 1), nil },
  }) do
    local label, sourceValue, bakedValue, expected = probe[1], probe[2], probe[3], probe[4]
    if sourceValue ~= expected or bakedValue ~= expected then
      diverge(report, "UNKNOWN-CONTRACT", "%s %s: expected %s, source %s, baked %s",
        entityName, label, tostring(expected), tostring(sourceValue), tostring(bakedValue))
    end
  end
  for _, badCall in ipairs({
    function(entity) return entity.Get(nil, 1) end,
    function(entity) return entity.Get("2", meta.names[1]) end,
    function(entity) return entity.GetRaw(nil, 1) end,
    function(entity) return entity.Get(ids[1], meta.fieldCount + 40) end,
    function(entity) return entity.GetRaw(ids[1], -5) end,
    function(entity) return entity.GetRaw(ids[1], "no-such-field") end,
  }) do
    local sourceOk, sourceValue = pcall(badCall, sourceEntity)
    local bakedOk, bakedValue = pcall(badCall, bakedEntity)
    if not sourceOk or not bakedOk or sourceValue ~= nil or bakedValue ~= nil then
      diverge(report, "INVALID-CALL", "%s invalid call: source %s/%s, baked %s/%s",
        entityName, tostring(sourceOk), tostring(sourceValue), tostring(bakedOk), tostring(bakedValue))
    end
  end
end

--- Fresh-per-read ownership (ADR D10), on the first id that has a table-valued field.
local function compareOwnership(report, entityName, entities, meta, ids)
  for _, id in ipairs(ids) do
    for fieldIndex = 1, meta.fieldCount do
      for label, entity in pairs(entities) do
        local first = entity.Get(id, fieldIndex)
        if type(first) == "table" then
          local second = entity.Get(id, fieldIndex)
          if first == second then
            diverge(report, "OWNERSHIP", "%s %s %d field %d: two reads returned the same table",
              label, entityName, id, fieldIndex)
          elseif not lib.deepEqual(first, second) then
            diverge(report, "OWNERSHIP", "%s %s %d field %d: fresh copies differ in content",
              label, entityName, id, fieldIndex)
          else
            -- A never-nil structure legitimately reads back as `{}` (ADR 0004), so there may be
            -- no existing key to overwrite; `next` would then index with nil and raise.
            local existingKey = next(first)
            if existingKey ~= nil then first[existingKey] = "equivalence scribble" end
            first.__scribble = true
            if not lib.deepEqual(entity.Get(id, fieldIndex), second) then
              diverge(report, "OWNERSHIP", "%s %s %d field %d: a caller mutation reached a later read",
                label, entityName, id, fieldIndex)
            end
          end
        end
      end
      -- One table-valued field per type is enough: every table field shares the producer path.
      -- It has to be a POPULATED one, or the check would settle for an empty never-nil field
      -- and never exercise a real value's copy semantics.
      local raw = entities.source.GetRaw(id, fieldIndex)
      if type(raw) == "table" and next(raw) ~= nil then return end
    end
  end
end

--- Composed enumeration (ADR D7): a runtime Dynamic add is first-class in both modes.
local function compareComposedAdd(report, Lib, entityName, sourceEntity, bakedEntity, ids)
  local addedId = (ids[#ids] or 0) + 2000000
  local owner = "EquivalenceGate"
  for _, libSide in pairs({ Lib.source, Lib.baked }) do
    libSide.Corrections.RegisterRuntimeCorrection(owner, entityName, "equiv-add",
      function() return { [addedId] = { [1] = "Equivalence Added" } } end, 10)
    libSide.Corrections.ApplyRegisteredCorrections(owner)
  end

  compareValues(report, "COMPOSED-", sourceEntity.Get(addedId, 1), bakedEntity.Get(addedId, 1),
    "%s added id read", entityName)
  if not (sourceEntity.Exists(addedId) and bakedEntity.Exists(addedId)) then
    diverge(report, "COMPOSED-EXISTS", "%s added id exists: source %s, baked %s",
      entityName, tostring(sourceEntity.Exists(addedId)), tostring(bakedEntity.Exists(addedId)))
  end
  local sourceMap, bakedMap = sourceEntity.GetAllIds(true), bakedEntity.GetAllIds(true)
  if sourceMap[addedId] ~= true or bakedMap[addedId] ~= true then
    diverge(report, "COMPOSED-MAP", "%s added id in hashmap: source %s, baked %s",
      entityName, tostring(sourceMap[addedId]), tostring(bakedMap[addedId]))
  end
  -- Content comparison, never identity: the no-additions fast path aliases backend tables by
  -- design, and after withdrawal both modes are back on it.
  if not lib.deepEqual(sourceEntity.GetAllIds(), bakedEntity.GetAllIds()) then
    diverge(report, "COMPOSED-LIST", "%s id lists diverge while the add is applied", entityName)
  end

  for _, libSide in pairs({ Lib.source, Lib.baked }) do
    libSide.Corrections.UnregisterCorrection(owner, entityName, "equiv-add")
    libSide.Corrections.ApplyRegisteredCorrections(owner)
  end
  if sourceEntity.Exists(addedId) or bakedEntity.Exists(addedId) then
    diverge(report, "COMPOSED-WITHDRAW", "%s added id survived withdrawal", entityName)
  end
  if not lib.deepEqual(sourceEntity.GetAllIds(), bakedEntity.GetAllIds()) then
    diverge(report, "COMPOSED-LIST", "%s id lists diverge after withdrawal", entityName)
  end
end

---Baked l10n shape (ADR D3): every locale block preserves each field's public type.
---Source mode has no l10n store, so this is a baked-side invariant rather than a cross-mode
---comparison. Locale-outer iteration decodes each available block set exactly once.
---@param report table
---@param bakedLib table
---@param entityChecks table[] `{ entityName, entity, meta, ids }` records.
---@return integer checked
local function checkBakedL10nShape(report, bakedLib, entityChecks)
  local l10n = bakedLib.l10n
  if not bakedLib.bakedData.localized then return 0 end
  for _, locale in ipairs(config.locales) do
    assert(bakedLib.bakedData.locales[locale], "Missing Baked locale " .. locale)
  end

  local checks = {}
  for _, entityCheck in ipairs(entityChecks) do
    local typeFields = l10n.fields[entityCheck.entityName]
    if typeFields and entityCheck.entity.HasL10nProvider() then
      local check = {
        entityName = entityCheck.entityName,
        entity = entityCheck.entity,
        meta = entityCheck.meta,
        ids = entityCheck.ids,
        fields = typeFields,
        baseCounts = {},
        baseKinds = {},
      }
      for _, fieldConfig in ipairs(typeFields) do
        local fieldIndex = check.meta.keys[fieldConfig.name]
        check.baseCounts[fieldConfig.name], check.baseKinds[fieldConfig.name] = {}, {}
        for _, id in ipairs(check.ids) do
          local base = check.entity.Get(id, fieldIndex)
          check.baseKinds[fieldConfig.name][id] = type(base)
          if fieldConfig.list and type(base) == "table" then
            check.baseCounts[fieldConfig.name][id] = #base
          end
        end
      end
      checks[#checks + 1] = check
    end
  end

  local checked = 0
  for _, locale in ipairs(l10n.locales) do
    l10n.SetLocale(locale)
    for _, check in ipairs(checks) do
      for _, fieldConfig in ipairs(check.fields) do
        local fieldIndex = check.meta.keys[fieldConfig.name]
        for _, id in ipairs(check.ids) do
          checked = checked + 1
          local ok, value = pcall(check.entity.Get, id, fieldIndex)
          local baseKind = check.baseKinds[fieldConfig.name][id]
          if not ok then
            diverge(report, "L10N-DECODE", "%s %d %s under %s raised: %s",
              check.entityName, id, fieldConfig.name, locale, tostring(value):sub(1, 120))
          elseif value ~= nil and type(value) ~= baseKind and baseKind ~= "nil" then
            diverge(report, "L10N-TYPE", "%s %d %s under %s is a %s, base is a %s",
              check.entityName, id, fieldConfig.name, locale, type(value), baseKind)
          elseif fieldConfig.list and type(value) == "table" and
                 check.baseCounts[fieldConfig.name][id] and
                 #value ~= check.baseCounts[fieldConfig.name][id] then
            -- Upstream lookups can legitimately combine objectives in zhCN or zhTW. Count the
            -- locale-specific shape without treating it as a divergence.
            report.l10nShapeVaries = (report.l10nShapeVaries or 0) + 1
          end
        end
      end
    end
  end
  l10n.SetLocale("enUS")
  return checked
end

--------------------------------------------------------------------------------------------
-- Flavor comparison
--------------------------------------------------------------------------------------------

---Run one cross-mode pass, loading a fresh Lua payload for each persona.
---`label` names the pass, `clientOpts` selects the persona, and `idStride` narrows seasonal
---coverage after the full base sweep has already checked every value.
---@param report table Mutable divergence counters.
---@param flavor table Flavor configuration.
---@param tocPath string Generated TOC path.
---@param label string Diagnostic pass name.
---@param clientOpts table? Mocked client persona.
---@param idStride integer? Stride for the seasonal follow-up pass.
---@return table sourceLib Loaded Source-mode addon namespace.
---@return table bakedLib Loaded Baked-mode addon namespace.
local function comparePass(report, flavor, tocPath, label, clientOpts, idStride)
  local sourceLib = loadSourceMode(flavor, clientOpts and { faction = clientOpts.faction,
    season = clientOpts.season } or nil)
  local bakedLib = loadBakedMode(tocPath, clientOpts)

  if sourceLib.readMode ~= "source" then
    io.write("  ERROR: base TOC did not select source mode\n")
    report.errors = report.errors + 1
  end
  if bakedLib.readMode ~= "baked" then
    io.write("  ERROR: generated TOC did not select baked mode\n")
    report.errors = report.errors + 1
  end
  if sourceLib.read.source.expansion ~= flavor.expansion then
    io.write(("  ERROR: source mode selected %s, expected %s\n")
      :format(tostring(sourceLib.read.source.expansion), flavor.expansion))
    report.errors = report.errors + 1
  end
  if bakedLib.l10n.currentLocale ~= "enUS" then
    io.write("  ERROR: cross-mode sweep must run under enUS\n")
    report.errors = report.errors + 1
  end

  local Lib = { source = sourceLib, baked = bakedLib }
  local l10nChecks = {}

  for _, entityName in ipairs(entityNames) do
    local sourceEntity = sourceLib[entityName]
    local bakedEntity = bakedLib[entityName]
    local meta = bakedLib.Meta[entityName]

    local sourceIds = sourceEntity.GetAllIds()
    if not lib.deepEqual(sourceIds, bakedEntity.GetAllIds()) then
      diverge(report, "IDS", "%s GetAllIds: source %d ids, baked %d",
        entityName, #sourceIds, #bakedEntity.GetAllIds())
    end
    if not lib.deepEqual(sourceEntity.GetAllIds(true), bakedEntity.GetAllIds(true)) then
      diverge(report, "IDS-MAP", "%s GetAllIds(true) hashmaps differ", entityName)
    end

    local checkIds = selection.sampleIds(sourceIds, opts.sample)
    if idStride and idStride > 1 then
      local strided = {}
      for i = 1, #checkIds, idStride do strided[#strided + 1] = checkIds[i] end
      checkIds = strided
    end

    compareIdRange(report, entityName, sourceEntity, bakedEntity, meta, checkIds)
    compareNamedForms(report, Lib, entityName, sourceEntity, bakedEntity, meta, checkIds)
    compareNameIndex(report, entityName, sourceEntity, bakedEntity, sourceIds)
    compareUnknownIds(report, entityName, sourceEntity, bakedEntity, meta, sourceIds)

    if not idStride then
      compareOwnership(report, entityName,
        { source = sourceEntity, baked = bakedEntity }, meta, checkIds)
      compareComposedAdd(report, Lib, entityName, sourceEntity, bakedEntity, sourceIds)
      l10nChecks[#l10nChecks + 1] = {
        entityName = entityName, entity = bakedEntity, meta = meta, ids = checkIds,
      }
    end
  end

  if not idStride then
    report.l10nChecked = (report.l10nChecked or 0) +
      checkBakedL10nShape(report, bakedLib, l10nChecks)
  end

  if opts.freeze then
    local changed = freezeLib.audit()
    if changed > 0 then
      io.write(("  MUTATION %s: %d frozen tables were modified during the run\n"):format(label, changed))
      report.errors = report.errors + changed
    end
    freezeLib.reset()
  end

  return sourceLib, bakedLib
end

---Mutate a stored name from the selected types. A Dynamic override would hide
---the mutation from Get and the name index, leaving only GetRaw able to see it.
---@param bakedLib table
---@return string entityName
---@return integer id
local function mutateStoredName(bakedLib)
  local codec = bakedLib.Meta.codec
  for _, entityName in ipairs(entityNames) do
    local entity = bakedLib[entityName]
    local field = entity.meta.keys.name
    local rows = bakedLib.bakedData.entities[entityName].rows
    for _, id in ipairs(entity.backend.getAllIds()) do
      local page, slot = codec.address(id)
      local slots = codec.openPage(rows, page)
      local row = cbor.decode(slots[slot])
      local layer = entity.overlay[id]
      if type(row[field]) == "string" and (not layer or layer[field] == nil) then
        row[field] = row[field] .. "X"
        slots[slot] = cbor.encode(row)
        entity.InvalidateCache(id)
        return entityName, id
      end
    end
  end
  error("self-proof found no stored name without a Dynamic override in " .. table.concat(entityNames, ", "), 0)
end

---Prove sensitivity by changing one stored value and checking each affected read form.
---@param sourceLib table
---@param bakedLib table
local function selfProof(sourceLib, bakedLib)
  local entityName, mutatedId = mutateStoredName(bakedLib)
  local source, baked = sourceLib[entityName], bakedLib[entityName]

  -- The divergences this pass finds are the injected ones, so keep them out of the report.
  local report = { errors = 0, fields = 0, entities = 0, byKind = {}, silent = true }
  compareIdRange(report, entityName, source, baked, baked.meta, { mutatedId })
  compareNameIndex(report, entityName, source, baked, { mutatedId })

  -- One mutation, three read forms: Get and GetRaw each see it once, and the Name index sees
  -- it twice — the id leaves the old name's bucket and appears under the new one — so the
  -- injected divergence must be detected exactly that often and nowhere else.
  local nameIndexHits = 0
  for kind, count in pairs(report.byKind) do
    if kind:find("^NAME%-INDEX%-") then nameIndexHits = nameIndexHits + count end
  end
  if report.errors ~= 4 or (report.byKind.STRING or 0) ~= 1 or (report.byKind["RAW-STRING"] or 0) ~= 1
     or nameIndexHits ~= 2 then
    io.write(("  SELF-PROOF FAILED: injected one string mutation at %s %d, detected %d divergences (%d in the Name index)\n")
      :format(entityName, mutatedId, report.errors, nameIndexHits))
    return 1
  end
  return 0
end

local function compareFlavor(flavor, tocPath)
  local started = os.clock()
  local report = { errors = 0, fields = 0, entities = 0, byKind = {} }

  local sourceLib, bakedLib = comparePass(report, flavor, tocPath, flavor.name)
  local proofFailures = 0
  if opts.selfProof then
    proofFailures = selfProof(sourceLib, bakedLib)
    report.errors = report.errors + proofFailures
  end
  sourceLib, bakedLib = nil, nil

  -- The season pass: SoD is a Dynamic Correction set over Era, so with the season active the
  -- composed view must still be identical across modes — including the entities the SoD base
  -- sets add. A strided sweep suffices: the full sweep above already proved the base data, so
  -- this pass exists to prove the *gated* layer composes identically.
  local seasonChecks = 0
  if flavor.expansion == "Classic" then
    local before = report.entities
    local seasonReport = { errors = 0, fields = 0, entities = 0, byKind = {} }
    local seasonSource = comparePass(seasonReport, flavor, tocPath, flavor.name .. "+SoD",
      { season = "SoD" }, 7)
    report.errors = report.errors + seasonReport.errors
    for kind, count in pairs(seasonReport.byKind) do
      report.byKind[kind] = (report.byKind[kind] or 0) + count
    end
    seasonChecks = seasonReport.fields
    report.fields = report.fields + seasonReport.fields
    report.entities = before + seasonReport.entities

    -- The gate must actually have engaged: an active season registers SoD Dynamic sets.
    local sodEntries = 0
    for _, entry in ipairs(seasonSource.Corrections.Select({ dynamic = true })) do
      if entry.name:find("^Sod/") then sodEntries = sodEntries + 1 end
    end
    if sodEntries == 0 then
      io.write("  ERROR: season pass registered no SoD correction sets\n")
      report.errors = report.errors + 1
    end
  end

  local kinds = {}
  for kind, count in pairs(report.byKind) do kinds[#kinds + 1] = kind .. "=" .. count end
  table.sort(kinds)

  say(("[%s] %s: %d entities, %d fields, %d l10n reads (%d locale-shaped), %d name buckets, %d season fields, %d divergences%s%s, %.1fs")
    :format(report.errors == 0 and "PASS" or "FAIL", flavor.name, report.entities, report.fields,
            report.l10nChecked or 0, report.l10nShapeVaries or 0, report.nameBuckets or 0, seasonChecks, report.errors,
            #kinds > 0 and (" [" .. table.concat(kinds, " ") .. "]") or "",
            opts.selfProof and (proofFailures == 0 and ", self-proof ok" or ", SELF-PROOF FAILED") or "",
            os.clock() - started))
  return report.errors
end

--------------------------------------------------------------------------------------------
-- Driver
--------------------------------------------------------------------------------------------

local totalErrors = 0
for _, build in ipairs(artifact.select(opts.flavors, opts.tocDir)) do
  totalErrors = totalErrors + compareFlavor(build.flavor, build.toc)
  collectgarbage()
end

os.exit(totalErrors == 0 and 0 or 1)
