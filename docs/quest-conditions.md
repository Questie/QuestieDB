# Quest Conditions: design notes

Background, measurements and open work behind [ADR 0017](adr/0017-quest-conditions.md). The API
is in [`api.md`](api.md#quest-conditions); Correction authors read
[`HOW_TO_CONDITIONS.md`](../src/corrections/HOW_TO_CONDITIONS.md).

## The problem

The fixed quest fields express one rule each, mostly about one other quest. Some availability
rules don't fit. On Forever, seven "The Adventurer" breadcrumbs each lead to one "The Great
Outdoors". While an Adventurer is in the quest log, the other six Great Outdoors can't be
accepted:

- `disabledByQuest` takes only one quest;
- `exclusiveTo` also blocks once the other quest is turned in.

A condition says it directly:

```lua
[95998] = { -- The Great Outdoors, reached through The Adventurer 96627
    [questKeys.conditions] = C.Not(C.Any(
        C.QuestInLog(96628), C.QuestInLog(96630), C.QuestInLog(96638),
        C.QuestInLog(96652), C.QuestInLog(96656), C.QuestInLog(96659)
    )),
},
```

`foreverQuestFixes.lua` writes the seven out in full; each lists the six Adventurers other than
the one in its own `breadcrumbs` field.

## Format

The field stores nested calls, `Not(Any(QuestInLog(96628), ...))`, the same shape as the builder
calls that wrote it. Approaches tried before:

| Approach | Why it was dropped |
| --- | --- |
| Lua `and`/`or`/`not` in the string, run directly with `loadstring` | Nothing could explain it for the Journey, the answer depended on operand order once a function couldn't read its state, and Lua's operators only know true and false |
| Lua operators plus a hand-written tokenizer and parser | Explainable, but a parser to maintain, and it walked the tree on every evaluation |
| A nested table instead of a string | Table fields need a structure shape, `_add`/`_remove` support and a table-correction test case (ADR 0016) for a value that is always replaced whole |
| Generated per-expansion condition tables from emulator data | Most rules repeated existing quest fields, and a second file split a quest's rules across two places |

With `All`, `Any` and `Not` as calls, Lua's own parser reads the string into a tree: the chunk
runs with an environment whose functions build nodes. A token check first rejects anything the
builder never writes, such as `and` or method calls.

## Evaluation and its cost

`Explain` walks the tree and evaluates every leaf; it runs only when someone looks at a quest.
`Evaluate` runs on every availability pass, so it runs Lua source generated once per
expression. That code uses `break` to leave an `All` or `Any` as soon as it's decided, and keeps
the three-valued rules. A test compares it with `Explain` on random nested expressions.

Measured with desktop `lua5.1`, not the WoW client, 300,000 calls each, for the Adventurer
condition with nothing in the log (all six leaves run):

| Evaluator | Time per call | Garbage per call |
| --- | --- | --- |
| Tree walk on every call | 1.22 µs | 192 bytes |
| Tree compiled into closures | 0.81 µs | 0 |
| Generated Lua source | 0.69 µs | 0 |
| Generated, each leaf calling its function directly | 0.60 µs | 0 |
| Same, replacements checked once per table (shipped) | 0.40 to 0.43 µs | 0 |
| Hand-written `not (f.QuestInLog(96628) or ...)` | 0.15 µs | 0 |

The generated function alone takes 0.28 µs. The rest is fixed per call: reading the field, the
guard against evaluating an expression inside itself, making the caller's replacements active,
and `pcall` (about 0.02 µs), which makes a broken condition count as true instead of breaking the
caller's availability pass. Against the hand-written line, the generated code also handles
"unknown" and picks the caller's function or the base one for every leaf; both are features
the hand-written line can't offer.

### Compared with existing quest fields

Real Baked reads on Forever (6,106 quests), one full pass:

| Check | Time | Garbage |
| --- | --- | --- |
| `disabledByQuest` check | 0.85 ms | 0 |
| `exclusiveTo` check | 1.99 ms | 99.6 KB |
| `conditions`: reading the field only | 0.80 ms | 0 |
| `conditions`: tree walk on every call | 1.67 ms | 1.3 KB |
| `conditions`: generated source | 1.13 ms | 0 |

Most of the cost of any field is reading it for every quest. Table fields also allocate a fresh
table per read; a condition string is interned and its compiled function cached. A list version
of `disabledByQuest` was simulated with real 2- and 6-entry table fields:

| Rule, Baked | List field | Condition |
| --- | --- | --- |
| 2 quests | 0.76 µs, 96 bytes | 0.38 µs, 0 |
| 6 quests | 1.74 µs, 192 bytes | 0.53 µs, 0 |

### Replacing disabledByQuest, availableUntilCompleted and availableStartingWith

Each holds one quest and is one condition:

| Field | Condition |
| --- | --- |
| `disabledByQuest = X` | `Not(QuestInLog(X))` |
| `availableUntilCompleted = X` | `Not(QuestRewarded(X))` |
| `availableStartingWith = X` | `QuestStarted(X)` |

Every flavor was generated twice, as is and with the fields converted, and a full pass of
Questie's three checks timed against conditions (Baked, about 30% of quests completed, 25 in the
log). Every quest answered the same both ways under five random player states. Run-to-run noise
was about ±30%; converting won by at least 46% in every flavor on both runs.

