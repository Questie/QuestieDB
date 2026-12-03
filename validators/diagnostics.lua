-- Contributor-facing explanations, not validation decisions.
-- Read by domain: rule wording, labels/values, spawn findings, entity relationships, chain step versions,
-- report assembly.
-- Stable baseline keys remain owned by validators/run.lua.
local serialize = dofile("generator/serialize.lua")
local config = dofile("src/config.lua")
local diagnostics = {}

--------------------------------------------------------------------------------------------
-- Rule explanations: checked fields and their meaning stay together
--------------------------------------------------------------------------------------------

local rules = {
  -- Reciprocal quest starts and finishes.
  npcQuestStarts = {
    fields = {"questStarts"},
    why = "NPC.questStarts and Quest.startedBy[1] must name each other.",
    relatedQuestField = "startedBy",
  },
  npcQuestEnds = {
    fields = {"questEnds"},
    why = "NPC.questEnds and Quest.finishedBy[1] must name each other.",
    relatedQuestField = "finishedBy",
  },
  objectQuestStarts = {
    fields = {"questStarts"},
    why = "Object.questStarts and Quest.startedBy[2] must name each other.",
    relatedQuestField = "startedBy",
  },
  objectQuestEnds = {
    fields = {"questEnds"},
    why = "Object.questEnds and Quest.finishedBy[2] must name each other.",
    relatedQuestField = "finishedBy",
  },

  -- Referenced entities must exist in the same database.
  questStarters = {
    fields = {"startedBy"},
    why = "Every quest starter must exist in this database. NPC starters also need a name.",
  },
  questFinishers = {
    fields = {"finishedBy"},
    why = "Every quest finisher must exist in this database.",
  },
  objectives = {
    fields = {"objectives"},
    why = "Every NPC, object, item and kill-credit NPC named by a quest objective " ..
      "must exist in this database.",
  },

  -- Prerequisites, eligibility and quest hierarchy.
  requiredSourceItems = {
    fields = {"requiredSourceItems", "sourceItemId", "objectives"},
    why = "requiredSourceItems lists additional prerequisite items; " ..
      "it must not repeat sourceItemId or item-objective IDs.",
  },
  requiredRaces = {
    fields = {"requiredRaces"},
    why = "requiredRaces must be present and must not exceed this flavor's configured race-mask limit. " ..
      "Neutral 0 is allowed.",
  },
  preQuestExclusiveness = {
    fields = {"preQuestSingle", "preQuestGroup"},
    why = "A quest cannot use both prerequisite modes: preQuestSingle means any listed quest; " ..
      "preQuestGroup means all listed quests.",
  },
  parentChildQuestRelations = {
    fields = {"parentQuest", "childQuests"},
    why = "Parent and child quests must exist and their parentQuest/childQuests entries must agree.",
  },

  -- Coordinate containers differ; their routing explanation is shared below.
  npcSpawnAreaIds = {fields = {"spawns"}},
  objectSpawnAreaIds = {fields = {"spawns"}},
  questExtraObjectiveSpawnAreaIds = {fields = {"extraObjectives"}},
  questTriggerEndSpawnAreaIds = {fields = {"triggerEnd"}},

  -- Questie maps quest log rows by index.
  questExtraObjectiveRows = {
    fields = {"extraObjectives", "objectives", "triggerEnd"},
    why = "An extraObjective's index [4] names a quest log row. Past the rows objectives and triggerEnd describe, " ..
      "Questie lets the extraObjective describe that row, which must be the next one: rows cannot be skipped. " ..
      "Use 0 for an extraObjective that is shown until the quest is complete.",
  },
}

--------------------------------------------------------------------------------------------
-- Shared display mechanics: names, values and owning input paths
--------------------------------------------------------------------------------------------

local entityNames = {Npc = "NPC", Object = "Object", Item = "Item", Quest = "Quest"}
local referenceTypes = {
  npc = "Npc", object = "Object", item = "Item", quest = "Quest", queststart = "Quest", questend = "Quest",
}

local function entityLabel(context, entityType, id)
  local entry = context.loaded[entityType]
  local row = entry and entry.entities[id]
  local name = row and row[entry.meta.keys.name]
  local label = (entityNames[entityType] or entityType) .. " " .. id
  if not row then return label .. " (missing from this database)" end
  if not name then return label .. " (name is missing)" end
  if type(name) ~= "string" then return label .. " (name has unexpected type " .. type(name) .. ")" end
  return label .. " " .. serialize.quote(name)
