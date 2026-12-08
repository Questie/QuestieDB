# 17. Quest Conditions

Status: accepted.

Some availability rules can't be written with the fixed quest fields. On Forever, each
"The Great Outdoors" can't be accepted while a "The Adventurer" other than its own breadcrumb
is in the quest log. `disabledByQuest` takes only one quest, and `exclusiveTo` also blocks once
the other quest is turned in. Add a Quest field `conditions` that holds a boolean expression over
a fixed set of condition functions, and evaluate and explain it in QuestieDB.

```lua
[95998] = { -- The Great Outdoors, reached through The Adventurer 96627
    [questKeys.conditions] = C.Not(C.Any(C.QuestInLog(96628), C.QuestInLog(96630), ...)),
},
```

## A string of calls, written with a builder

`conditions` (Quest field 37) is a string of nested calls that mirrors the builder:

```
expression := Name "(" [argument {", " argument}] ")"
argument   := integer | "Alliance" | "Horde" | "Neutral" (quoted) | expression
Name       := a condition function, or All, Any, Not
```

`All`, `Any` and `Not` are calls like the condition functions, not Lua's `and`, `or` and `not`,
so the expression is a tree that QuestieDB can both evaluate and explain.

Correction files never write the string by hand. `ConditionBuilder` returns it and checks every
call: unknown functions, wrong or missing arguments, ranks outside Hated to Exalted, and operands
it did not build raise an error at the Correction's line. Numbers are written with `%.0f`, so
race masks above 32 bits keep every digit.

A nested table was the alternative. Table fields need a structure shape, `_add`/`_remove`
support in `tablePatch.lua` and a case in the table-correction matrix (ADR 0016), and none of
that helps a value that is always replaced whole. A string needs no storage work.

Conditions are ordinary Correction values, next to a quest's other fixes. An earlier attempt
generated per-expansion condition tables from server data. They were dropped: most rules
repeated existing quest fields, and a second file split a quest's rules across two places.

## QuestieDB owns the vocabulary and the evaluator

The data and the functions it calls change together, so both live here, and any consumer can
evaluate a condition without Questie.

`src/conditions.lua` implements every name in `ConditionBuilder.vocabulary` with client APIs
and refuses to load if the two lists differ. `QuestStarted` and `IsRaceClass` call other condition
functions and follow a caller's replacements of them.

The names follow emulator condition data where it reads well. cMaNGOS's `QuestNone` ("neither in
the log nor turned in") is the exception: it is renamed and flipped to `QuestStarted` ("in the
log or turned in"), so `Not(QuestNone(X))` becomes `QuestStarted(X)` and the common case, such as
a quest available once another is started, reads without a double negative. `QuestAvailable` and `HasSkill` need state
only a consumer has (its availability rules, its mapping from skill IDs to the client's
localized skill names), so the base versions return true. Negating one without a replacement is
therefore false; the data is written for Questie, which replaces both.

## Lua reads the expression and runs the evaluation

Each distinct string compiles once with `loadstring`. Before compiling, QuestieDB checks that it
holds only vocabulary names, integers, strings of letters, commas, spaces and parentheses, and
nests no deeper than the builder allows; Lua would accept more, such as `and` or method calls. The chunk runs with an environment whose functions
build tree nodes and check their arguments with the builder's own check. The result is cached.
There is no parser to maintain, and nothing outside the vocabulary can be called.

The tree serves two purposes:

- `Evaluate` runs Lua source generated once from the tree: straight-line code where `break`
  leaves an `All` or `Any` as soon as an operand decides it. Availability checks run it for every
  quest with a condition, so it must be cheap: it allocates nothing per call. Walking the tree
  on every call instead cost about 2.5 times as long and created a closure per `All`, `Any` and
  `Not`.
- `Explain` walks the tree, evaluates every leaf, and returns a copy with a result on each node,
  so the Journey can show which part of a condition fails. Leaves are `{ call, args, result }`;
  `All`, `Any` and `Not` are `{ op = "and"|"or"|"not", children, result }`. It runs only when
  someone looks at a quest, so its cost doesn't matter.

