#!/usr/bin/env lua
-- verify.lua
--
-- Round-trip verification: for every entity and field, the value read through the shipped
-- reader must equal the normalized Generation input represented by the storage format, and
-- every stored localization block must equal the block the l10n/ sources produce.
--
-- This is a required CI gate, not a smoke test. It is also the feedback signal every other
-- part of the build leans on, so it runs the *real* runtime files out of src/ against the
-- metadata emulator rather than a reimplementation of them.
--
-- Usage:
--   lua verify.lua                     every generated flavor found on disk
--   lua verify.lua Vanilla TBC         named flavors
--   lua verify.lua --toc-dir=.out/x   generated TOCs and Lua payloads with checkout runtime
--   lua verify.lua Vanilla --types=Quest
--   lua verify.lua Vanilla --sample=500      check N ids per type instead of all
--
-- Exits non-zero on any mismatch.

local config = dofile("src/config.lua")
local lib = dofile("generator/lib.lua")
local artifact = dofile("generator/artifact.lua")
local encode = dofile("generator/encode.lua")
local l10nGen = dofile("generator/l10n.lua")
local emulator = dofile("emulator/metadata.lua")
local client = dofile("emulator/client.lua")
local flavorLoader = dofile("generator/flavor.lua")

local MAX_REPORTED = 12

--------------------------------------------------------------------------------------------
-- Arguments
--------------------------------------------------------------------------------------------

