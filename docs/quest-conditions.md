# Quest Conditions and Journey

[ADR 0018](adr/0018-quest-conditions.md) records the design. The
[API reference](api.md#quest-conditions) lists the available functions, and the
[authoring guide](../src/corrections/HOW_TO_CONDITIONS.md) shows equivalent quest fields
and a multi-quest example.

## Rollout

1. **QuestieDB** ships contract 9 with the optional field and evaluator. No quest has a
   condition. Consumers using contracts 1 through 8 keep their existing behavior.
2. **Questie** can then request contract 9, integrate the checks in availability and Journey,
   and verify them with test data. The existing fields still apply. The test database's
   quest key and type lists need field 37 even when no quests use it.
3. **Quest data** can add rules once consumers can interpret and explain them. Start with
   a rule the existing fields cannot express. Check when its inputs change in game before
   enabling it.

## Checking availability

`EvaluateQuest` checks only the optional expression. It cannot say whether the player meets
all the other requirements of a quest. Consumers still check prerequisites, level,
reputation and other existing fields. They also keep using quest relationships for
breadcrumbs, automatic turn-ins and Journey links.

For a quest list, call `EvaluateQuest(id, overrides)` directly. A secret ID gives an
unknown result before any database read. A readable ID with a missing or cleared rule
passes immediately.
Build the override table once and pass it to both availability checks and Journey.
Quests with identical expressions share a compiled evaluator within that environment.
Each evaluation reads current player state. Changing an existing callback between
calls also takes effect without recompiling.

A false answer blocks the quest.
An unknown answer may be temporary. Questie can keep its last known answer, show the quest
if it has no previous answer, and check again when the client exposes the information.
An addon that wants this permissive policy without history can use `answer ~= false`.

The stored expression `Not(Any(QuestInLog(123), QuestInLog(456)))` runs as
`return not (QuestInLog(123) or QuestInLog(456))`. Each check returns a boolean
or stops evaluation at the first unreadable input it reaches.
Put reliable checks first so Lua can skip a restricted read when the answer is known.

QuestieDB registers no events. The consumer owns changes to player state and any redraw.
For instance, an aura check may need another look after combat, while an item check
may change on bag updates. When a rule depends on another quest's availability, signal
an unknown result to the outer expression before applying any display policy.

```lua
local conditions = LibQuestieDB.Conditions
local overrides = {}
overrides.QuestAvailable = function(id)
  local passes = conditions.EvaluateQuest(id, overrides)
  if passes == nil then error(conditions.UNKNOWN, 0) end
  return passes and MyAddon.MeetsOtherRequirements(id)
end
```

In this example `MeetsOtherRequirements` checks the remaining quest fields and returns
a boolean. Returning a nested `nil` directly would make a negated dependency pass.

## Where the defaults come from

The evaluator checks for individual APIs because clients expose different ways to answer
the same question. These Blizzard UI examples explain the choices.

- Classic Era 1.15.9 declares [a direct quest log membership check](https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L85-L97).
  An older client can use the quest log index.
- The [Mists 5.5.4 watch frame](https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/Wrath/WatchFrame.lua#L961-L971)
  also checks objectives, money and pending events when deciding whether a quest is complete.
- [Forever 1.60.1](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_UIPanels_Game/Camelot/PaperDollFrameStats.lua#L710-L718)
  reads a rank by skill ID. The [Mists 5.5.4 profession panel](https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/Cata/SpellBookProfessions.lua#L63-L74)
  gets the rank and skill ID from a profession slot. A consumer with its own skill cache
  can override `HasSkill` on any client.
- The [Mists achievement UI](https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_AchievementUI/Cata/Blizzard_AchievementUI.lua#L941-L971)
  distinguishes personal credit from guild completion and identifies account-wide
  achievements by flag. `HasAchievement` uses personal credit for character requirements
  and shared completion for guild and account-wide requirements.

## When a check can be unknown

The table covers all 21 built-in functions. It separates documented restrictions
from missing APIs and data. A defensive check for a secret value does not establish
that a particular client hides it. Any override can signal unknown with
`error(conditions.UNKNOWN, 0)`.

| Functions | When the default can be unknown |
| --- | --- |
| `HasAura` | A spell's aura is restricted or the client cannot answer the aura query. |
| `IsRace`, `IsClass`, `IsRaceClass` | A required player ID is unavailable or hidden, or a race has no known mask. Identity restrictions depend on the unit. These calls use the player. |
| `QuestAvailable` | Always unknown until the consumer supplies its acceptance rules. |
| `HasSkill` | The client cannot identify the skill or return its rank. |
| `HasAchievement` | The client lacks the achievement API or a completion result. |
| `HasRep`, `RepBelow` | The faction lookup API is unavailable. A lookup without a standing uses starting reputation. |
| `QuestRewarded`, `QuestInLog`, `QuestComplete`, `QuestStarted` | The needed completion flag, log state or turn-in information is unavailable. A composite stops on its first reached unknown. |
| `HasItem`, `HasItemOrBank`, `HasItemEquipped` | The count or equipment query is unavailable or unreadable. |
| `KnowsSpell` | No spell knowledge API answers. An aura restriction alone says nothing about whether a spell is known. |
| `IsTeam`, `IsLevel`, `IsLevelExact`, `IsLevelBelow` | The player faction or level is unavailable or unreadable. |

### Client restrictions

The public methods use [`hasanysecretvalues`](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L253-L267)
when available and fall back to `issecretvalue`. Only the API choice is cached.
IDs inside a condition come from validated literals. For example, in
`EvaluateQuest(918)` with a rule of `Not(QuestInLog(997))`, the caller supplies 918
and the database supplies 997.

The client distinguishes restrictions on arguments from secrecy of return values.
For example, the declarations for [quest log indices](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L206-L219)
and [item counts](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L451-L467)
specify a policy for secret arguments. The ordinary quest, item, skill and reputation
checks use their documented return values directly.

The [Forever aura lookup](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L397-L411)
and [Classic Era lookup](https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L302-L315)
require a non-secret aura. A restricted query [can return no values](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/SecretPredicatesDocumentation.lua#L28-L31).
To distinguish a hidden aura from an absent one, `HasAura` first asks
[`ShouldSpellAuraBeSecret(spellId)`](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/SecretPredicateAPIDocumentation.lua#L119-L153)
where available. Individual spells [can override the general restriction](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/SecretPredicatesDocumentation.lua#L80-L83).
On clients with secret values, the fallback is the general aura restriction query,
then combat lockdown. An inconclusive answer stops the read. The aura record or
legacy spell ID is also checked before use. No restriction decision survives the call.

Forever flags [`UnitRace`](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L2925-L2942)
and [`UnitClass`](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L911-L928)
for [unit identity restrictions](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/SecretPredicatesDocumentation.lua#L130-L133).
These declarations do not establish that the player's own race or class ID becomes
secret in combat. The condition functions check the actual IDs before using them.

This audit used the UI sources for Era 1.15.9, Anniversary 2.5.6, Titan 3.80.2,
Mists 5.5.4 and Forever 1.60.1. It does not cover a separate Cataclysm 4.4 client
or prove when restrictions activate in game.

## Explaining a rule

A details view can use `ExplainQuest(id, overrides)` alone. It continues after an
unknown leaf, so the tree may identify a definite blocker or a met alternative even
when `EvaluateQuest` stopped at that leaf. Each group has ordered `children`.
A leaf retains its `call` and `args` so Journey can resolve IDs using the active locale.

This standalone example uses fixed input to show what a renderer receives. It does not
attach a rule to a quest.

```lua
local C = LibQuestieDB.Conditions
local tree = C.Explain("All(IsLevel(10), Not(QuestInLog(997)), HasItem(7, 3))", {
  IsLevel = function(minimum) return 12 >= minimum end,
  QuestInLog = function(id) return id == 997 end,
  HasItem = function() error(C.UNKNOWN, 0) end,
})
```

```lua
{
  op = "and", result = false, children = {
    { call = "IsLevel", args = { 10 }, result = true },
    { op = "not", result = false, children = {
      { call = "QuestInLog", args = { 997 }, result = true },
    } },
    { call = "HasItem", args = { 7, 3 }, result = nil },
  },
}
```

Journey can render this as a list of requirements.

| Requirement | State |
| --- | --- |
| Reach level 10 | Met |
| Keep quest 997 out of your quest log | Unmet |
| Carry three of item 7 | Unknown |

A renderer would substitute the localized quest and item names. The item check ran even
though the active quest already blocked the group. In Lua, assigning `nil` omits the
`result` key. The node still exists and represents an unknown answer. A missing tree,
by contrast, means there is no expression to render.

For a short reason, walk the failing parts of a false group. A false `All` needs only its
false children, while a false `Any` needs every alternative. Preserve the scope of `Not`
when rendering a group. For example, `Not(Any(A, B))` requires both A and B to be absent.

## Testing

`lua5.1 test.lua conditions` runs the generator tests and checks the public API.
It covers the truth tables, short-circuiting, complete explanations, compilation and
reuse, override isolation, hidden client reads, the examples in Source and
Baked storage, and the absence of production rules in the six flavors and seasonal data.
The client APIs in those tests are simulated. Live testing is still needed before
enabling rules that depend on client restrictions or event timing.