| Flavor | Quests | Converted | Fields (Questie today) | Fields kept, conditions added | Fields converted |
| --- | --- | --- | --- | --- | --- |
| Vanilla | 4,257 | 40 | 1.54 ms | 1.99 ms | 0.59 ms |
| TBC | 6,657 | 59 | 3.33 ms | 3.87 ms | 1.09 ms |
| Wrath | 9,179 | 59 | 4.79 ms | 5.23 ms | 2.13 ms |
| Cata | 15,129 | 57 | 6.06 ms | 8.50 ms | 2.61 ms |
| Mists | 17,693 | 55 | 10.62 ms | 14.03 ms | 5.69 ms |
| Forever | 6,106 | 50 | 2.16 ms | 3.35 ms | 1.13 ms |

Converting saves two field reads per quest, which outweighs evaluating the few quests that carry
a condition. Keeping the fields and adding conditions costs a fourth read per quest.

For now every correction that sets one of these fields also sets its condition, so consumers can
move to conditions first. The data test checks both ways in every flavor: the condition answers
like the field whichever state the referenced quest is in, and a single-quest condition has the
field it mirrors, so a cleared field (`0`) can't leave its condition behind (`""` clears it).
Two gaps in that test: a cleared field is only matched to a single-quest condition, and season
corrections (Season of Discovery, Titan Reforged) aren't applied, since the test runs without an
active season. Neither matters for today's data: no season file sets these fields, and every
mirror is a single-quest condition.

Removing the fields then is a breaking change: `removedIn` on the three fields and a raised
`minSupportedContract`, so an older Questie fails the version check instead of silently losing
the rules.

### Size limits

Lua refuses a function call with about 250 operands, or code nested about 100 levels deep. The
builder allows at most 50 operands per `All` or `Any` and 20 levels of nesting, and the runtime
rejects stored strings past those limits as invalid, so the generated evaluator always compiles
and agrees with `Explain`. Real conditions are far below both.

## Unknown results

Clients with secret values can hide auras and reputation. A function that can't read its state
returns `Conditions.UNKNOWN`; any other value that isn't `true`, nil included, counts as false,
so a replacement that forgets `return false` can't leave a quest unknown forever. `All` is
decided by a false operand and `Any` by a true one regardless of order; otherwise an unknown
operand makes the result unknown. The API returns nil for unknown, so a plain `if` treats the
quest as unavailable; Questie keeps its previous answer and checks again later.

## Vocabulary

The names follow emulator condition data where they read well. cMaNGOS's `QuestNone` ("neither
in the log nor turned in") is renamed and flipped to `QuestStarted` ("in the log or turned
in"), so the common case, a quest that opens once another is started, needs no double negative.
`QuestNone(X)` is `Not(QuestStarted(X))`. An abandoned quest counts as not started.

`HasItem` takes an optional count. "Fewer than N" is `Not(HasItem(id, N))` and "exactly N" is
`All(HasItem(id, N), Not(HasItem(id, N + 1)))`, so there is no separate count function.

Server events, holidays and world states are left out until Questie can answer them; a function
that always answers true is wrong once negated. Holidays are the likely first addition, through
`QuestieEvent` and a holiday ID mapping.

### Races and factions

Race masks reach bits 32 and 33 on Forever (Skyborne), past the client's 32-bit `bit` library,
so masks are tested with arithmetic and written with `%.0f`. `IsRace` uses
`Enum.raceMaskById`, the same table Questie uses for `requiredRaces`. Corrections write masks
with `raceIDs`, which resolve per flavor: Forever's `ALL_ALLIANCE` and `ALL_HORDE` include
Skyborne; Era's literal 77 and 178 don't, and the data test rejects them on Forever.

A faction the player hasn't met has no standing on the client. `HasRep` and `RepBelow` use the
rank of `GetStartingReputation`, the value the game starts the player's race and class at, as
Questie does.

## Questie integration (not done yet)

- `IsDoable` and `IsDoableVerbose`: read `Conditions.Get` first and call `EvaluateQuest` only for
  quests with a condition. On unknown, keep the previous answer and check again when the player
  leaves combat or enters the world, rather than evaluating auras in combat or instances.
- Replacements, built once: `QuestInLog` and `QuestRewarded` from Questie's caches,
  `QuestAvailable` from Questie's own availability rules, `HasSkill` through QuestieProfessions.
  Replacements run inside `pcall` and must not yield; `IsDoable` must stay non-yielding.
- The Journey shows `ExplainQuest`'s tree, each part met, not met or unknown.
- Once Questie reads conditions, it can stop reading the three mirrored fields.

### When availability is recalculated

QuestieDB registers no events and caches no answers. Inputs without an availability update in
Questie today:

| Function | Updated today | Why not |
| --- | --- | --- |
| Quest state, levels, skills, reputation | Yes | Quest, level, skill and faction events already recalculate |
| Race, class, faction | Not needed | Fixed for a session |
| `HasAura` | No | No `UNIT_AURA` handler; auras are also secret in combat and instances |
| `HasItem`, `HasItemOrBank` | No | `BAG_UPDATE_DELAYED` only updates tracked recipes |
| `HasItemEquipped` | No | `PLAYER_EQUIPMENT_CHANGED` only on Wrath and later, for achievements |
| `KnowsSpell` | Partly | Only `NEW_RECIPE_LEARNED`; `requiredSpell` has the same gap |
| `HasAchievement` | No | `ACHIEVEMENT_EARNED` only updates the tracker |

Rather than a full pass on every aura or bag event, Questie could index which quests use which
function and re-evaluate only those, redrawing when an answer changes.

## Not yet verified in game

- The Great Outdoors quests with and without an Adventurer in the log.
- Auras hidden in combat and instances, and the re-check afterwards.
- Reputation for a faction the player hasn't met.
- `QuestComplete` on Era for a quest without objectives.
- `UnitFactionGroup` for Skyborne characters.
