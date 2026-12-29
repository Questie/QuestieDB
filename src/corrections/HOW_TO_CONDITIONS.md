# How to write quest conditions

A condition is an additional rule for accepting a quest. Use it when the existing fields
cannot express the rule. Leave those fields in place wherever they already describe the
quest. [ADR 0018](../../docs/adr/0018-quest-conditions.md) explains why.

**All examples below are illustrative.** Contract 9 introduces the API. No conditions are
assigned in the shipped quest data.

## Writing one

In a quest correction file, import the builder once.

```lua
---@type ConditionBuilder
local C = QuestieLoader:ImportModule("ConditionBuilder")
```

The field holds a single expression. For example, a quest could require ten of an item.

```lua
[1234] = {
    [questKeys.conditions] = C.HasItem(5678, 10), -- Only with at least 10 of item 5678 in the bags
},
```

Other quest requirements still apply. Combine several checks with `C.All`. The builder
reports invalid calls at the correction's line and stores the result as a string. A later
correction can clear an inherited condition with `[questKeys.conditions] = ""`.

## How existing fields translate

These examples show the meaning of the calls. Keep the existing field as the sole
source of each of these rules. Do not write both columns into a correction.

| Existing field | Equivalent expression | When the quest passes |
| --- | --- | --- |
| `[questKeys.disabledByQuest] = 997` | `C.Not(C.QuestInLog(997))` | Quest 997 is absent from the log, including after turn-in |
| `[questKeys.availableUntilCompleted] = 654` | `C.Not(C.QuestRewarded(654))` | Quest 654 has yet to be turned in, even if it is in the log |
| `[questKeys.availableStartingWith] = 1147` | `C.QuestStarted(1147)` | Quest 1147 is in the log or has been turned in |

Abandoning quest 1147 before turn-in makes `QuestStarted(1147)` false again.

## Combining

| Write | True when |
| --- | --- |
| `C.All(a, b, ...)` | every condition is true (2 to 50 conditions) |
| `C.Any(a, b, ...)` | at least one condition is true (2 to 50 conditions) |
| `C.Not(a)` | the condition is false |

Conditions can nest up to 20 levels deep, including the innermost call.
Lua can still run out of registers when a wide group ends with another wide group.
The builder checks that Lua can compile each group and reports failures at the
correction line. If you hit this limit, split long lists into smaller groups of
the same kind, preserving the order of the checks.

"Not while any of these" is `C.Not(C.Any(...))`. `C.Not(C.All(...))` means "not while all of
these at once", which is rarely what you want.

## The Adventurer and The Great Outdoors on Forever

Suppose each of seven Adventurer breadcrumbs leads to a different Great Outdoors quest.
For quest 95998, allow its own breadcrumb (96627) and block the other six while they are
active.

```lua
[95998] = { -- The Great Outdoors, reached through The Adventurer 96627
    [questKeys.conditions] = C.Not(C.Any(
        C.QuestInLog(96628), C.QuestInLog(96630), C.QuestInLog(96638),
        C.QuestInLog(96652), C.QuestInLog(96656), C.QuestInLog(96659)
    )),
},
```

`disabledByQuest` takes only one quest, and `exclusiveTo` would keep blocking after the other
Adventurer is turned in.

## Functions

Use the IDs for the target game version.

### Quests

| Function | True when |
| --- | --- |
| `C.QuestRewarded(questId)` | the quest is turned in |
| `C.QuestInLog(questId)` | the quest is in the quest log |
| `C.QuestComplete(questId)` | the quest is in the log and ready to turn in |
| `C.QuestStarted(questId)` | the quest is in the log or turned in |
| `C.QuestAvailable(questId)` | the player could accept that quest now (the consumer decides) |

"Not started yet" is `C.Not(C.QuestStarted(questId))`.

### Auras, items, spells, achievements

| Function | True when |
| --- | --- |
| `C.HasAura(spellId)` | the player has the buff or debuff |
| `C.HasItem(itemId[, count])` | the bags hold at least `count` (default 1) |
| `C.HasItemOrBank(itemId[, count])` | like `HasItem`, counting the bank too |
| `C.HasItemEquipped(itemId)` | the item is equipped |
| `C.KnowsSpell(spellId)` | the player knows the spell |
| `C.HasAchievement(achievementId)` | this character earned it, or the achievement is shared and the guild or account earned it |

"Fewer than 10" is `C.Not(C.HasItem(itemId, 10))`.

### Professions and reputation

| Function | True when |
| --- | --- |
| `C.HasSkill(profKeys.ALCHEMY[, level])` | the skill rank reaches `level` (default 1) |
| `C.HasRep(factionIDs.X, C.standing.HONORED)` | the reputation is at least that rank |
| `C.RepBelow(factionIDs.X, C.standing.NEUTRAL)` | the reputation is at most that rank |

The ranks in `C.standing` are `HATED`, `HOSTILE`, `UNFRIENDLY`, `NEUTRAL`, `FRIENDLY`, `HONORED`,
`REVERED` and `EXALTED`. When the client returns no standing, the starting reputation for the player's
race and class supplies the rank. If the client lacks a faction lookup API, the rank is unknown.

### Character

| Function | True when |
| --- | --- |
| `C.IsTeam("Alliance")` | the player is Alliance. Other team names are `"Horde"` and `"Neutral"` |
| `C.IsRace(raceIDs.HUMAN + raceIDs.DWARF)` | the player's race is in the mask |
| `C.IsClass(classIDs.PALADIN)` | the player's class is in the mask |
| `C.IsRaceClass(races, classes)` | both match |
| `C.IsLevel(30)` | the player is at least level 30 |
| `C.IsLevelExact(60)` | the player is exactly level 60 |
| `C.IsLevelBelow(48)` | the player is at most level 48 |

## Rules for authors

- Use `raceIDs` and `classIDs` for masks. On Forever, `raceIDs.ALL_ALLIANCE` includes
  Skyborne characters that a literal `77` would miss. Use `C.IsTeam` for a whole faction.
- `QuestAvailable` needs a consumer with its own acceptance rules. Avoid cycles between
  quests. A recursive lookup returns unknown.
- `HasSkill` uses a client skill ID and rank when available. A consumer can supply its
  profession data on clients that cannot report them.
- Put reliable checks before checks that the client may hide. For example,
  `C.Any(C.QuestRewarded(456), C.HasAura(123))` can pass without reading the aura.
  Evaluation stops if it reaches an unknown, even under `C.Not`. Journey can still
  explain all branches. See the [list of possible unknowns](../../docs/quest-conditions.md#when-a-check-can-be-unknown).

Run `lua5.1 test.lua conditions` to exercise these examples as fixtures. The same suite
checks that the database ships without conditions until a consumer is ready.
