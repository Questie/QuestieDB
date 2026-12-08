-- src/support/startingReputation.lua
--
-- Where a player starts with a faction they haven't met. The client has no standing for such a
-- faction, but its Faction table says where each race and class starts.
-- tools/startingReputation generates those values per flavor into
-- `Support.Get("StartingReputation").byFaction`; this file answers from them.

local _, LibQuestieDB = ...

-- Race masks reach bit 33 on Forever, past the client's 32-bit `bit` library.
local function hasFlag(mask, flag)
  return mask % (flag * 2) >= flag
end

---Return the reputation a race and class start with at a faction, as the client counts it: from
----42000 (bottom of Hated) through 0 (Neutral) to 42999 (top of Exalted).
---This is the standing before any reputation is gained, so it is the player's current standing
---only for a faction they haven't met.
---@param factionId FactionId
---@param raceId integer? Race ID, the third value of `UnitRace`; the player's race when nil.
---@param classId integer? Class ID, the third value of `UnitClass`; the player's class when nil.
---@return integer reputation 0 for a faction the flavor's data doesn't list.
function LibQuestieDB.GetStartingReputation(factionId, raceId, classId)
  local data = LibQuestieDB.Support.Get("StartingReputation")
  local entries = data and data.byFaction[factionId]
  if not entries then return 0 end

  local raceFlag = LibQuestieDB.Enum.raceMaskById[raceId or select(3, UnitRace("player"))]
  local classFlag = 2 ^ ((classId or select(3, UnitClass("player"))) - 1)
  -- The client's rule: the first entry whose masks include the race and the class applies.
  for _, entry in ipairs(entries) do
    local raceMask, classMask = entry[1], entry[2]
    if (raceMask == 0 or (raceFlag ~= nil and hasFlag(raceMask, raceFlag)))
        and (classMask == 0 or hasFlag(classMask, classFlag)) then
      return entry[3]
    end
  end
  return 0
end