Plain `and`, `or` and `not` in the stored string would let Lua run it directly, but then nothing
could explain it, and Lua's two-valued operators can't carry "unknown" (below). The generated code
applies the same three-valued rules as Explain; a test compares them on random nested
expressions. [Quest Conditions design notes](../quest-conditions.md) has the measurements.

## Hidden state is unknown

Clients with secret values can hide auras and reputation from addons. Treating a hidden aura as
absent would hide quests in combat and show them again afterwards. A function that can't read
its state returns `Conditions.UNKNOWN`. Any other value that isn't true counts as false, so a
replacement that forgets to return false can't make a quest unknown forever.

Results combine with three-valued logic: a false operand decides `All`, a true one decides `Any`,
otherwise any unknown operand makes the result unknown, and `Not` of unknown is unknown. The
answer doesn't depend on operand order, and Evaluate and Explain always agree. The API returns
nil for unknown, so a plain `if` treats an unknown quest as unavailable. Callers keep their
previous answer while a result is unknown and evaluate again later.

## Callers pass their own functions per call

`Evaluate`, `EvaluateQuest`, `Explain` and `ExplainQuest` take an optional table that replaces
condition functions of the same name for that call only. Questie will pass `QuestAvailable` and
`HasSkill`. Names outside the vocabulary raise an error, since a misspelled replacement would
otherwise be ignored. A table is checked the first time it is used; checking it on every call
cost a third of `Evaluate`'s time, and Questie builds its table once. One consumer's replacements never change another
consumer's results, so there is no shared state and no owner to trust.

An earlier design published replacements into one environment shared by every consumer, with
`"Questie"` as the only trusted owner. The owner name was a convention, not authentication, and
results depended on load order. Passing replacements per call removed both problems.

A replacement may evaluate another condition, as `QuestAvailable` does, and passes the same
table on. Evaluating an expression inside its own evaluation can't finish, so that inner call
counts as true; the data test rejects `QuestAvailable` cycles. Replacements run inside `pcall`,
so they must not yield.

## Failures are permissive

An expression the builder couldn't have written, or one whose functions raise an error, counts
as true; `Explain` returns nil for it. Hiding a quest because of a data error is worse than
showing it. Invalid expressions are reported once each, and runtime errors once per message,
through `geterrorhandler()`, so one broken function used by many conditions produces one report.

## Server state is not in the vocabulary

Server events, holidays, and world states are left out. Questie can't answer them yet, and a
function that always returns true is wrong as soon as a condition negates it. Holidays are the
likely first addition: Questie already tracks active events in `QuestieEvent` and would need a
mapping to holiday IDs.

## Consequences

- Contract 8 adds the Quest `conditions` field and `LibQuestieDB.Conditions`: `Get`, `Evaluate`,
  `EvaluateQuest`, `Explain`, `ExplainQuest` and `UNKNOWN`. The vocabulary is part of the
  contract: adding a function is additive, removing or renaming one is breaking.
- QuestieDB reads player state, but only when a consumer asks. It caches trees, not answers,
  and registers no events. Consumers decide when to evaluate again. Auras, bags, equipment, most
  spells and achievements don't trigger an availability update in Questie today; that is
  Questie's concern.
- A faction the player hasn't met has no standing on the client. `HasRep` and `RepBelow` then use
  the rank of `GetStartingReputation` for the player's race and class, the value the game starts
  them at, as Questie does.
- `disabledByQuest`, `availableUntilCompleted` and `availableStartingWith` each hold one quest
  and can be written as conditions: `Not(QuestInLog(X))`, `Not(QuestRewarded(X))` and
  `QuestStarted(X)`. Every correction that sets one also sets the matching condition, so both
  ways answer the same until a later contract removes the fields. The data test checks that they
  agree in every flavor, and that a single-quest condition comes with the field it mirrors, so a
  cleared field (`0`) can't leave it behind; a correction clears the condition with `""`. Removing
  the fields is a breaking change; measured on all six flavors, it would make this part of
  Questie's availability pass about twice as fast, since one field read replaces three.
- Race masks must be written with `raceIDs` so they resolve per flavor. Forever's `ALL_ALLIANCE`
  and `ALL_HORDE` include the Skyborne bits 32 and 33; Era's literal masks 77 and 178 don't. The
  data test rejects those on Forever, and race bits a flavor can't play anywhere.
