# How to write quest conditions

A condition is a rule for when a quest can be accepted. Use one only when the normal quest
fields (`preQuestSingle`, `exclusiveTo`, `disabledByQuest`, `requiredRaces`, ...) can't express
the rule. Conditions go in the normal quest correction files, next to the quest's other fixes.
The design is in [ADR 0017](../../docs/adr/0017-quest-conditions.md).

## Writing one

Import the builder at the top of the correction file:

```lua
local C = QuestieLoader:ImportModule("ConditionBuilder")
```

Then set `questKeys.conditions`:

```lua
[1234] = {
    [questKeys.conditions] = C.HasItem(5678, 10), -- Only with at least 10 of item 5678 in the bags
},
```

The quest is available while the condition is true, and all its other fields still apply. A
quest has one condition; combine several with `C.All`.

A mistake, such as a misspelled function or a wrong argument, raises an error at that line when
the correction file runs. Run `lua5.1 test.lua conditions` to check every shipped condition.

The field stores the calls as a string, `Not(Any(QuestInLog(96628), ...))`, which Questie can
both evaluate and show in the Journey with each part marked as met or not.

## Combining

| Write | True when |
| --- | --- |
| `C.All(a, b, ...)` | every condition is true (2 to 50 conditions) |
| `C.Any(a, b, ...)` | at least one condition is true (2 to 50 conditions) |
| `C.Not(a)` | the condition is false |

Conditions can nest up to 20 levels deep.

"Not while any of these" is `C.Not(C.Any(...))`. `C.Not(C.All(...))` means "not while all of
these at once", which is rarely what you want.

## Example: The Adventurer and The Great Outdoors (Forever)

Forever has seven "The Adventurer" breadcrumbs, each leading to its own "The Great Outdoors".
While an Adventurer is in the quest log, the other six Great Outdoors can't be accepted:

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
Each of the seven Great Outdoors carries its own copy, listing the six other Adventurers.

## Functions

IDs in these examples are placeholders.

### Quests

| Function | True when |
| --- | --- |
| `C.QuestRewarded(questId)` | the quest is turned in |
| `C.QuestInLog(questId)` | the quest is in the quest log |
| `C.QuestComplete(questId)` | the quest is in the log and ready to turn in |
| `C.QuestStarted(questId)` | the quest is in the log or turned in |
| `C.QuestAvailable(questId)` | the player could accept that quest now (Questie decides) |

"Not started yet" is `C.Not(C.QuestStarted(questId))`. Server emulators such as cMaNGOS call that
check `QuestNone`; it is renamed and flipped here so the common case reads without a double
negative.

### Auras, items, spells, achievements

| Function | True when |
| --- | --- |
| `C.HasAura(spellId)` | the player has the buff or debuff |
| `C.HasItem(itemId[, count])` | the bags hold at least `count` (default 1) |
| `C.HasItemOrBank(itemId[, count])` | like `HasItem`, counting the bank too |
| `C.HasItemEquipped(itemId)` | the item is equipped |
| `C.KnowsSpell(spellId)` | the player knows the spell |
| `C.HasAchievement(achievementId)` | the achievement is earned (always true without achievements) |

"Fewer than 10" is `C.Not(C.HasItem(itemId, 10))`.

### Professions and reputation

| Function | True when |
| --- | --- |
| `C.HasSkill(profKeys.ALCHEMY[, level])` | the profession is at least `level` (Questie decides) |
| `C.HasRep(factionIDs.X, C.standing.HONORED)` | the reputation is at least that rank |
| `C.RepBelow(factionIDs.X, C.standing.NEUTRAL)` | the reputation is at most that rank |

Write ranks with `C.standing`: `HATED`, `HOSTILE`, `UNFRIENDLY`, `NEUTRAL`, `FRIENDLY`, `HONORED`,
`REVERED`, `EXALTED`. A faction the player hasn't met counts at the rank the game starts the
player at for their race and class, such as Hostile for Timbermaw Hold on Classic.

### Character

| Function | True when |
| --- | --- |
| `C.IsTeam("Alliance")` | the player is `"Alliance"`, `"Horde"`, or `"Neutral"` |
| `C.IsRace(raceIDs.HUMAN + raceIDs.DWARF)` | the player's race is in the mask |
| `C.IsClass(classIDs.PALADIN)` | the player's class is in the mask |
| `C.IsRaceClass(races, classes)` | both match |
| `C.IsLevel(30)` | the player is at least level 30 |
| `C.IsLevelExact(60)` | the player is exactly level 60 |
| `C.IsLevelBelow(48)` | the player is at most level 48 |

## disabledByQuest, availableUntilCompleted and availableStartingWith

These three fields are being replaced by conditions. Until they are removed, set both: whenever
a correction sets one of them, add the matching condition next to it.

| Field | Condition next to it |
| --- | --- |
| `[questKeys.disabledByQuest] = X` | `C.Not(C.QuestInLog(X))` |
| `[questKeys.availableUntilCompleted] = X` | `C.Not(C.QuestRewarded(X))` |
| `[questKeys.availableStartingWith] = X` | `C.QuestStarted(X)` |

```lua
[918] = { -- Timberling Seeds
    [questKeys.disabledByQuest] = 997,
    [questKeys.conditions] = C.Not(C.QuestInLog(997)), -- mirrors disabledByQuest
},
```

A correction that clears the field with `0` also clears the condition with `""`.
`lua5.1 test.lua conditions` checks that the field and the condition agree in every game version.
No quest uses one of these fields and another condition yet; the check would need extending for
the first one that does.

## Rules

- **Write races and classes with `raceIDs` and `classIDs`, never as numbers.** They resolve per
  game version. On Forever, `raceIDs.ALL_ALLIANCE` includes Skyborne; a literal `77` doesn't, and
  the test rejects it.
- **For a whole faction, `C.IsTeam` is simplest.**
- **Server events, holidays, and world states aren't available.** Questie can't check them yet.
- **Don't make two quests require each other with `QuestAvailable`.** The test rejects such
  cycles.
- **`QuestAvailable` and `HasSkill` are answered by Questie.** Other addons reading QuestieDB get
  true for both, so `C.Not(C.QuestAvailable(...))` is always false for them.
