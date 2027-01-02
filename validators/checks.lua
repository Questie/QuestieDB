-- validators/checks.lua
--
-- Cross-entity invariant checks, moved wholesale from Questie's `cli/validators.lua`, plus
-- QuestieDB's own checkChainStepVersions at the end.
--
-- The checks retain Questie's structure; spawn-area validation also accepts dungeon entrances.
-- The original opened with
-- `require("lfs")` to create its output directory, and `lfs` is a **C module**. Keeping the
-- generator and its tests dependency-free preserves the option of shipping a bare `lua` binary
-- for contributors, so the directory is created with `os.execute` instead and the output
-- location is settable rather than derived from `$PWD`.

local Validators = {}

Validators.outputDir = ".out/validators"

local ensureOutputDir = dofile("generator/lib.lua").mkdirp

--- Where diagnostic output is written, retained as a CI artifact for triage.
function Validators.SetOutputDir(path)
  Validators.outputDir = path
  ensureOutputDir(path)
end

ensureOutputDir(Validators.outputDir)

--- Questie's drivers run one check per process and call `os.exit(1)` the moment one fails, so a
--- failing run reports the first problem and stops. Here all of a flavor's checks run in
--- one process and the whole picture is wanted, so the exits became a flag the driver reads and
--- clears between checks. `validators/run.lua` still exits non-zero overall.
Validators.failed = false

---@param t1 table<number, number>
---@param t2 table<number, number>
---@return boolean
local function tableContainsAll(t1, t2)
    local t1Set = {}
    for _, v in ipairs(t1) do
        t1Set[v] = true
    end
    for _, v in ipairs(t2) do
        if not t1Set[v] then
            return false
        end
    end
    return true
end

---@param t table<number, any>
---@param f? fun(a: any, b: any): boolean
---@return fun(): number, any
local function pairsByKeys(t, f)
    local a = {}
    for n in pairs(t) do
        table.insert(a, n)
    end
    table.sort(a, f)
    local i = 0
    local iter = function()
        i = i + 1
        if a[i] == nil then
            return nil
        else
            return a[i], t[a[i]]
        end
    end
    return iter
end

