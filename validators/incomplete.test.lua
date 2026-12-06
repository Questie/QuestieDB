return function(_, equal)
  local incomplete = dofile("validators/incomplete.lua")
  local zone = 7

  local function unresolved(ids, alliance, horde)
    local result = {}
    for _, item in ipairs(incomplete.unresolved(ids, { Alliance = alliance, Horde = horde }, zone)) do
      result[#result + 1] = item.id .. ":" .. table.concat(item.factions, ",")
    end
    return table.concat(result, " ")
  end

  equal(unresolved({ 1 }, {}, {}), "1:Alliance,Horde", "should report a quest no Dynamic Correction touches for both factions")

  equal(unresolved({ 1 }, { [1] = { [zone] = 17 } }, { [1] = { [zone] = 331 } }), "", "should skip a quest whose zone is set for both factions")

  equal(unresolved({ 1 }, {}, { [1] = { [zone] = 17 } }), "1:Alliance", "should report the faction that is still missing a zone")

  equal(unresolved({ 1 }, { [1] = { [zone] = 0 } }, { [1] = { [zone] = 17 } }), "1:Alliance", "should treat a zero zone from a Dynamic Correction as missing")
end
