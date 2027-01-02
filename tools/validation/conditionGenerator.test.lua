-- Exercise the compiler without the parser, game APIs or quest data.
---@param check fun(condition: any, message: string)
---@param equal fun(actual: any, expected: any, message: string)
return function(check, equal)
  -- Capture the actual source passed to Lua without replacing the client's compiler.
  local source
  local loader = assert(loadfile("src/conditionGenerator.lua"))
  setfenv(loader, setmetatable({
    ---@param code string
    ---@param name string
    loadstring = function(code, name)
      source = code
      return loadstring(code, name)
    end,
  }, { __index = _G }))
  local compile = loader()

  -- The same parsed tree can be compiled into two independently bound programs.
  local first = { call = "QuestInLog", args = { 12 }, n = 1 }
  local second = { call = "QuestInLog", args = { 34 }, n = 1 }
  local third = { call = "IsRace", args = { 8589934592 }, n = 1 }
  local group = { op = "or", children = { first, second } }
  local tree = { op = "and", children = { { op = "not", children = { group } }, third } }

  ---@type integer[]
  local visits = {}
  local active = 12
  local defaults = {
    ---@param id integer
    QuestInLog = function(id)
      visits[#visits + 1] = id
      return active == id
    end,
    ---@param mask integer
    IsRace = function(mask)
      visits[#visits + 1] = mask
      return mask == 8589934592
    end,
  }
  local evaluate = assert(compile(tree, defaults))
  equal(source, "return (not (QuestInLog(12) or QuestInLog(34)) and IsRace(8589934592))",
    "native operators preserve grouping with plain calls and no dispatch code")
  check(getfenv(evaluate) == defaults, "generated globals are restricted to the supplied defaults")
  equal(#visits, 0, "compilation does not query player state")
  equal(evaluate(), false, "the first active quest decides both nested groups")
  equal(visits, { 12 }, "the first quest short-circuits both groups")

  visits, active = {}, 0
  equal(evaluate(), true, "cached code reads changed state and retains a high-bit race mask")
  equal(visits, { 12, 34, 8589934592 }, "the undecided group visits its children in order")
  local marker = {}
  local custom = setmetatable({ IsRace = function() error(marker, 0) end }, { __index = defaults })
  local otherCaller = assert(compile(tree, custom))
  local ok, reason = pcall(otherCaller)
  check(not ok and reason == marker, "the native expression passes an unknown unchanged to the calling pcall")
  equal(evaluate(), true, "compiling for another caller leaves the original environment intact")
  custom.IsRace = function() return false end
  equal(otherCaller(), false, "a direct global call reads the current function")

  -- Lua should only look up functions in branches it actually reaches.
  ---@type string[]
  local lookups = {}
  local environment = setmetatable({}, {
    ---@param _ table
    ---@param name string
    __index = function(_, name)
      lookups[#lookups + 1] = name
      return defaults[name]
    end,
  })
  local fromEnvironment = assert(compile(tree, environment))
  equal(fromEnvironment(), true, "the evaluator uses its own globals without an override argument")
  equal(lookups, { "QuestInLog", "QuestInLog", "IsRace" }, "reads use the environment in source order")
  lookups, active = {}, 12
  equal(fromEnvironment(), false, "a later evaluation repeats the lookup")
  equal(lookups, { "QuestInLog" }, "the skipped IsRace check performs no lookup")

  -- Changing the input tree cannot change a compiled call or its literal arguments.
  local quoted = { call = "IsTeam", args = { "Alliance" }, n = 1 }
  local team = assert(compile(quoted, {
    ---@param tag string
    IsTeam = function(tag) return tag == "Alliance" end,
  }))
  quoted.args[1] = "Horde"
  equal(team(), true, "direct calls bind their string arguments at compile time")

  -- An unknown stops execution only when reached. Verify all 27 combinations
  -- independently of the public evaluator's handling of the marker.
  local other = { op = "or", children = { second, third } }
  local nested = { op = "and", children = { first, other } }
  local negated = { op = "not", children = { nested } }
  ---@type table<integer, integer>
  local values = {}
  ---@param id integer
  ---@return boolean
  local function lookup(id)
    if values[id] == 0 then error(marker, 0) end
    return values[id] > 0
  end
  local functions = { QuestInLog = lookup, IsRace = lookup }
  local evaluateNested = assert(compile(negated, functions))
  for a = -1, 1 do
    for b = -1, 1 do
      for c = -1, 1 do
        values[12], values[34], values[8589934592] = a, b, c
        local expected = marker
        if a == -1 then expected = true
        elseif a == 1 and b == 1 then expected = false
        elseif a == 1 and b == -1 and c ~= 0 then expected = c == -1 end
        local success, answer = pcall(evaluateNested)
        check(success == (expected ~= marker) and answer == expected, ("Not(All(%d, Any(%d, %d)))"):format(a, b, c))
      end
    end
  end

  -- A wide group must not consume one Lua local per child. A valid tree can
  -- have many more leaves than the compiler's local variable limit.
  local wide = { op = "and", children = {} }
  for i = 1, 50 do wide.children[i] = { op = "or", children = { first, second, third, first, second } } end
  values[12], values[34], values[8589934592] = -1, -1, 1
  local evaluateWide, message = compile(wide, functions)
  check(evaluateWide and evaluateWide(), message or "250 leaves compile and evaluate")
end