local function openCorrectionFile(filename)
    local path = Validators.outputDir .. "/" .. filename
    local file, message = io.open(path, "w")
    assert(file, "Cannot write suggested corrections to " .. path .. ": " .. tostring(message))
    return file
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<QuestId, string>
function Validators.checkRequiredSourceItems(quests, questKeys)
    print("\n\27[36mSearching for sourceItemId and itemObjectiveId entries in quest.requiredSourceItems...\27[0m")
    local matchingQuests = {}
    for questId, questData in pairs(quests) do
        local sourceItemId = questData[questKeys.sourceItemId]
        local requiredSourceItems = questData[questKeys.requiredSourceItems]
        if sourceItemId and requiredSourceItems then
            for index = 1, #requiredSourceItems do
                if requiredSourceItems[index] == sourceItemId then
                    matchingQuests[questId] = "sourceItemId in requiredSourceItems: " .. sourceItemId
                    break
                end
            end
        end

        local objectives = questData[questKeys.objectives]
        if requiredSourceItems and objectives and objectives[3] then
            for _, itemObjective in pairs(objectives[3]) do
                for index = 1, #requiredSourceItems do
                    if requiredSourceItems[index] == itemObjective[1] then
                        matchingQuests[questId] = "itemObjectiveId in requiredSourceItems: " .. itemObjective[1]
                        break
                    end
                end
            end
        end
    end

    local count = 0
    for _ in pairs(matchingQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with sourceItemId or itemObjectiveId in requiredSourceItems:\27[0m")
        for questId, reason in pairs(matchingQuests) do
            print("\27[31m- Quest " .. questId .. " (" .. reason .. ")\27[0m")
        end

        Validators.failed = true
        return matchingQuests
    else
        print("\27[32mNo quests found with sourceItemId or itemObjectiveId in requiredSourceItems\27[0m")
        return nil
    end
end

local preQuestExclusions = {
    [30235] = true,
    [30236] = true,
    [30239] = true,
    [30277] = true,
    [30280] = true,
    [30296] = true,
    [30297] = true,
}

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<QuestId, string>
function Validators.checkPreQuestExclusiveness(quests, questKeys)
    print("\n\27[36mSearching for quests with preQuestSingle and preQuestGroup entries...\27[0m")
    local invalidQuests = {}
    for questId, questData in pairs(quests) do
        local preQuestSingle = questData[questKeys.preQuestSingle]
        local preQuestGroup = questData[questKeys.preQuestGroup]
        if preQuestSingle and next(preQuestSingle) and preQuestGroup and next(preQuestGroup) and (not preQuestExclusions[questId]) then
            invalidQuests[questId] = true
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with both preQuestSingle and preQuestGroup entries:\27[0m")
        for questId, _ in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. "\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with both preQuestSingle and preQuestGroup entries\27[0m")
        return nil
    end
end

---If a quest has a parent quest, then the parent quest must have the child quest in its childQuests list.
---This also must hold vice versa: If a quest has child quests, then each child quest must have the parent quest set.
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<QuestId, string>
function Validators.checkParentChildQuestRelations(quests, questKeys)
    print("\n\27[36mSearching for parent and child quest relations...\27[0m")
    local invalidQuests = {}
    for questId, questData in pairs(quests) do
        local parentQuestId = questData[questKeys.parentQuest]
        if parentQuestId and parentQuestId > 0 then
            local parentQuest = quests[parentQuestId]

            if (not parentQuest) then
                invalidQuests[questId] = "parent quest " .. parentQuestId .. " is missing/hidden in the database"
            elseif (not parentQuest[questKeys.childQuests]) then
                invalidQuests[parentQuestId] = "quest has no childQuests. " .. questId .. " is listing it as parent quest"
            else
                local found = false
                for _, childQuestId in pairs(parentQuest[questKeys.childQuests]) do
                    if childQuestId == questId then
                        found = true
                        break
                    end
                end

                if (not found) then
                    invalidQuests[parentQuestId] = "quest " .. questId .. " is missing in childQuests list"
                end
            end
        end

        local childQuests = questData[questKeys.childQuests]
        if childQuests then
            for _, childQuestId in pairs(childQuests) do
                local childQuest = quests[childQuestId]
                if (not childQuest) then
                    invalidQuests[childQuestId] = "quest is missing/hidden in the database. parentQuest is " .. questId
                elseif (not childQuest[questKeys.parentQuest]) then
                    invalidQuests[childQuestId] = "quest has no parentQuest. " .. questId .. " is listing it as child quest"
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with invalid parent and child quest relations:\27[0m")
        for questId, reason in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. " (" .. reason .. ")\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with invalid parent and child quest relations\27[0m")
        return nil
    end
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param npcs table<NpcId, NPC>
---@param npcKeys DatabaseNpcKeys
---@param objects table<ObjectId, Object>
---@param items table<ItemId, Item>
---@return table<QuestId, string>
function Validators.checkQuestStarters(quests, questKeys, npcs, npcKeys, objects, items)
    print("\n\27[36mSearching for quest starters...\27[0m")
    local invalidQuests = {}
    for questId, questData in pairs(quests) do
        local startedBy = questData[questKeys.startedBy]
        if startedBy then
            for _, npcStarter in pairs(startedBy[1] or {}) do
                if not npcs[npcStarter] then
                    invalidQuests[questId] = "NPC starter " .. npcStarter .. " is missing in the database"
                elseif (not npcs[npcStarter][npcKeys.name]) then
                    invalidQuests[questId] = "NPC starter " .. npcStarter .. " has no name"
                end
            end
            for _, objectStarter in pairs(startedBy[2] or {}) do
                if not objects[objectStarter] then
                    invalidQuests[questId] = "Object starter " .. objectStarter .. " is missing in the database"
                end
            end
            for _, itemStarter in pairs(startedBy[3] or {}) do
                if not items[itemStarter] then
                    invalidQuests[questId] = "Item starter " .. itemStarter .. " is missing in the database"
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with invalid quest starters:\27[0m")
        for questId, reason in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. " (" .. reason .. ")\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with invalid quest starters\27[0m")
        return nil
    end
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param npcs table<NpcId, NPC>
---@param objects table<ObjectId, Object>
---@return table<QuestId, string>
function Validators.checkQuestFinishers(quests, questKeys, npcs, objects)
    print("\n\27[36mSearching for quest finishers...\27[0m")
    local invalidQuests = {}
    for questId, questData in pairs(quests) do
        local finishedBy = questData[questKeys.finishedBy]
        if finishedBy then
            for _, npcFinisher in pairs(finishedBy[1] or {}) do
                if not npcs[npcFinisher] then
                    invalidQuests[questId] = "NPC finisher " .. npcFinisher .. " is missing in the database"
                end
            end
            for _, objectFinisher in pairs(finishedBy[2] or {}) do
                if not objects[objectFinisher] then
                    invalidQuests[questId] = "Object finisher " .. objectFinisher .. " is missing in the database"
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with invalid quest finishers:\27[0m")
        for questId, reason in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. " (" .. reason .. ")\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with invalid quest finishers\27[0m")
        return nil
    end
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param npcs table<NpcId, NPC>
---@param objects table<ObjectId, Object>
---@param items table<ItemId, Item>
---@return table<QuestId, string>
function Validators.checkObjectives(quests, questKeys, npcs, objects, items)
    print("\n\27[36mSearching for invalid quest objectives...\27[0m")
    local invalidQuests = {}
    for questId, questData in pairs(quests) do
        local objectives = questData[questKeys.objectives]
        if objectives then
            for _, npcObjective in pairs(objectives[1] or {}) do
                local npcId = npcObjective[1]
                if not npcs[npcId] then
                    if not invalidQuests[questId] then
                        invalidQuests[questId] = {}
                    end
                    table.insert(invalidQuests[questId], "NPC objective " .. npcId .. " is missing in the database")
                end
            end
            for _, objectObjective in pairs(objectives[2] or {}) do
                local objectId = objectObjective[1]
                if not objects[objectId] then
                    if not invalidQuests[questId] then
                        invalidQuests[questId] = {}
                    end
                    table.insert(invalidQuests[questId], "Object objective " .. objectId .. " is missing in the database")
                end
            end
            for _, itemObjective in pairs(objectives[3] or {}) do
                local itemId = itemObjective[1]
                if not items[itemId] then
                    if not invalidQuests[questId] then
                        invalidQuests[questId] = {}
                    end
                    table.insert(invalidQuests[questId], "Item objective " .. itemId .. " is missing in the database")
                end
            end
            for _, killCreditObjective in pairs(objectives[5] or {}) do
                for _, npcId in pairs(killCreditObjective[1]) do
                    if not npcs[npcId] then
                        if not invalidQuests[questId] then
                            invalidQuests[questId] = {}
                        end
                        table.insert(invalidQuests[questId], "NPC " .. npcId .. " for killCredit objective is missing in the database")
                    end
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with invalid objectives:\27[0m")
        for questId, reasons in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with invalid objectives\27[0m")
        return nil
    end
end

---@param npcs table<NpcId, NPC>
---@param npcKeys DatabaseNpcKeys
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<NpcId, string>, table<NpcId, QuestId[]>
function Validators.checkNpcQuestStarts(npcs, npcKeys, quests, questKeys)
    print("\n\27[36mSearching for invalid questStarts in NPCs...\27[0m")

    local invalidQuestStarts = {}
    local targetQuestStarts = {}
    for questId, questData in pairs(quests) do
        local startedBy = questData[questKeys.startedBy]
        if startedBy then
            for _, npcStarterId in pairs(startedBy[1] or {}) do
                if not targetQuestStarts[npcStarterId] then
                    targetQuestStarts[npcStarterId] = {}
                end
                table.insert(targetQuestStarts[npcStarterId], questId)

                local npc = assert(npcs[npcStarterId], "Quest " .. questId .. " lists NPC " .. npcStarterId ..
                    " in startedBy[1], but npcData[" .. npcStarterId .. "] is missing. Check the quest starter ID or the missing NPC entry.")
                local npcQuestStarters = npc[npcKeys.questStarts]

                local starterFound = false
                for _, starterQuestId in pairs(npcQuestStarters or {}) do
                    if starterQuestId == questId then
                        starterFound = true
                        break
                    end
                end

                if (not starterFound) then
                    if not invalidQuestStarts[npcStarterId] then
                        invalidQuestStarts[npcStarterId] = {}
                    end
                    table.insert(invalidQuestStarts[npcStarterId], "quest " .. questId .. " is missing in questStarts")
                end
            end
        end
    end

    for npcId, npcData in pairs(npcs) do
        local questStarts = npcData[npcKeys.questStarts]
        if questStarts then
            for _, questId in ipairs(questStarts) do
                if not quests[questId] then
                    if not invalidQuestStarts[npcId] then
                        invalidQuestStarts[npcId] = {}
                    end
                    table.insert(invalidQuestStarts[npcId], "questStart " .. questId .. " is not in the database")
                    if not targetQuestStarts[npcId] then
                        targetQuestStarts[npcId] = {}
                    end
                else
                    local startedBy = quests[questId][questKeys.startedBy]
                    if startedBy then
                        local startEntryCorrect = false
                        for _, npcStarterId in pairs(startedBy[1] or {}) do
                            if npcStarterId == npcId then
                                startEntryCorrect = true
                                break
                            end
                        end

                        if not startEntryCorrect then
                            if not invalidQuestStarts[npcId] then
                                invalidQuestStarts[npcId] = {}
                            end
                            table.insert(invalidQuestStarts[npcId], "quest " .. questId .. " is not started by this NPC")
                        end
                    end
                end
            end

            -- Check if the NPCs questStarts match with the targetQuestStarts given by the quests.
            -- If they do match, then remove the NPC from targetQuestStarts, otherwise do nothing.
            if targetQuestStarts[npcId] then
                -- TODO: Fix tableContainsAll to correctly compare tables.
                if tableContainsAll(questStarts, targetQuestStarts[npcId]) and tableContainsAll(targetQuestStarts[npcId], questStarts) then
                    -- Remove the NPC from targetQuestStarts, because it matches the questStarts.
                    targetQuestStarts[npcId] = nil
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuestStarts) do count = count + 1 end

    if count > 0 then
        local correctionFile = openCorrectionFile("npcQuestStartsCorrections.lua")
        correctionFile:write("return {\n")

        print("\27[31mFound " .. count .. " NPCs with invalid questStarts:\27[0m")
        for npcId, reasons in pairsByKeys(invalidQuestStarts) do
            print("\27[31m- NPC " .. npcId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")

            table.sort(targetQuestStarts[npcId] or {})
            local correctionString = "[" .. npcId .. "] = { -- " .. npcs[npcId][npcKeys.name] .. "\n            [npcKeys.questStarts] = {" .. table.concat(targetQuestStarts[npcId] or {}, ",") .. "},\n        },"
            correctionFile:write("        " .. correctionString .. "\n")
        end
        correctionFile:write("}\n")
        correctionFile:close()

        Validators.failed = true
        return invalidQuestStarts, targetQuestStarts
    else
        print("\27[32mNo NPCs found with invalid questStarts\27[0m")
        return nil, nil
    end
end

---@param npcs table<NpcId, NPC>
---@param npcKeys DatabaseNpcKeys
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<NpcId, string>
function Validators.checkNpcQuestEnds(npcs, npcKeys, quests, questKeys)
    print("\n\27[36mSearching for invalid questEnds in NPCs...\27[0m")

    local invalidQuestEnds = {}
    local targetQuestEnds = {}
    for questId, questData in pairs(quests) do
        local finishedBy = questData[questKeys.finishedBy]
        if finishedBy then
            for _, npcEnderId in pairs(finishedBy[1] or {}) do
                if not targetQuestEnds[npcEnderId] then
                    targetQuestEnds[npcEnderId] = {}
                end
                table.insert(targetQuestEnds[npcEnderId], questId)

                local npcEnder = npcs[npcEnderId]
                if npcEnder then
                    local npcQuestEnds = npcEnder[npcKeys.questEnds]

                    local enderFound = false
                    for _, enderQuestId in pairs(npcQuestEnds or {}) do
                        if enderQuestId == questId then
                            enderFound = true
                            break
                        end
                    end

                    if (not enderFound) then
                        if not invalidQuestEnds[npcEnderId] then
                            invalidQuestEnds[npcEnderId] = {}
                        end
                        table.insert(invalidQuestEnds[npcEnderId], "quest " .. questId .. " is missing in questEnds")
                    end
                end
            end
        end
    end

    for npcId, npcData in pairs(npcs) do
        local questEnds = npcData[npcKeys.questEnds]
        if questEnds then
            for _, questId in ipairs(questEnds) do
                if not quests[questId] then
                    if not invalidQuestEnds[npcId] then
                        invalidQuestEnds[npcId] = {}
                    end
                    table.insert(invalidQuestEnds[npcId], "questEnd " .. questId .. " is not in the database")
                    if not targetQuestEnds[npcId] then
                        targetQuestEnds[npcId] = {}
                    end
                else
                    local finishedBy = quests[questId][questKeys.finishedBy]
                    if finishedBy then
                        local endEntryCorrect = false
                        for _, npcFinisherId in pairs(finishedBy[1] or {}) do
                            if npcFinisherId == npcId then
                                endEntryCorrect = true
                                break
                            end
                        end

                        if not endEntryCorrect then
                            if not invalidQuestEnds[npcId] then
                                invalidQuestEnds[npcId] = {}
                            end
                            table.insert(invalidQuestEnds[npcId], "quest " .. questId .. " is not finished by this NPC")
                        end
                    end
                end
            end

            -- Check if the NPCs questStarts match with the targetQuestEnds given by the quests.
            -- If they do match, then remove the NPC from targetQuestEnds, otherwise do nothing.
            if targetQuestEnds[npcId] then
                -- TODO: Fix tableContainsAll to correctly compare tables.
                if tableContainsAll(questEnds, targetQuestEnds[npcId]) and tableContainsAll(targetQuestEnds[npcId], questEnds) then
                    -- Remove the NPC from targetQuestEnds, because it matches the questStarts.
                    targetQuestEnds[npcId] = nil
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuestEnds) do count = count + 1 end

    if count > 0 then
        local correctionFile = openCorrectionFile("npcQuestEndsCorrections.lua")
        correctionFile:write("return {\n")

        print("\27[31mFound " .. count .. " NPCs with invalid questEnds:\27[0m")
        for npcId, reasons in pairsByKeys(invalidQuestEnds) do
            print("\27[31m- NPC " .. npcId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")

            table.sort(targetQuestEnds[npcId] or {})
            local correctionString = "[" .. npcId .. "] = { -- " .. npcs[npcId][npcKeys.name] .. "\n            [npcKeys.questEnds] = {" .. table.concat(targetQuestEnds[npcId] or {}, ",") .. "},\n        },"
            correctionFile:write("        " .. correctionString .. "\n")
        end
        correctionFile:write("}\n")
        correctionFile:close()

        Validators.failed = true
        return invalidQuestEnds, targetQuestEnds
    else
        print("\27[32mNo NPCs found with invalid questEnds\27[0m")
        return nil, nil
    end
end

---@param objects table<ObjectId, Object>
---@param objectKeys DatabaseObjectKeys
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<ObjectId, string>, table<ObjectId, QuestId[]>
function Validators.checkObjectQuestStarts(objects, objectKeys, quests, questKeys)
    print("\n\27[36mSearching for invalid questStarts in objects...\27[0m")

    local invalidQuestStarts = {}
    local targetQuestStarts = {}
    for questId, questData in pairs(quests) do
        local startedBy = questData[questKeys.startedBy]
        if startedBy then
            for _, objectStarterId in pairs(startedBy[2] or {}) do
                if not targetQuestStarts[objectStarterId] then
                    targetQuestStarts[objectStarterId] = {}
                end
                table.insert(targetQuestStarts[objectStarterId], questId)

                local object = assert(objects[objectStarterId], "Quest " .. questId .. " lists Object " .. objectStarterId ..
                    " in startedBy[2], but objectData[" .. objectStarterId .. "] is missing. Check the quest starter ID or the missing object entry.")
                local objectQuestStarters = object[objectKeys.questStarts]

                local starterFound = false
                for _, starterQuestId in pairs(objectQuestStarters or {}) do
                    if starterQuestId == questId then
                        starterFound = true
                        break
                    end
                end

                if (not starterFound) then
                    if not invalidQuestStarts[objectStarterId] then
                        invalidQuestStarts[objectStarterId] = {}
                    end
                    table.insert(invalidQuestStarts[objectStarterId], "quest " .. questId .. " is missing in questStarts")
                end
            end
        end
    end

    for objectId, objectData in pairs(objects) do
        local questStarts = objectData[objectKeys.questStarts]
        if questStarts then
            for _, questId in ipairs(questStarts) do
                if not quests[questId] then
                    if not invalidQuestStarts[objectId] then
                        invalidQuestStarts[objectId] = {}
                    end
                    table.insert(invalidQuestStarts[objectId], "questStart " .. questId .. " is not in the database")
                    if not targetQuestStarts[objectId] then
                        targetQuestStarts[objectId] = {}
                    end
                else
                    local startedBy = quests[questId][questKeys.startedBy]
                    if startedBy then
                        local startEntryCorrect = false
                        for _, objectStarterId in pairs(startedBy[2] or {}) do
                            if objectStarterId == objectId then
                                startEntryCorrect = true
                                break
                            end
                        end

                        if not startEntryCorrect then
                            if not invalidQuestStarts[objectId] then
                                invalidQuestStarts[objectId] = {}
                            end
                            table.insert(invalidQuestStarts[objectId], "quest " .. questId .. " is not started by this object")
                        end
                    end
                end
            end

            -- Check if the objects questStarts match with the targetQuestStarts given by the quests.
            -- If they do match, then remove the object from targetQuestStarts, otherwise do nothing.
            if targetQuestStarts[objectId] then
                -- TODO: Fix tableContainsAll to correctly compare tables.
                if tableContainsAll(questStarts, targetQuestStarts[objectId]) and tableContainsAll(targetQuestStarts[objectId], questStarts) then
                    -- Remove the object from targetQuestStarts, because it matches the questStarts.
                    targetQuestStarts[objectId] = nil
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuestStarts) do count = count + 1 end

    if count > 0 then
        local correctionFile = openCorrectionFile("objectQuestStartsCorrections.lua")
        correctionFile:write("return {\n")

        print("\27[31mFound " .. count .. " objects with invalid questStarts:\27[0m")
        for objectId, reasons in pairsByKeys(invalidQuestStarts) do
            print("\27[31m- object " .. objectId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")

            table.sort(targetQuestStarts[objectId] or {})
            local correctionString = "[" .. objectId .. "] = { -- " .. objects[objectId][objectKeys.name] .. "\n            [objectKeys.questStarts] = {" .. table.concat(targetQuestStarts[objectId] or {}, ",") .. "},\n        },"
            correctionFile:write("        " .. correctionString .. "\n")
        end
        correctionFile:write("}\n")
        correctionFile:close()

        Validators.failed = true
        return invalidQuestStarts, targetQuestStarts
    else
        print("\27[32mNo objects found with invalid questStarts\27[0m")
        return nil, nil
    end
end

---@param objects table<ObjectId, Object>
---@param objectKeys DatabaseObjectKeys
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<NpcId, string>
function Validators.checkObjectQuestEnds(objects, objectKeys, quests, questKeys)
    print("\n\27[36mSearching for invalid questEnds in objects...\27[0m")

    local invalidQuestEnds = {}
    local targetQuestEnds = {}
    for questId, questData in pairs(quests) do
        local finishedBy = questData[questKeys.finishedBy]
        if finishedBy then
            for _, objectEnderId in pairs(finishedBy[2] or {}) do
                if not targetQuestEnds[objectEnderId] then
                    targetQuestEnds[objectEnderId] = {}
                end
                table.insert(targetQuestEnds[objectEnderId], questId)

                local objectEnder = objects[objectEnderId]
                if objectEnder then
                    local objectQuestEnds = objectEnder[objectKeys.questEnds]

                    local enderFound = false
                    for _, enderQuestId in pairs(objectQuestEnds or {}) do
                        if enderQuestId == questId then
                            enderFound = true
                            break
                        end
                    end

                    if (not enderFound) then
                        if not invalidQuestEnds[objectEnderId] then
                            invalidQuestEnds[objectEnderId] = {}
                        end
                        table.insert(invalidQuestEnds[objectEnderId], "quest " .. questId .. " is missing in questEnds")
                    end
                end
            end
        end
    end

    for objectId, objectData in pairs(objects) do
        local questEnds = objectData[objectKeys.questEnds]
        if questEnds then
            for _, questId in ipairs(questEnds) do
                if not quests[questId] then
                    if not invalidQuestEnds[objectId] then
                        invalidQuestEnds[objectId] = {}
                    end
                    table.insert(invalidQuestEnds[objectId], "questEnd " .. questId .. " is not in the database")
                    if not targetQuestEnds[objectId] then
                        targetQuestEnds[objectId] = {}
                    end
                else
                    local finishedBy = quests[questId][questKeys.finishedBy]
                    if finishedBy then
                        local endEntryCorrect = false
                        for _, objectFinisherId in pairs(finishedBy[2] or {}) do
                            if objectFinisherId == objectId then
                                endEntryCorrect = true
                                break
                            end
                        end

                        if not endEntryCorrect then
                            if not invalidQuestEnds[objectId] then
                                invalidQuestEnds[objectId] = {}
                            end
                            table.insert(invalidQuestEnds[objectId], "quest " .. questId .. " is not finished by this object")
                        end
                    end
                end
            end

            -- Check if the NPCs questStarts match with the targetQuestEnds given by the quests.
            -- If they do match, then remove the NPC from targetQuestEnds, otherwise do nothing.
            if targetQuestEnds[objectId] then
                -- TODO: Fix tableContainsAll to correctly compare tables.
                if tableContainsAll(questEnds, targetQuestEnds[objectId]) and tableContainsAll(targetQuestEnds[objectId], questEnds) then
                    -- Remove the NPC from targetQuestEnds, because it matches the questStarts.
                    targetQuestEnds[objectId] = nil
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuestEnds) do count = count + 1 end

    if count > 0 then
        local correctionFile = openCorrectionFile("objectQuestEndsCorrections.lua")
        correctionFile:write("return {\n")

        print("\27[31mFound " .. count .. " objects with invalid questEnds:\27[0m")
        for objectId, reasons in pairsByKeys(invalidQuestEnds) do
            print("\27[31m- object " .. objectId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")

            table.sort(targetQuestEnds[objectId] or {})
            local correctionString = "[" .. objectId .. "] = { -- " .. objects[objectId][objectKeys.name] .. "\n            [objectKeys.questEnds] = {" .. table.concat(targetQuestEnds[objectId] or {}, ",") .. "},\n        },"
            correctionFile:write("        " .. correctionString .. "\n")
        end
        correctionFile:write("}\n")
        correctionFile:close()

        Validators.failed = true
        return invalidQuestEnds, targetQuestEnds
    else
        print("\27[32mNo NPCs found with invalid questEnds\27[0m")
        return nil, nil
    end
end

local FREQUENCY_FLAGS = { { "daily", 4096 }, { "weekly", 32768 }, { "monthly", 65536 } }

---A quest with a daily, weekly or monthly questFlag must also carry the REPEATABLE special flag.
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<QuestId, string>?
function Validators.checkFrequencyQuestsRepeatable(quests, questKeys)
    print("\n\27[36mSearching for daily/weekly/monthly quests that are not repeatable...\27[0m")
    local invalidQuests = {}

    for questId, questData in pairs(quests) do
        local questFlags = questData[questKeys.questFlags] or 0
        local specialFlags = questData[questKeys.specialFlags] or 0
        if specialFlags % 2 ~= 1 then
            for _, frequency in ipairs(FREQUENCY_FLAGS) do
                if math.floor(questFlags / frequency[2]) % 2 == 1 then
                    invalidQuests[questId] = frequency[1] .. " quest without the repeatable special flag"
                    break
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " daily/weekly/monthly quests that are not repeatable:\27[0m")
        for questId, reason in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. " (" .. reason .. ")\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo daily/weekly/monthly quests found without the repeatable special flag\27[0m")
        return nil
    end
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param raceKeys RaceKeys
---@return table<QuestId, string>
function Validators.checkRequiredRaces(quests, questKeys, raceKeys)
    print("\n\27[36mSearching for quests with invalid requiredRaces entries...\27[0m")
    local invalidQuests = {}

    -- sum of all race IDs which is theoretically the highest combination value that can be used
    local highestPossibleRaceCombination = 0
    for _, raceId in pairs(raceKeys) do
        highestPossibleRaceCombination = highestPossibleRaceCombination + raceId
    end

    for questId, questData in pairs(quests) do
        local requiredRaces = questData[questKeys.requiredRaces]
        if not requiredRaces then
            invalidQuests[questId] = "no requiredRaces entry"
        elseif requiredRaces > highestPossibleRaceCombination then
            invalidQuests[questId] = "requiredRaces is too high"
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with invalid requiredRaces entries:\27[0m")
        for questId, reason in pairs(invalidQuests) do
            print("\27[31m- Quest " .. questId .. " (" .. reason .. ")\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with invalid requiredRaces entries\27[0m")
        return nil
    end
end

---@param npcs table<NpcId, Npc>
---@param npcKeys DatabaseNpcKeys
---@param canResolveSpawnArea fun(areaId: AreaId, points: table): boolean
---@return table<NpcId, AreaId[]>|nil
function Validators.checkNpcSpawnAreaIds(npcs, npcKeys, canResolveSpawnArea)
    print("\n\27[36mSearching for NPC spawns with areaIds not handled by GetUiMapIdByAreaId...\27[0m")
    local invalidNpcs = {}

    for npcId, npcData in pairs(npcs) do
        local spawns = npcData[npcKeys.spawns]
        if spawns then
            local unknownAreaIds = {}
            for areaId, points in pairs(spawns) do
                if (not canResolveSpawnArea(areaId, points)) then
                    table.insert(unknownAreaIds, areaId)
                end
            end
            if #unknownAreaIds > 0 then
                table.sort(unknownAreaIds)
                invalidNpcs[npcId] = unknownAreaIds
            end
        end
    end

    local count = 0
    for _ in pairs(invalidNpcs) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " NPCs with spawn areaIds not handled by GetUiMapIdByAreaId:\27[0m")
        for npcId, areaIds in pairsByKeys(invalidNpcs) do
            local npcName = npcs[npcId] and npcs[npcId][npcKeys.name] or "unknown"
            print("\27[31m- NPC " .. npcId .. " (" .. tostring(npcName) .. "): areaIds " .. table.concat(areaIds, ", ") .. "\27[0m")
        end

        Validators.failed = true
        return invalidNpcs
    else
        print("\27[32mNo NPCs found with unhandled spawn areaIds\27[0m")
        return nil
    end
end

---@param objects table<ObjectId, Object>
---@param objectKeys DatabaseObjectKeys
---@param canResolveSpawnArea fun(areaId: AreaId, points: table): boolean
---@return table<ObjectId, AreaId[]>|nil
function Validators.checkObjectSpawnAreaIds(objects, objectKeys, canResolveSpawnArea)
    print("\n\27[36mSearching for object spawns with areaIds not handled by GetUiMapIdByAreaId...\27[0m")
    local invalidObjects = {}

    for objectId, objectData in pairs(objects) do
        local spawns = objectData[objectKeys.spawns]
        if spawns then
            local unknownAreaIds = {}
            for areaId, points in pairs(spawns) do
                if (not canResolveSpawnArea(areaId, points)) then
                    table.insert(unknownAreaIds, areaId)
                end
            end
            if #unknownAreaIds > 0 then
                table.sort(unknownAreaIds)
                invalidObjects[objectId] = unknownAreaIds
            end
        end
    end

    local count = 0
    for _ in pairs(invalidObjects) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " objects with spawn areaIds not handled by GetUiMapIdByAreaId:\27[0m")
        for objectId, areaIds in pairsByKeys(invalidObjects) do
            local objectName = objects[objectId] and objects[objectId][objectKeys.name] or "unknown"
            print("\27[31m- Object " .. objectId .. " (" .. tostring(objectName) .. "): areaIds " .. table.concat(areaIds, ", ") .. "\27[0m")
        end

        Validators.failed = true
        return invalidObjects
    else
        print("\27[32mNo objects found with unhandled spawn areaIds\27[0m")
        return nil
    end
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param canResolveSpawnArea fun(areaId: AreaId, points: table): boolean
---@return table<QuestId, AreaId[]>|nil
function Validators.checkQuestExtraObjectiveSpawnAreaIds(quests, questKeys, canResolveSpawnArea)
    print("\n\27[36mSearching for quest extraObjective spawnlists with areaIds not handled by GetUiMapIdByAreaId...\27[0m")
    local invalidQuests = {}

    for questId, questData in pairs(quests) do
        local extraObjectives = questData[questKeys.extraObjectives]
        if extraObjectives then
            local unknownAreaIds = {}
            for _, extraObjective in ipairs(extraObjectives) do
                local spawnlist = extraObjective[1]
                if spawnlist then
                    for areaId, points in pairs(spawnlist) do
                        if (not canResolveSpawnArea(areaId, points)) then
                            table.insert(unknownAreaIds, areaId)
                        end
                    end
                end
            end
            if #unknownAreaIds > 0 then
                table.sort(unknownAreaIds)
                invalidQuests[questId] = unknownAreaIds
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with extraObjective spawnlist areaIds not handled by GetUiMapIdByAreaId:\27[0m")
        for questId, areaIds in pairsByKeys(invalidQuests) do
            print("\27[31m- Quest " .. questId .. ": areaIds " .. table.concat(areaIds, ", ") .. "\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with unhandled extraObjective spawnlist areaIds\27[0m")
        return nil
    end
end

---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param canResolveSpawnArea fun(areaId: AreaId, points: table): boolean
---@return table<QuestId, AreaId[]>|nil
function Validators.checkQuestTriggerEndSpawnAreaIds(quests, questKeys, canResolveSpawnArea)
    print("\n\27[36mSearching for quest triggerEnd spawnlists with areaIds not handled by GetUiMapIdByAreaId...\27[0m")
    local invalidQuests = {}

    for questId, questData in pairs(quests) do
        local triggerEnd = questData[questKeys.triggerEnd]
        if triggerEnd then
            local spawnlist = triggerEnd[2]
            if spawnlist then
                local unknownAreaIds = {}
                for areaId, points in pairs(spawnlist) do
                    if (not canResolveSpawnArea(areaId, points)) then
                        table.insert(unknownAreaIds, areaId)
                    end
                end
                if #unknownAreaIds > 0 then
                    table.sort(unknownAreaIds)
                    invalidQuests[questId] = unknownAreaIds
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with triggerEnd spawnlist areaIds not handled by GetUiMapIdByAreaId:\27[0m")
        for questId, areaIds in pairsByKeys(invalidQuests) do
            print("\27[31m- Quest " .. questId .. ": areaIds " .. table.concat(areaIds, ", ") .. "\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with unhandled triggerEnd spawnlist areaIds\27[0m")
        return nil
    end
end

---Counts the quest log rows a quest's objectives and triggerEnd describe, one per entry as Questie's QuestieDB.GetQuest
---maps them. Their order does not matter here.
---@param questData table
---@param questKeys DatabaseQuestKeys
---@return integer rows
local function describedQuestLogRows(questData, questKeys)
    local rows = 0
    local objectives = questData[questKeys.objectives]
    if objectives then
        for _, kind in ipairs({1, 2, 3, 5, 6}) do
            for _, entry in pairs(objectives[kind] or {}) do
                if entry then rows = rows + 1 end
            end
        end
        if objectives[4] then rows = rows + 1 end
    end
    if questData[questKeys.triggerEnd] then rows = rows + 1 end
    return rows
end

---Questie maps quest log rows by index. Past the rows objectives and triggerEnd describe, an extraObjective with
---index [4] describes that row itself (Questie/Questie QuestieDB.GetQuest), but only when it is the next row:
---walking the list in order, a later index would skip rows, and Questie keeps it as a separate extraObjective.
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@return table<QuestId, string[]>|nil
function Validators.checkQuestExtraObjectiveRows(quests, questKeys)
    print("\n\27[36mSearching for quest extraObjectives that skip quest log rows...\27[0m")
    local invalidQuests = {}

    for questId, questData in pairs(quests) do
        local extraObjectives = questData[questKeys.extraObjectives]
        if extraObjectives then
            local rows = describedQuestLogRows(questData, questKeys)
            for position, extraObjective in ipairs(extraObjectives) do
                local index = extraObjective[4]
                if index == rows + 1 then
                    rows = index
                elseif index and index > rows then
                    invalidQuests[questId] = invalidQuests[questId] or {}
                    table.insert(invalidQuests[questId], "extraObjective " .. position .. " has index " .. index ..
                        ", but only " .. rows .. " quest log rows are described before it")
                end
            end
        end
    end

    local count = 0
    for _ in pairs(invalidQuests) do count = count + 1 end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests with extraObjectives that skip quest log rows:\27[0m")
        for questId, reasons in pairsByKeys(invalidQuests) do
            print("\27[31m- Quest " .. questId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found with extraObjectives that skip quest log rows\27[0m")
        return nil
    end
end

--------------------------------------------------------------------------------------------
-- Chain step versions
--------------------------------------------------------------------------------------------
--
-- Questie follows a quest chain for the player (Questie/Questie#8621): the next quest is
-- nextQuestInChain. If that one is for another class or race but the quest itself is for the
-- player, the first quest in its exclusiveTo, in list order, that is for the player's class and
-- race stands in for it. So one nextQuestInChain plus exclusiveTo siblings can describe a step
-- split into class/race versions, as in Tier 0.5: 8961 "Three Kings of Flame" leads to 8962
-- (Warrior, Mage), whose exclusiveTo lists the versions 8963-8965 for the other classes.

---@class PlayableTrait
---@field flag integer Single class bit or race flag, as quest masks use it.
---@field name string Display name, such as "Night Elf".

---@class PlayableCharacters
---@field classes PlayableTrait[] In flag order.
---@field races PlayableTrait[] In flag order.

---Whether a mask contains a single-bit flag. Uses arithmetic, as QuestiePlayer.HasRequiredRace
---does: Forever's Skyborne race flags lie above 32 bits, beyond 32-bit bit operations.
---@param mask integer
---@param flag integer
---@return boolean
local function hasFlag(mask, flag)
    return mask % (2 * flag) >= flag
end

---@param value integer
---@return boolean
local function isSingleFlag(value)
    local flag = 1
    while flag < value do flag = flag * 2 end
    return flag == value
end

---"NIGHT_ELF" -> "Night Elf"
---@param enumName string
---@return string
local function displayName(enumName)
    return (enumName:lower():gsub("_", " "):gsub("(%a)(%w*)", function(first, rest)
        return first:upper() .. rest
    end))
end

---@param traits PlayableTrait[]
---@return PlayableTrait[] traits
local function sortByFlag(traits)
    table.sort(traits, function(a, b) return a.flag < b.flag end)
    return traits
end

---The classes and races a character of this flavor can have, from QuestieDB's own enums.
---Races are the raceMaskById flags in the flavor's Alliance or Horde mask, so neutral Pandaren
---are left out. Classes are the single bits of the flavor's ALL_CLASSES, so Classic leaves out
---Death Knight and Monk. Which class/race pairs the game allows is not modelled: impossible
---pairs, such as a Classic Tauren Mage, are checked too.
---@param enum table src/corrections/enum/constants.lua
---@param flavor table An entry of config.flavors.
---@return PlayableCharacters
function Validators.PlayableCharacters(enum, flavor)
    local constants = enum.byExpansion[flavor.expansion]
    local raceKeys = constants.raceKeys
    -- Forever has no classKeys of its own; like src/api.lua, use its rules flavor's.
    local classKeys = constants.classKeys or enum.byExpansion[flavor.rules].classKeys

    local raceNames = {}
    for name, flag in pairs(raceKeys) do raceNames[flag] = name end
    local races = {}
    for raceId, flag in pairs(enum.raceMaskById) do
        if hasFlag(raceKeys.ALL_ALLIANCE, flag) or hasFlag(raceKeys.ALL_HORDE, flag) then
            local name = assert(raceNames[flag], ("%s raceKeys has no name for race %d (mask %.0f)")
                :format(flavor.name, raceId, flag))
            races[#races + 1] = { flag = flag, name = displayName(name) }
        end
    end

    local classes = {}
    for name, flag in pairs(classKeys) do
        if flag > 0 and isSingleFlag(flag) and hasFlag(classKeys.ALL_CLASSES, flag) then
            classes[#classes + 1] = { flag = flag, name = displayName(name) }
        end
    end

    return { classes = sortByFlag(classes), races = sortByFlag(races) }
end

---Describes the characters a finding affects, such as "Warrior, Rogue (all races); Warlock (Human, Gnome)".
---Classes with the same affected races share one entry.
---@param racesByClass table<PlayableTrait, PlayableTrait[]> Affected races, in flag order, per affected class.
---@param characters PlayableCharacters
---@return string
local function describeCharacters(racesByClass, characters)
    local entries, entryByRaces = {}, {}
    for _, class in ipairs(characters.classes) do
        local races = racesByClass[class]
        if races then
            local raceText = "all races"
            if #races < #characters.races then
                local names = {}
                for index, race in ipairs(races) do names[index] = race.name end
                raceText = table.concat(names, ", ")
            end
            local entry = entryByRaces[raceText]
            if not entry then
                entry = { races = raceText, classes = {} }
                entryByRaces[raceText] = entry
                entries[#entries + 1] = entry
            end
            entry.classes[#entry.classes + 1] = class.name
        end
    end

    local parts = {}
    for index, entry in ipairs(entries) do
        local classText = #entry.classes == #characters.classes and "all classes" or table.concat(entry.classes, ", ")
        parts[index] = classText .. " (" .. entry.races .. ")"
    end
    return table.concat(parts, "; ")
end

---Flags chain steps whose exclusiveTo versions Questie's chain rule would misread.
---For each quest P whose nextQuestInChain N exists, and each playable character P is for but N
---is not, the rule walks N.exclusiveTo to the first quest S for that character. Questie's
---hidden quests are consumer policy and unknown here, so every listed quest counts.
---Each finding is one problem under P, naming the characters it affects:
--- - "not a version of the step": S can also be offered to characters N is for;
--- - "from another chain step": S is P itself, or S's preQuestSingle names neither P nor any of N's;
--- - "ambiguous versions": several listed quests fit the character, so list order decides;
--- - "missing exclusiveTo quest": the walk passes an ID missing from this flavor's quests.
---A character gets at most one of the first three, the first that applies, so one wrong
---exclusiveTo entry is one finding.
---@param quests table<QuestId, Quest>
---@param questKeys DatabaseQuestKeys
---@param characters PlayableCharacters
---@return table<QuestId, string[]>?
function Validators.checkChainStepVersions(quests, questKeys, characters)
    print("\n\27[36mSearching for chain steps whose exclusiveTo versions Questie would misread...\27[0m")

    -- nil and 0 masks mean everyone, as in Questie.
    local function isFor(quest, class, race)
        local classes = quest[questKeys.requiredClasses] or 0
        local races = quest[questKeys.requiredRaces] or 0
        return (classes == 0 or hasFlag(classes, class.flag)) and (races == 0 or hasFlag(races, race.flag))
    end

    local function audiencesOverlap(questA, questB)
        for _, class in ipairs(characters.classes) do
            for _, race in ipairs(characters.races) do
                if isFor(questA, class, race) and isFor(questB, class, race) then return true end
            end
        end
        return false
    end

    -- A version of N's step follows P, as N does. A sibling without preQuestSingle tells nothing.
    local function followsSameStep(sibling, questId, nextQuest)
        local siblingPreQuests = sibling[questKeys.preQuestSingle]
        if not siblingPreQuests or #siblingPreQuests == 0 then return true end
        local acceptedPreQuests = { [questId] = true }
        for _, preQuestId in ipairs(nextQuest[questKeys.preQuestSingle] or {}) do
            acceptedPreQuests[preQuestId] = true
        end
        for _, preQuestId in ipairs(siblingPreQuests) do
            if acceptedPreQuests[preQuestId] then return true end
        end
        return false
    end

    -- Problems per quest, in discovery order, each with the characters it affects.
    local problemsByQuest = {}
    local function addProblem(questId, problem, class, race)
        local problems = problemsByQuest[questId]
        if not problems then
            problems = { order = {}, byText = {} }
            problemsByQuest[questId] = problems
        end
        local racesByClass = problems.byText[problem]
        if not racesByClass then
            racesByClass = {}
            problems.byText[problem] = racesByClass
            problems.order[#problems.order + 1] = problem
        end
        racesByClass[class] = racesByClass[class] or {}
        table.insert(racesByClass[class], race)
    end

    for questId, questData in pairs(quests) do
        local nextQuestId = questData[questKeys.nextQuestInChain]
        local nextQuest = nextQuestId and quests[nextQuestId]
        if nextQuest then
            local siblingIds = nextQuest[questKeys.exclusiveTo] or {}
            for _, class in ipairs(characters.classes) do
                for _, race in ipairs(characters.races) do
                    if isFor(questData, class, race) and not isFor(nextQuest, class, race) then
                        -- Walk N.exclusiveTo as Questie does. It passes every ID before the first fit.
                        -- A repeated ID is the same quest again, not another version.
                        local candidateIds, walkedIds = {}, {}
                        for _, siblingId in ipairs(siblingIds) do
                            if not walkedIds[siblingId] then
                                walkedIds[siblingId] = true
                                local sibling = quests[siblingId]
                                if not sibling then
                                    if #candidateIds == 0 then
                                        addProblem(questId, "missing exclusiveTo quest: next quest " .. nextQuestId ..
                                            " lists quest " .. siblingId, class, race)
                                    end
                                elseif isFor(sibling, class, race) then
                                    candidateIds[#candidateIds + 1] = siblingId
                                end
                            end
                        end

                        -- Judge the quest Questie takes, the first fit. P itself, listed as N's
                        -- counterpart, is the step before N, not a version of it.
                        local takenId = candidateIds[1]
                        local taken = takenId and quests[takenId]
                        if taken then
                            local leadsTo = "next quest " .. nextQuestId .. " leads to quest " .. takenId
                            if audiencesOverlap(taken, nextQuest) then
                                addProblem(questId, "not a version of the step: " .. leadsTo, class, race)
                            elseif takenId == questId or not followsSameStep(taken, questId, nextQuest) then
                                addProblem(questId, "from another chain step: " .. leadsTo, class, race)
                            elseif #candidateIds > 1 then
                                addProblem(questId, "ambiguous versions: next quest " .. nextQuestId ..
                                    " fits quests " .. table.concat(candidateIds, ", "), class, race)
                            end
                        end
                    end
                end
            end
        end
    end

    local invalidQuests = {}
    local count = 0
    for questId, problems in pairs(problemsByQuest) do
        local reasons = {}
        for index, problem in ipairs(problems.order) do
            reasons[index] = problem .. " for " .. describeCharacters(problems.byText[problem], characters)
        end
        invalidQuests[questId] = reasons
        count = count + 1
    end

    if count > 0 then
        print("\27[31mFound " .. count .. " quests whose next chain step Questie would misread:\27[0m")
        for questId, reasons in pairsByKeys(invalidQuests) do
            print("\27[31m- Quest " .. questId .. ":")
            for _, reason in ipairs(reasons) do
                print("  - " .. reason)
            end
            print("\27[0m")
        end

        Validators.failed = true
        return invalidQuests
    else
        print("\27[32mNo quests found whose next chain step Questie would misread\27[0m")
        return nil
    end
end

return Validators
