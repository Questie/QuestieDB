-- Only validated trees reach this module. Lua handles grouping, short-circuiting
-- and negation. The environment's functions return booleans or stop the evaluation.
local _, LibQuestieDB = ...

---@class QuestieDBParsedCondition
---@field call? string Function name on a leaf.
---@field args? (number|string)[] Arguments in the order written.
---@field n? integer Number of arguments on a leaf.
---@field op? "and"|"or"|"not" Operator on a group.
---@field children? QuestieDBParsedCondition[] Ordered operands of a group.

---@alias QuestieDBConditionEvaluator fun(): boolean

---Render calls from checked names and literal arguments. Parentheses keep
---the author's grouping when All and Any are nested inside each other.
---@param node QuestieDBParsedCondition
---@return string
local function expression(node)
  if node.call then
    assert(node.call:match("^[%a_][%w_]*$"), "invalid condition name")
    ---@type string[]
    local args = {}
    for i, value in ipairs(node.args) do
      -- Keep the high bits of Forever race masks on clients with a 32-bit long.
      args[i] = type(value) == "string" and ("%q"):format(value) or ("%.0f"):format(value)
    end
    return node.call .. "(" .. table.concat(args, ", ") .. ")"
  end
  if node.op == "not" then return "not " .. expression(node.children[1]) end

  ---@type string[]
  local operands = {}
  for i, child in ipairs(node.children) do operands[i] = expression(child) end
  return "(" .. table.concat(operands, node.op == "and" and " and " or " or ") .. ")"
end

---Bind once per expression and environment. The caller protects the whole
---program with one pcall to catch unreadable inputs and script errors.
---@param root QuestieDBParsedCondition
---@param environment QuestieDBConditionFunctions The only globals visible to the program.
---@return QuestieDBConditionEvaluator? evaluate Nil if the Lua compiler rejects the program.
---@return string? message Compiler diagnostic on failure.
local function compile(root, environment)
  local chunk, message = loadstring("return " .. expression(root), "QuestieDB condition evaluator")
  if not chunk then return nil, message end
  setfenv(chunk, environment)
  return chunk
end

-- Private handoff to the next TOC file. Tests can load the compiler directly.
if LibQuestieDB then LibQuestieDB.__compileCondition = compile end
return compile