local function parseArgs(argv)
  local opts = { flavors = {}, types = nil, fields = nil, sample = nil, quiet = false, tocDir = "." }
  for _, value in ipairs(argv or {}) do
    local key, val = value:match("^%-%-([%w%-]+)=(.*)$")
    if value == "--help" or value == "-h" then
      lib.printUsage(arg[0])
    elseif key == "types" then
      opts.types = {}
      for name in val:gmatch("[^,]+") do opts.types[name] = true end
    elseif key == "fields" then
      opts.fields = {}
      for name in val:gmatch("[^,]+") do opts.fields[name] = true end
    elseif key == "sample" then
      opts.sample = tonumber(val)
    elseif key == "toc-dir" then
      opts.tocDir = val
    elseif value == "--quiet" then
      opts.quiet = true
    elseif value:sub(1, 2) == "--" then
      error("Unknown option: " .. value, 0)
    else
      opts.flavors[#opts.flavors + 1] = value
    end
  end
  return opts
end

local opts = parseArgs(arg)
local function say(...)
  if not opts.quiet then print(...) end
end

--------------------------------------------------------------------------------------------
-- Verification
--------------------------------------------------------------------------------------------

local function reportMismatch(report, entityName, id, fieldIndex, fieldName, expected, actual)
  report.errors = report.errors + 1
  if report.errors <= MAX_REPORTED then
    io.write(("  MISMATCH %s %s field %d (%s)\n"):format(entityName, tostring(id), fieldIndex, fieldName))
    io.write(("    expected: %s\n"):format(lib.show(expected):sub(1, 200)))
    io.write(("    actual:   %s\n"):format(lib.show(actual):sub(1, 200)))
  elseif report.errors == MAX_REPORTED + 1 then
    io.write("  ... further mismatches suppressed\n")
  end
end

---Verify the generated files against the corrected, derived input for one flavor.
---@param flavor table
---@param tocPath string
local function verifyFlavor(flavor, tocPath)
  local report = { errors = 0, entities = 0, fields = 0 }
  local started = os.clock()

  -- Install the selected TOC headers before the addon resolves its read mode.
  local map, header = emulator.parse(tocPath)
  client.reset()
  client.install({ expansion = flavor.expansion })
  emulator.install(config.addonName, map)
  -- Validate every shipped locale in one pass. The artifact tests separately
  -- exercise the per-client selection made by the unmodified TOC.
  local LibQuestieDB = emulator.loadAddon(tocPath, config.addonName, nil, nil, "*")

  if header["X-Flavor"] ~= flavor.name then
    io.write(("  HEADER %s: X-Flavor is %s, expected %s\n"):format(tocPath, tostring(header["X-Flavor"]), flavor.name))
    report.errors = report.errors + 1
  end
  if header["X-Contract-Version"] ~= tostring(config.contractVersion) then
    io.write(("  HEADER %s: X-Contract-Version is %s, expected %s\n")
      :format(tocPath, tostring(header["X-Contract-Version"]), tostring(config.contractVersion)))
    report.errors = report.errors + 1
  end

  local normalize = LibQuestieDB.Meta.normalize
  local codec = LibQuestieDB.Meta.codec
  local data = LibQuestieDB.bakedData
  -- Every required slot is read below. Count the stored slots independently as well
  -- so a stray row or table hidden by the ID list or presence mask also fails.
  ---@param column BakedColumn
  local function countSlots(column)
    local count = 0
    for page in pairs(column) do
      count = count + lib.count(codec.openPage(column, page))
    end
    return count
  end

  -- Load the same Static-corrected, derived tables that Generation wrote. This checks the
  -- storage round trip rather than re-testing whether Corrections and Derived Passes ran.
  local loadedFlavor = flavorLoader.load(flavor, opts.types)

  for _, entityType in ipairs(config.entityTypes) do
    if not opts.types or opts.types[entityType.name] then
      local entity = LibQuestieDB[entityType.name]
      local meta = LibQuestieDB.Meta[entityType.name]
      local sourceEntities = loadedFlavor[entityType.name].entities

      -- The ID header must decode to both list and existence-map forms. This reads the
      -- BACKEND's values, not `entity.GetAllIds()`: public enumeration is the composed view
      -- (ADR 0003 D7), which legitimately includes entities Dynamic Corrections add, while
      -- this check's subject is the stored artifact alone.
      local sourceIds = lib.sortedIds(sourceEntities)
      local storedList, storedMap = entity.backend.getAllIds()
      if not lib.deepEqual(sourceIds, storedList) then
        io.write(("  MISMATCH %s IDS: %d source ids, %d stored\n")
          :format(entityType.name, #sourceIds, #storedList))
        report.errors = report.errors + 1
      end
      for _, id in ipairs(sourceIds) do
        if storedMap[id] ~= true then
          io.write(("  MISMATCH %s IDS hashmap missing id %d\n"):format(entityType.name, id))
          report.errors = report.errors + 1
          break
        end
      end
      local expectedTables = 0

      local checkIds = sourceIds
      if opts.sample and #sourceIds > opts.sample then
        checkIds = {}
        local stride = math.floor(#sourceIds / opts.sample)
        for i = 1, #sourceIds, stride do checkIds[#checkIds + 1] = sourceIds[i] end
      end

      for _, id in ipairs(checkIds) do
        report.entities = report.entities + 1
        local row = sourceEntities[id]
        for fieldIndex = 1, meta.fieldCount do
         if not opts.fields or opts.fields[meta.names[fieldIndex]] then
          local expected = normalize.field(meta, fieldIndex, row[fieldIndex])
          -- GetRaw bypasses the Correction Overlay: Dynamic Corrections are applied at
          -- runtime in both modes and are not part of what the artifact stores. Equivalence
          -- covers the composed path.
          local actual = entity.GetRaw(id, fieldIndex)
          report.fields = report.fields + 1
          if not lib.deepEqual(expected, actual) then
            reportMismatch(report, entityType.name, id, fieldIndex, meta.names[fieldIndex], expected, actual)
          end
          -- Named getter and generic getter must agree, both through the overlay.
          local named = entity[meta.names[fieldIndex]](id)
          local generic = entity.Get(id, fieldIndex)
          if not lib.deepEqual(generic, named) then
            reportMismatch(report, entityType.name, id, fieldIndex,
              meta.names[fieldIndex] .. " (named vs generic getter)", generic, named)
          end
          if meta.types[fieldIndex] == "table" and encode.hasStoredValue(meta, fieldIndex, expected) then
            expectedTables = expectedTables + 1
          end
         end
        end
      end

      if not opts.sample and not opts.fields then
        local stored = data.entities[entityType.name]
        local actualTables = 0
        for _, column in pairs(stored.tables) do actualTables = actualTables + countSlots(column) end
        local actualRows = countSlots(stored.rows)
        if actualRows ~= #sourceIds or actualTables ~= expectedTables then
          io.write(("  MISMATCH %s: %d rows (expected %d), %d tables (expected %d)\n")
            :format(entityType.name, actualRows, #sourceIds, actualTables, expectedTables))
          report.errors = report.errors + 1
        end
      end

      -- An unknown entity ID reads as nil for every field — numeric defaults are gated on
      -- existence (ADR 0003 Decision 6), so a missing entity can never masquerade as a valid
      -- all-zero row. Checked through both the raw and the composed getter.
      local absentId = sourceIds[#sourceIds] + 1000000
      for fieldIndex = 1, meta.fieldCount do
       if not opts.fields or opts.fields[meta.names[fieldIndex]] then
        local value = entity.GetRaw(absentId, fieldIndex)
        if value ~= nil then
          io.write(("  MISMATCH %s unknown id %d field %d: expected nil, got %s\n")
            :format(entityType.name, absentId, fieldIndex, tostring(value)))
          report.errors = report.errors + 1
        end
        local composedValue = entity.Get(absentId, fieldIndex)
        if composedValue ~= nil then
          io.write(("  MISMATCH %s unknown id %d field %d (composed): expected nil, got %s\n")
            :format(entityType.name, absentId, fieldIndex, tostring(composedValue)))
          report.errors = report.errors + 1
        end
       end
      end
    end
  end

  -- Compare stored translations with owned inputs before testing public locale reads.
  local l10nBlocks, l10nResolved = 0, 0
  ---Name the first stored value that differs from the expected block, for a readable failure.
  ---@return string
  local function firstBlockDifference(stored, expected)
    for columnIndex = 1, math.max(#stored, #expected) do
      local storedColumn, expectedColumn = stored[columnIndex], expected[columnIndex] or {}
      if type(storedColumn) ~= "table" then
        return ("column %d is %s, expected a table"):format(columnIndex, type(storedColumn))
      end
      for _, pair in ipairs({ { storedColumn, expectedColumn }, { expectedColumn, storedColumn } }) do
        for slot in pairs(pair[1]) do
          if not lib.deepEqual(storedColumn[slot], expectedColumn[slot]) then
            return ("column %d slot %s: expected %s, stored %s"):format(columnIndex,
              lib.show(slot):sub(1, 60), lib.show(expectedColumn[slot]):sub(1, 100),
              lib.show(storedColumn[slot]):sub(1, 100))
          end
        end
      end
    end
    return "blocks differ outside the field columns"
  end

  if data.localized then
    -- Name missing localization sources up front rather than as block differences.
    l10nGen.assertInputs(config.paths.l10n, { flavor }, opts.types)
    for _, entityType in ipairs(config.entityTypes) do
      if not opts.types or opts.types[entityType.name] then
        local typeName = entityType.name
        local typeConfig = l10nGen.types[typeName]
        local sourceIds = lib.sortedIds(loadedFlavor[typeName].entities)
        -- Stored translations must be the localization sources, aligned to the stored ID
        -- list. The reader checks below compare against the stored block itself, so without
        -- this a misaligned or stale block would still pass.
        local knownIds = {}
        for _, id in ipairs(sourceIds) do knownIds[id] = true end
        local sourceValues = l10nGen.extract(config.paths.l10n, flavor, typeName, knownIds)
        for localeIndex, locale in ipairs(config.locales) do
          local key = locale .. "/" .. typeName
          local encoded = data.locales[locale] and data.locales[locale][typeName]
          if not encoded then
            io.write(("  L10N %s: missing block\n"):format(key))
            report.errors = report.errors + 1
          else
            local ok, block = pcall(codec.decodeBlock, encoded)
            if not ok or type(block) ~= "table" then
              io.write(("  L10N %s: block decode failed: %s\n"):format(key, tostring(block)))
              report.errors = report.errors + 1
            else
              l10nBlocks = l10nBlocks + 1
              local expectedBlock = l10nGen.buildBlock(typeName, sourceValues, sourceIds, localeIndex)
              if not lib.deepEqual(block, expectedBlock) then
                io.write(("  L10N %s: differs from localization sources, %s\n")
                  :format(key, firstBlockDifference(block, expectedBlock)))
                report.errors = report.errors + 1
              end
              for fieldIndex, fieldConfig in ipairs(typeConfig.fields) do
                local column = block[fieldIndex]
                if type(column) ~= "table" then
                  io.write(("  L10N %s: field column %d is %s\n")
                    :format(key, fieldIndex, type(column)))
                  report.errors = report.errors + 1
                elseif fieldConfig.textIndex then
                  -- Text-merged fields store one English -> translated text dictionary.
                  for text, value in pairs(column) do
                    if type(text) ~= "string" or type(value) ~= "string" or value == "" then
                      io.write(("  L10N %s: column %d entry %s is not a non-empty text translation\n")
                        :format(key, fieldIndex, lib.show(text):sub(1, 100)))
                      report.errors = report.errors + 1
                      break
                    end
                  end
                else
                  local expectedType = fieldConfig.list and "table" or "string"
                  for position, value in pairs(column) do
                    if type(position) ~= "number" or position % 1 ~= 0 or
                       position < 1 or position > #sourceIds then
                      io.write(("  L10N %s: invalid entity position %s in column %d\n")
                        :format(key, tostring(position), fieldIndex))
                      report.errors = report.errors + 1
                      break
                    elseif type(value) ~= expectedType then
                      io.write(("  L10N %s: column %d position %d is %s, expected %s\n")
                        :format(key, fieldIndex, position, type(value), expectedType))
                      report.errors = report.errors + 1
                      break
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  -- Decode each locale once, then compare every stored translation through the public reader.
  -- This proves that the runtime's position lookup agrees with Generation's column alignment.
  local l10n = LibQuestieDB.l10n
  if report.errors == 0 and data.localized and l10n then
    for _, locale in ipairs(config.locales) do
      l10n.SetLocale(locale)
      for _, entityType in ipairs(config.entityTypes) do
        if not opts.types or opts.types[entityType.name] then
          local typeName = entityType.name
          local entity = LibQuestieDB[typeName]
          if entity and entity.HasL10nProvider and entity.HasL10nProvider() then
            local sourceIds = lib.sortedIds(loadedFlavor[typeName].entities)
            local block = codec.decodeBlock(data.locales[locale][typeName])
            for columnIndex, fieldConfig in ipairs(l10nGen.types[typeName].fields) do
              local fieldIndex = entity.meta.keys[fieldConfig.name]
              local mismatchReported = false
              local compared = 0
              if fieldConfig.textIndex then
                -- Each raw objective must read its dictionary translation, or its English text
                -- when none is stored, at its own index. A limited sample checks quests with a
                -- stored translation first and spends any remaining budget on English fallbacks.
                local textIndex, dictionary = fieldConfig.textIndex, block[columnIndex]
                for pass = 1, 2 do
                  for _, id in ipairs(type(dictionary) == "table" and sourceIds or {}) do
                    if opts.sample and compared >= opts.sample then break end
                    local layer = entity.overlay[id]
                    local english = entity.GetRaw(id, fieldIndex)
                    if type(english) == "table" and (not layer or layer[fieldIndex] == nil) then
                      local hasTranslation = false
                      for _, element in pairs(english) do
                        local translated = type(element) == "table" and dictionary[element[textIndex]]
                        if translated then
                          element[textIndex] = translated
                          hasTranslation = true
                        end
                      end
                      if hasTranslation == (pass == 1) then
                        local actual = entity.Get(id, fieldIndex)
                        if not lib.deepEqual(actual, english) and not mismatchReported then
                          io.write(("  L10N %s/%s column %d id %d: expected %s, got %s\n")
                            :format(typeName, locale, columnIndex, id,
                              lib.show(english):sub(1, 100), lib.show(actual):sub(1, 100)))
                          report.errors = report.errors + 1
                          mismatchReported = true
                        end
                        compared = compared + 1
                        l10nResolved = l10nResolved + 1
                      end
                    end
                  end
                end
              else
                for position, expected in pairs(block[columnIndex]) do
                  if not opts.sample or compared < opts.sample then
                    local id = sourceIds[position]
                    local layer = entity.overlay[id]
                    if not layer or layer[fieldIndex] == nil then
                      local actual = entity.Get(id, fieldIndex)
                      if not lib.deepEqual(actual, expected) and not mismatchReported then
                        io.write(("  L10N %s/%s column %d position %d: expected %s, got %s\n")
                          :format(typeName, locale, columnIndex, position,
                            lib.show(expected):sub(1, 100), lib.show(actual):sub(1, 100)))
                        report.errors = report.errors + 1
                        mismatchReported = true
                      end
                    end
                    compared = compared + 1
                    l10nResolved = l10nResolved + 1
                  end
                  if opts.sample and compared >= opts.sample then break end
                end
              end
            end
          end
        end
      end
    end
    l10n.SetLocale("enUS")
  end
  if l10nBlocks > 0 then
    say(("       l10n: %d compressed blocks, %d localized reads across %d locales")
      :format(l10nBlocks, l10nResolved, #config.locales))
  end

  say(("[%s] %s: %d entities, %d fields, %d errors, %.1fs")
    :format(report.errors == 0 and "PASS" or "FAIL", flavor.name,
            report.entities, report.fields, report.errors, os.clock() - started))
  return report.errors
end

--------------------------------------------------------------------------------------------
-- Driver
--------------------------------------------------------------------------------------------

local totalErrors = 0
for _, build in ipairs(artifact.select(opts.flavors, opts.tocDir)) do
  totalErrors = totalErrors + verifyFlavor(build.flavor, build.toc)
  collectgarbage()
end

os.exit(totalErrors == 0 and 0 or 1)