end

local function areaLabel(context, area)
  local symbol
  for name, id in pairs(context.zoneIDs or {}) do
    if id == area and (not symbol or name < symbol) then symbol = name end
  end
  if not symbol then return "area " .. area .. " (no named zone constant)" end
  local name = symbol:lower():gsub("_", " "):gsub("(%a)([%w']*)", function(first, rest)
    return first:upper() .. rest
  end)
  name = name:gsub(" Of ", " of "):gsub(" The ", " the "):gsub(" And ", " and "):gsub(" In ", " in ")
  return name .. " (area " .. area .. ")"
end

local function supportPath(context, filename)
  for _, path in ipairs(config.supportFiles(context.flavor)) do
    if path:sub(-#filename) == filename then return path end
  end
  return "ZoneDB.private." .. filename:gsub("%.lua$", "")
end

local function fieldValue(context, entityType, id, field)
  local entry = context.loaded[entityType]
  local row = entry and entry.entities[id]
  return row and row[entry.meta.keys[field]]
end

-- A malformed display value must not hide the original finding.
local function display(value)
  local ok, shown = pcall(serialize.value, value)
  return ok and shown or ("<cannot display value: " .. tostring(shown) .. ">")
end

--------------------------------------------------------------------------------------------
-- Spawn findings: explain only the failing coordinate entries
--------------------------------------------------------------------------------------------

local function spawnDetails(context, entityType, id, field, areaList)
  local lines = {
    "  Problem: Questie cannot place these spawn locations on a map.",
    "  Why: Ordinary coordinates need an area-to-UiMap route. " ..
      "Dungeon markers {-1,-1} need usable outdoor entrances.",
  }
  local paths = {}
  local value = fieldValue(context, entityType, id, field)
  local describedAreas = {}

  for areaText in areaList:gmatch("%d+") do
    local area = tonumber(areaText)
    if not describedAreas[area] then
      describedAreas[area] = true
      lines[#lines + 1] = "  Location: " .. areaLabel(context, area)
      local function showPoints(points, fieldPath)
        if not points then return end
        local valid, explanation = context.canResolveSpawnArea(area, points)
        if valid then return end -- A neighboring objective may use valid markers in this same area.
        lines[#lines + 1] = "    Actual " .. fieldPath .. " = " .. display(points)
        lines[#lines + 1] = "    Problem: " .. (explanation or "No usable map or dungeon entrance route was found.")
      end

      -- Keep the three coordinate shapes visible at their point of use.
      if field == "spawns" then
        showPoints(value and value[area], "spawns[" .. area .. "]")
      elseif field == "triggerEnd" then
        showPoints(value and value[2] and value[2][area], "triggerEnd[2][" .. area .. "]")
      elseif field == "extraObjectives" then
        for index, objective in ipairs(value or {}) do
          showPoints(objective[1] and objective[1][area], "extraObjectives[" .. index .. "][1][" .. area .. "]")
        end
      end
    end
  end

  paths[supportPath(context, "areaIdToUiMapId.lua")] = true
  paths[supportPath(context, "dungeons.lua")] = true
  lines[#lines + 1] = "  Check: Verify the AreaID and coordinate frame. For dungeon markers, " ..
    "check dungeons[AreaID][4]. Do not invent a UiMap or add 0 to hide a missing route."
  return lines, paths
end

--------------------------------------------------------------------------------------------
-- Entity relationships: show the owner, then the referenced records and reciprocal fields
--------------------------------------------------------------------------------------------

local function entityDetails(context, checkName, entityType, id, rule, reason)
  local lines, paths = {}, {}
  local function inspect(entity)
    local entry = context.loaded[entity]
    if entry then paths[entry.path] = true end
  end
  local function showField(entity, entityId, field)
    lines[#lines + 1] = "  Actual " .. entityLabel(context, entity, entityId) .. "." .. field .. " = " ..
      display(fieldValue(context, entity, entityId, field))
    inspect(entity)
  end

  -- Translate the generic legacy reason without changing its stable finding key.
  local problem = reason == "entity" and "Both preQuestSingle and preQuestGroup contain prerequisites." or reason
  problem = problem:gsub("missing/hidden in the database", "missing from this database")
  lines[#lines + 1] = "  Problem: " .. problem
  if rule.why then lines[#lines + 1] = "  Why: " .. rule.why end
  for _, field in ipairs(rule.fields) do showField(entityType, id, field) end
  if checkName == "requiredRaces" then
    local maximum = 0
    for _, mask in pairs(context.raceKeys or {}) do maximum = maximum + mask end
    lines[#lines + 1] = "  Expected requiredRaces: present and no greater than " .. maximum ..
      " for " .. context.flavor.name
    paths["src/corrections/enum/expansions.lua"] = true
  end

  -- One related record may appear in several reason forms; show it once, never as its own owner.
  local seen = {}
  local function showReference(entity, referenceId)
    local key = entity .. ":" .. referenceId
    if seen[key] or (entity == entityType and referenceId == id) then return end
    seen[key] = true
    lines[#lines + 1] = "  Related: " .. entityLabel(context, entity, referenceId)
    inspect(entity)
    if entity == "Npc" and checkName == "questStarters" and reason:find("has no name", 1, true) then
      showField(entity, referenceId, "name")
    elseif entity == "Quest" and rule.relatedQuestField then
      showField(entity, referenceId, rule.relatedQuestField)
    elseif entity == "Quest" and checkName == "parentChildQuestRelations" then
      showField(entity, referenceId, "parentQuest")
      showField(entity, referenceId, "childQuests")
    end
  end

  -- Existing checks emit both "NPC 42" and "NPC starter 42" reference forms.
  for typeName, referenceId in reason:gmatch("([%a]+)%s+(%d+)") do
    local referenceType = referenceTypes[typeName:lower()]
    if referenceType then showReference(referenceType, tonumber(referenceId)) end
  end
  for typeName, role, referenceId in reason:gmatch("([%a]+)%s+([%a]+)%s+(%d+)") do
    local referenceType = referenceTypes[typeName:lower()]
    if referenceType and (role == "starter" or role == "finisher" or role == "objective") then
      showReference(referenceType, tonumber(referenceId))
    end
  end
  local parentId = reason:match("parentQuest is (%d+)") or reason:match("(%d+) is listing it")
  if parentId then showReference("Quest", tonumber(parentId)) end
  local itemId = checkName == "requiredSourceItems" and reason:match("requiredSourceItems:%s*(%d+)")
  if itemId then showReference("Item", tonumber(itemId)) end

  lines[#lines + 1] = "  Check: Verify the IDs and which relationship is correct before editing the affected fields."
  return lines, paths
end

--------------------------------------------------------------------------------------------
-- Chain step versions: what Questie does with the quest it follows to, and how to repair it
--------------------------------------------------------------------------------------------

-- Reason shape from Validators.checkChainStepVersions:
-- "<kind>: next quest <N> <leads to|fits|lists> quest(s) <IDs> for <characters>".
local function chainStepDetails(context, id, reason)
  local kind, nextText, listedText, characters =
    reason:match("^([^:]+): next quest (%d+) [%a ]- quests? ([%d, ]+) for (.+)$")
  local lines, paths = {}, {[context.loaded.Quest.path] = true}
  if not kind then
    lines[#lines + 1] = "  Problem: " .. reason
    lines[#lines + 1] = "  Check: The reason has an unknown shape; read Validators.checkChainStepVersions."
    return lines, paths
  end

  local nextId = tonumber(nextText)
  local listedIds = {}
  for listedId in listedText:gmatch("%d+") do listedIds[#listedIds + 1] = tonumber(listedId) end
  -- The Problem line names each quest by ID and name; the other lines refer to it by ID.
  local questRef, nextRef, takenRef = "quest " .. id, "quest " .. nextId, "quest " .. listedIds[1]
  local questLabel = entityLabel(context, "Quest", id)
  local nextLabel = entityLabel(context, "Quest", nextId)
  local takenLabel = entityLabel(context, "Quest", listedIds[1])
  local followed = "  Problem: For " .. characters .. ", Questie follows " .. questLabel .. " to " .. takenLabel ..
    " instead of its next quest, " .. nextLabel .. ". The next quest is not for them, and " .. takenRef ..
    " is the first quest in its exclusiveTo that is."
  local effect = "  Effect: Those characters see " .. takenRef .. " as the next quest after " .. questRef ..
    " in the map tooltip and the Journey chain. Questie also treats " .. takenRef .. " being completed or in " ..
    "the quest log as \"later quest done\" for " .. questRef .. ", which can hide " .. questRef .. "."
  -- The check ignores Questie's hidden quests, so it cannot judge the quest Questie takes instead.
  local hiddenNote = "If Questie hides " .. takenRef .. " in this flavor, players are not sent to it: Questie " ..
    "takes the next fitting quest in that exclusiveTo instead, if any, which this check does not judge."
  -- exclusiveTo also decides which quests Questie offers, so an entry can be right for that and wrong here.
  local removalNote = "Remove " .. takenRef .. " from the exclusiveTo of " .. nextRef .. " only if it does not " ..
    "exclude " .. nextRef .. " in game: Questie also uses exclusiveTo to decide which quests to offer."

  if kind == "not a version of the step" then
    lines[#lines + 1] = followed
    lines[#lines + 1] = "  Why: Quest " .. listedIds[1] .. " is not a class/race version of the step of " ..
      nextRef .. ". Their class/race audiences overlap (a 0 or missing mask means everyone), so some " ..
      "characters can be offered both. It is some other quest that excludes " .. nextRef .. "."
    lines[#lines + 1] = effect
    lines[#lines + 1] = "  Fix: If " .. questRef .. " should not be for those characters, narrow its " ..
      "requiredClasses or requiredRaces. Otherwise give the step of " .. nextRef .. " a version for them, " ..
      "whose audience does not overlap that of " .. nextRef .. ", and list it before " .. takenRef ..
      " in the exclusiveTo of " .. nextRef .. ". " .. removalNote .. " " .. hiddenNote
  elseif kind == "from another chain step" then
    lines[#lines + 1] = followed
    if listedIds[1] == id then
      lines[#lines + 1] = "  Why: Quest " .. id .. " is itself listed in the exclusiveTo of " .. nextRef ..
        ", so Questie takes it as its own next quest. The quest that leads to a step is not a version of it."
    else
      lines[#lines + 1] = "  Why: Quest " .. listedIds[1] .. " belongs to another step of the chain: its " ..
        "preQuestSingle names neither " .. questRef .. " nor any quest in the preQuestSingle of " .. nextRef ..
        ". A mistyped exclusiveTo ID usually causes this, such as a later step's quest listed in place of a " ..
        "version of this step."
    end
    lines[#lines + 1] = effect
    lines[#lines + 1] = "  Fix: Correct the mistyped ID in the exclusiveTo of " .. nextRef .. " to the version " ..
      "of that step for those characters. If the nextQuestInChain of " .. questRef .. " or the preQuestSingle " ..
      "of " .. takenRef .. " is what is wrong, fix that instead. " .. removalNote .. " " .. hiddenNote
  elseif kind == "ambiguous versions" then
    local fitting = {}
    for index, listedId in ipairs(listedIds) do fitting[index] = entityLabel(context, "Quest", listedId) end
    lines[#lines + 1] = "  Problem: For " .. characters .. ", more than one quest in the exclusiveTo of " ..
      nextLabel .. ", the next quest after " .. questLabel .. ", fits: " .. table.concat(fitting, ", ") ..
      ". Questie takes " .. takenRef .. " only because it is listed first."
    lines[#lines + 1] = "  Why: The versions of one chain step should have class/race audiences that do not " ..
      "overlap, so exactly one fits each character. Here list order decides, and reordering the exclusiveTo " ..
      "of " .. nextRef .. " would silently change which quest those characters get."
    lines[#lines + 1] = "  Effect: Those characters see " .. takenRef .. " as the next quest after " .. questRef ..
      " in the map tooltip and the Journey chain, and only " .. takenRef .. " being completed or in the quest " ..
      "log counts as \"later quest done\" for " .. questRef .. ", which can hide it. That is right only if " ..
      takenRef .. " is their version; completing another fitting version does not count."
    lines[#lines + 1] = "  Fix: Make the versions' audiences disjoint (requiredClasses, requiredRaces), or order " ..
      "the exclusiveTo of " .. nextRef .. " deliberately so the right version comes first. If Questie hides all " ..
      "but one of them in this flavor, players are not affected."
  elseif kind == "missing exclusiveTo quest" then
    lines[#lines + 1] = "  Problem: The exclusiveTo of " .. nextLabel .. ", the next quest after " .. questLabel ..
      ", lists " .. takenLabel .. ". For " .. characters .. ", Questie walks past this ID while looking " ..
      "for their version of that step."
    lines[#lines + 1] = "  Why: The ID points nowhere, so the version intended for those characters may be " ..
      "missing. It is usually a typo, or a quest removed from this flavor."
    lines[#lines + 1] = "  Effect: Questie skips the ID. Those characters may see a different version as the " ..
      "next quest after " .. questRef .. ", or the chain stops there for them."
    lines[#lines + 1] = "  Fix: Correct or remove " .. takenRef .. " in the exclusiveTo of " .. nextRef .. "."
  else
    lines[#lines + 1] = "  Problem: " .. reason
  end

  -- The fields the rule reads, for the quest, its next quest and each quest named in the finding.
  local function showFields(questId, fields)
    for _, field in ipairs(fields) do
      lines[#lines + 1] = "  Actual " .. entityLabel(context, "Quest", questId) .. "." .. field .. " = " ..
        display(fieldValue(context, "Quest", questId, field))
    end
  end
  showFields(id, {"nextQuestInChain", "requiredClasses", "requiredRaces"})
  showFields(nextId, {"requiredClasses", "requiredRaces", "preQuestSingle", "exclusiveTo"})
  for _, listedId in ipairs(listedIds) do
    if context.loaded.Quest.entities[listedId] then
      showFields(listedId, {"requiredClasses", "requiredRaces", "preQuestSingle"})
    end
  end
  lines[#lines + 1] = "  If unsure, contact Logon."
  return lines, paths
end

--------------------------------------------------------------------------------------------
-- Report assembly: stable identity, domain explanation, then data origin and inspection paths
--------------------------------------------------------------------------------------------

---@param fingerprint string Existing check|Type:id|reason baseline key.
---@param context table Loaded entities, flavor, zone IDs, race keys and spawn-area predicate.
---@param status string NEW, KNOWN, or FINDING for console/report headings.
---@return string explanation
function diagnostics.format(fingerprint, context, status)
  local checkName, entityType, idText, reason = fingerprint:match("^([^|]+)|([^:|]+):(%d+)|(.+)$")
  if not checkName then return status .. ": " .. fingerprint end
  local id = tonumber(idText)
  local rule = rules[checkName] or {fields = {}}

  -- Domain-specific details do not interpret or modify the baseline comparison.
  local lines, paths
  local areaList = reason:match("^areaIds (.+)$")
  if areaList then
    lines, paths = spawnDetails(context, entityType, id, rule.fields[1], areaList)
  elseif checkName == "chainStepVersions" then
    lines, paths = chainStepDetails(context, id, reason)
  else
    lines, paths = entityDetails(context, checkName, entityType, id, rule, reason)
  end
  table.insert(lines, 1, status .. ": " .. context.flavor.name .. " " ..
    entityLabel(context, entityType, id) .. " [" .. checkName .. "]")
  local entry = context.loaded[entityType]
  if entry then paths[entry.path] = true end

  -- Corrected values need a raw-data comparison hint; raw-mode output must omit that claim.
  if not context.raw then
    paths[context.flavor.name == "Forever" and "src/corrections/Forever/" or "src/corrections/"] = true
    lines[#lines + 1] = "  These values include Static Corrections and Derived Passes; " ..
      "the raw file may not contain the value shown."
    lines[#lines + 1] = "  Compare raw data: lua5.1 validators/run.lua " .. context.flavor.name .. " --raw"
  end
  local sortedPaths = {}
  for path in pairs(paths) do sortedPaths[#sortedPaths + 1] = path end
  table.sort(sortedPaths)
  lines[#lines + 1] = "  Inspect: " .. table.concat(sortedPaths, ", ")
  lines[#lines + 1] = "  Finding key: " .. fingerprint
  return table.concat(lines, "\n")
end

return diagnostics
