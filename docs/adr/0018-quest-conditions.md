# 18. Quest Conditions

Status: accepted.

## Decision

Contract 9 adds an optional Quest field (`conditions`, index 37) and
`LibQuestieDB.Conditions`. It ships the capability with no quest assignments. A consumer can
adopt the API and test its integration before a database update changes quest availability.

Keep the existing quest fields. They describe relationships as well as availability.
For example, Questie uses `availableUntilCompleted` to find quests that could disappear on
turn-in. Encoding the same rule twice makes every correction a synchronization task.
Conditions are for additional rules the fixed fields cannot express.

## Representation

A correction author writes nested `ConditionBuilder` calls. The builder checks names,
argument counts, IDs, masks and ranks at the correction's line. Combinations accept only
expressions the builder produced. The stored value is a string such as
`Not(Any(QuestInLog(12), QuestInLog(34)))`. A correction can replace it or clear it
with `""`. The string fits the existing scalar storage and needs no partial table updates.

Use `All`, `Any` and `Not` in the stored expression so the reader can retain every operand
for display. The reader limits tokens, nesting and operands, then uses Lua's parser with an environment
containing only validated node constructors. It caches the resulting tree by expression.
The builder and the reader share argument validation. Names in the vocabulary are part
of the consumer contract.

## Repeated checks and detailed explanations

`EvaluateQuest` reads the current field on each call and immediately accepts a missing or
cleared rule. This is the common path during a quest scan. Caching that answer by quest ID
would mask a later correction.

On the first evaluation in each environment, [the generator](../../src/conditionGenerator.lua)
renders a single Lua expression using validated function names and literal arguments.
For example, `Not(Any(QuestInLog(123), QuestInLog(456)))` compiles to the following program.

```lua
return not (QuestInLog(123) or QuestInLog(456))
```

`setfenv` binds the program to the caller's condition functions once. Lua handles
precedence and short-circuiting. If compilation fails, the provider reports the error
and caches a tree walker with the same stopping rule.

`Explain` walks the parsed tree without generating code. It visits all children in source
order and returns fresh nodes with results, function names and original arguments. A
consumer can look up quest, spell and item names and choose its own localized wording.

One `pcall` protects a whole evaluation. Journey needs every branch, so `Explain`
protects individual reads and continues after an unknown or failed check.

The [generator tests](../../tools/validation/conditionGenerator.test.lua) exercise nested
control flow independently. The [API tests](../../tools/validation/conditions.test.lua)
cover the different results the two paths can give when an input is unknown.

## Defaults and overrides

QuestieDB uses client reads where they answer the question. Calls without overrides
share the default environment. Each distinct override table identifies a separate
environment with its own compiled functions. Parsed trees are shared across environments.
This costs one compilation per expression per caller but avoids rebinding a running
function when one consumer calls another.

Both operations look up names in the same private environment. The lookup returns
the current override or the built-in function directly. QuestieDB validates function
names and types when it first sees the override table. Each function owns its client
restrictions and must return a boolean or signal unknown. QuestieDB leaves the
caller's table and metatable untouched.
Weak references let Lua reclaim the environment and its programs when the caller
discards its table.

The composite defaults `QuestStarted` and `IsRaceClass` use the same operations on their
component calls. Their components see the same replacements. A direct replacement for
the composite wins. The explanation always retains the call the author wrote.

Eligibility policy belongs to the consumer, so `QuestAvailable` needs an override. A
profession can be checked when the client supplies a matching skill ID and rank. The
provider does not guess IDs from localized names. A faction query without a standing
uses `GetStartingReputation`.

## Unavailable information

The public operations check caller-supplied values before comparing them or using
them as keys. A secret quest ID returns `nil` before the database lookup. A readable
ID with no condition still passes. Checked expressions supply literal arguments to
the condition functions, so those IDs need no further checks.

Combat does not invalidate a whole expression. Only a reached aura check asks about
the spell's restrictions. Recheck access on each call, including after a cached
evaluator previously returned a known answer.

Built-ins signal unreadable inputs where they encounter them. An override uses
`error(conditions.UNKNOWN, 0)` for the same purpose. The surrounding `pcall` catches
that marker silently and the public API returns `nil`. This distinction matters
because Lua treats a returned `nil` as false and the marker table as true.
There is no per-call wrapper to reinterpret either value inside a boolean expression.

`Evaluate` stops at the first unknown it reaches, so order matters.
`Any(HasAura(5), IsLevel(10))` returns unknown when the aura is hidden, even if the player is level 10.
Putting the level check first lets that player skip the aura read entirely.

`Explain` marks the hidden leaf unknown and visits the other operands. A false child
decides an explained `All` and a true child decides an explained `Any`. Otherwise any
unknown child leaves the group unknown. `Not` preserves unknown.

A missing or cleared rule passes and has no explanation. Malformed expressions and
recursive entry have no answer or tree. Actual errors are reported once per distinct
message. Consumers choose how to display an unknown answer and when to refresh it.

See the [consumer API](../api.md#quest-conditions), [authoring examples](../../src/corrections/HOW_TO_CONDITIONS.md)
and [Journey integration notes](../quest-conditions.md).
