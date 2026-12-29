# QuestieDB Public API

Everything a consumer needs, without reading the source.

## Getting started

Declare a hard dependency in your addon's TOC:

```toc
## Dependencies: QuestieDB
```

Then ask QuestieDB for the library in your addon's first Lua file, with the contract your addon
is written against and your addon's name, and keep it in your addon's table for its other files:

```lua
local addonName, addon = ...
if not GetLibQuestieDB then
    print(addonName .. " needs a newer QuestieDB. Update QuestieDB.") -- Older than contract 6.
    return
end
local LibQuestieDB = GetLibQuestieDB(9, addonName)
if not LibQuestieDB then
    return -- QuestieDB tells the player what to update.
end
addon.LibQuestieDB = LibQuestieDB

print(LibQuestieDB.Quest.name(2))  --> "Sharptalon's Claw"
```

Ask for the contract your addon needs. For example, an addon that works with contract 6 and
uses [correction callbacks](#watching-for-corrections) only when available can keep asking for
6. If it also supports releases from before the getter existed, it can read the legacy global
only when the getter is missing. A refusal still stops the addon.

```lua
local addonName, addon = ...
local LibQuestieDB
if GetLibQuestieDB then
    local requiredContract = 6 -- This addon can work without correction notifications.
    LibQuestieDB = GetLibQuestieDB(requiredContract, addonName)
else
    LibQuestieDB = _G.LibQuestieDB -- A QuestieDB from before contract 6.
end
if not LibQuestieDB then return end
addon.LibQuestieDB = LibQuestieDB
```

A `return` stops only the file it is in, so each later file checks again before reading:

```lua
local _, addon = ...
local LibQuestieDB = addon.LibQuestieDB
if not LibQuestieDB then return end
```

Every example in this document reads through that `LibQuestieDB` local. Keep it a `local`: a
file that forgets reaches the deprecated `LibQuestieDB` global instead, which still works but
makes QuestieDB tell players to update your addon.

When QuestieDB refuses the contract, `GetLibQuestieDB` also returns a message saying why, for your
own logs. QuestieDB also warns the player in chat ahead of time when your addon will need an
update; to show those warnings your own way, see
[Showing the warnings yourself](#showing-the-warnings-yourself).
[Contract version](#contract-version) explains the number and what happens when your addon and the
installed QuestieDB disagree. The client's red missing-dependency warning covers a missing
QuestieDB; `GetLibQuestieDB` covers one that is installed but doesn't fit.

QuestieDB also defines globals that addon code should not use:

- `LibQuestieDB` is the library for addons released before `GetLibQuestieDB`. It is going
  away, and QuestieDB tells the player to update any addon that reads it (see
  [The LibQuestieDB global](#the-libquestiedb-global)).
- `QuestDB`, `NpcDB`, `ItemDB` and `ObjectDB` are shorthands for `/dump` in chat. They are the
  library's own tables, so they skip your contract: QuestieDB can't keep a name it removed
  working for your addon, or warn you before it goes.

### Publishing on CurseForge

When you upload your addon to CurseForge, we recommend declaring QuestieDB as a dependency. It
then shows up under "Relations" on your project page.

We advise against deriving data from a snapshot or bundling a copy inside your own addon zip.

Depending on the standalone QuestieDB addon means your users receive every QuestieDB data
update without you having to release a new version of your addon.

Example, when uploading through the [BigWigs packager](https://github.com/BigWigsMods/packager),
add this to your `.pkgmeta` (use QuestieDB's CurseForge project slug):

```yaml
required-dependencies:
  - questiedb
```

When uploading manually, add QuestieDB as a "Required dependency" in the Relations section of
the upload form. Keep `## Dependencies: QuestieDB` in your TOC either way.

---

## LuaLS declarations

Release zips include analysis-only declarations in `QuestieDB/Types`. They cover
`GetLibQuestieDB` and the library it returns, all entity methods, and every schema-backed named
getter. The `LibQuestieDB` global is declared deprecated, so the editor flags addon code that
reads it and names `GetLibQuestieDB` instead. WoW does not load these files because no TOC lists
them.

Add the packaged folder to the consuming addon's `.luarc.json`. For sibling addon folders under
`Interface/AddOns`, use:

```json
{
  "workspace.library": [
    "../QuestieDB/Types"
  ]
}
```

Adjust the relative path if your editor workspace uses another layout.

The declarations are a shipped API contract. Contributors must update `src/types/` when entity
schemas or getters change, or when a public signature, overload, return nilability, structured
value, Corrections interface, or localization interface changes. Internal refactors that preserve those contracts do
not require a type edit; `AGENTS.md` contains the file-by-file maintenance checklist.

---

## Reading entity fields

Four entities, one per type, with an identical surface:

```lua
LibQuestieDB.Quest
LibQuestieDB.Npc
LibQuestieDB.Item
LibQuestieDB.Object
```

### `Entity.<fieldName>(id) -> value`

Each field is read through its own getter, generated from the schema. Baked mode decodes the
entity's scalar row on its first field read; later scalar reads from that entity are cache
lookups. See [`read-performance.md`](./read-performance.md).

```lua
LibQuestieDB.Quest.name(2)             --> "Sharptalon's Claw"
LibQuestieDB.Quest.requiredLevel(2)    --> 20
LibQuestieDB.Npc.subName(54)           --> "Weaponsmith"
LibQuestieDB.Npc.spawns(30)            --> { [12] = { {36.43, 55.89}, ... } }
```

NPC health is no longer stored. The deprecated `LibQuestieDB.Npc.minLevelHealth(id)` and
`LibQuestieDB.Npc.maxLevelHealth(id)` getters return placeholder values `0` and `1` for a known
NPC.
The same placeholders apply to every other way of reading those fields. Dynamic
Corrections cannot replace or delete them. Unknown NPC IDs still return `nil`; these values are
compatibility placeholders, not health estimates.

### `Entity.GetAll(id, keys) -> values | nil`

Bulk access. Values come back in the order the keys were requested, in a **packed** table
carrying `n` — because a nullable field leaves a hole, and a bare `unpack` over a table with
holes silently drops everything after the first one.

```lua
local values = LibQuestieDB.Quest.GetAll(2, { "name", "triggerEnd", "requiredLevel" })
local name, trigger, level = unpack(values, 1, values.n)   -- always all three
```

Returns `nil` for an unknown entity id.

### `Entity.GetAllIds(hashmap) -> list | map`

```lua
LibQuestieDB.Quest.GetAllIds()         --> { 2, 5, 7, 12, ... }   ascending
LibQuestieDB.Quest.GetAllIds(true)     --> { [2] = true, [5] = true, ... }
LibQuestieDB.Quest.Exists(2)           --> true
```

The hashmap form is a drop-in for an existence check.

The hashmap and list answer over the **composed view**: an entity a Dynamic Correction adds
is readable, enumerable, and exists — all three or none. Treat both returns as read-only;
they are shared, not copies.

### `Entity.IdsByName(name) -> list | nil`

The reverse of the `name` getter: every composed id whose **current** name equals `name`
exactly, ascending, or `nil` when none does. Current means what `Entity.name(id)` returns right
now, including the active locale and any overlay-added entities, because the index behind it is
built from those reads and from nothing else.

```lua
LibQuestieDB.Object.IdsByName("Old Lion Statue")   --> { 31 }
LibQuestieDB.Object.IdsByName("Battered Chest")    --> { 2843, 2844, 2849, ... }   ascending
LibQuestieDB.Object.IdsByName("No Such Name")      --> nil
```

The index is built on the first call and rebuilt from scratch when invalidated, never patched.
Correction publication clears decoded fields but preserves the index unless a corrected `name`
slot changes or an entity is added/withdrawn. Spawn-only changes to existing entities therefore
do not make the next name lookup scan the database again. The comparison inspects Correction
rows, not every base name; a changed name slot conservatively invalidates even if a translation
or an equal base name would keep its effective value unchanged. Locale changes, active translation
writes, and explicit `InvalidateCache` still drop the index.

Building is a full pass over every entity's name: **23 ms for Vanilla's 6,666 objects** from a
cold cache in a live client, 3.5 µs per id, and it warms the name field cache for every id —
about 2.2 MB of heap for that type, kept for the session
([`client-metadata-probes.md` `9](./client-metadata-probes.md)). Mists' 20,326 objects are
unmeasured; expect roughly three times that. `Entity.BuildNameIndex()` does that pass on
demand — a no-op when the index already exists — so a consumer can pay for it where a stall is
invisible, its own init or a settings toggle, rather than on a hover path. After an
invalidation the next `IdsByName` call pays it again, and a per-entity
`InvalidateCache(datatype, id)` counts: it drops the whole index, because it can change a name.

For a yielding initialization coroutine, use `Entity.BuildNameIndexAsync(iterationsPerCycle)` instead:

```lua
-- Inside a caller-owned coroutine, resumed by the caller's scheduler.
LibQuestieDB.Object.BuildNameIndexAsync()   -- Default: 250 IDs per cycle.
-- The complete index is ready here.
LibQuestieDB.Npc.BuildNameIndexAsync(100)   -- Optional smaller batches.
```

The optional batch size must be a positive integer and defaults to 250. The builder calls
`coroutine.yield()` between batches, never after the final batch. QuestieDB creates no coroutine,
timer, or background job. Both builders are no-ops when the index exists. Name-index invalidation
during a yield restarts the pass with the current composed IDs and names.
Unrelated Correction fields leave a suspended pass running from its existing position.
Unfinished buckets remain private; if another builder or `IdsByName` completes the index while
this call is suspended, it reuses that complete index on resume. Call this API inside a coroutine;
a failed yield never publishes a partial index. `BuildNameIndex()` and cold `IdsByName()` remain
synchronous.

Like `GetAllIds`, the returned list is shared and read-only.

This exists for the case where the client hands you a name and no id — a hovered world object.
It is not a substitute for a consumer's own bookkeeping: an addon that already knows which ids
it registered something for should index those, not scan the database (ADR 0008).

### `Entity.GetRaw(id, key) -> value`

Base data only, bypassing the Correction Overlay and localization. For tooling and
debugging — use the field's getter for anything a player sees. An overlay-added entity has no
raw row, so `GetRaw` legitimately returns nil for it.

**`GetRaw` is not cached.** In Baked mode, every scalar call decodes the entity row again and
every table call performs a fresh CBOR decode. The field getters retain the scalar row and table
producer, so use them for loops and ordinary consumer reads.

---

## Nil and empty semantics

**These are load-bearing and match Questie's compiler exactly.** Consumers have been written
against them for years.

| Source value | Read back as |
| --- | --- |
| number nil | **`0`** — never nil |
| number `n` | `n` |
| string nil | `nil` |
| string `""` | `""` — distinct from nil |
| table nil | `nil` |
| table `{}` | **`nil`** — empty tables never come back… |
| …except `startedBy`, `finishedBy`, `objectives` | **`{}`** — these three are never nil for an entity that exists |
| pair `{0, 0}` | `nil` |
| unknown entity ID | **`nil` for every field** — including numerics |
| invalid id (`nil`, a string) | `nil`, never an error |

Three consequences worth stating plainly:

* **Numeric getters return `0`, never `nil` — for an entity that exists.** `0` is truthy in
  Lua, so test `~= 0` rather than truthiness.
* **An unknown id is `nil` everywhere.** A missing entity can never masquerade as a valid
  all-zero row; check `Exists(id)` when the distinction matters.
* **Table getters return `nil`, never an empty table — with three exceptions.** Quest
  `startedBy`, `finishedBy` and `objectives` return `{}` rather than nil when the quest has
  none, matching Questie's compiler, whose readers build those tables unconditionally. So a
  table getter is *not* a presence test for those three: check contents, not truthiness. Guard
  before indexing everywhere else.
* **Numeric slots inside structured values default to `0`, not nil.** The field-level rule
  applies element-wise: `objective[3]` (icon), `spellObjective[3]` (item),
  `killCredit[4]` and `extraObjective[4]` (objectiveIndex) are numbers, never nil. `0` is
  truthy, so test `~= 0`. String slots inside structures stay nil. See
  [`adr/0005-element-level-nil-semantics.md`](./adr/0005-element-level-nil-semantics.md).

Full detail in [`storage-format.md`](./storage-format.md).

---

## Value ownership

**Every table read returns a fresh mutable copy. You own it** (ADR 0003 Decision 10).

```lua
local spawns = LibQuestieDB.Npc.spawns(30)
spawns[12] = nil                            --> fine: this copy is yours
local again = LibQuestieDB.Npc.spawns(30)   --> a fresh, unmutated copy — your edit never persists
```

This matches the semantics Questie's compiler always had: every query decoded fresh tables,
so consumers that annotate or trim what they read keep working unchanged. Two reads are
never the same table. Do not use table identity to compare reads, and hold onto a value rather
than re-reading if you need stability. Baked mode gets the fresh tree from native CBOR decode;
Source mode, Corrections and translated values use deep-copy producers.

---

## Schema

```lua
LibQuestieDB.Meta.Quest.keys                 --> { name = 1, startedBy = 2, ... }
LibQuestieDB.Meta.Npc.keys
LibQuestieDB.Meta.Item.keys
LibQuestieDB.Meta.Object.keys
LibQuestieDB.Meta.QuestMeta.questKeys        --> the same table as Meta.Quest.keys
LibQuestieDB.Meta.NpcMeta.npcKeys            --> and so on for Npc, Item and Object

LibQuestieDB.Meta.Quest.names[1]             --> "name"
LibQuestieDB.Meta.Quest.types[1]             --> "string"    -- number | string | table
LibQuestieDB.Meta.Quest.fieldCount           --> 37
```

Derived from Questie's own key enums, so a field added upstream appears here rather than
drifting.

### Phase constants

```lua
local phases = LibQuestieDB.Enum.phases
phases.HYJAL_CHAPTER_1                    --> 194  (Blizzard phase ID)
phases.HYJAL_IAN_AND_TARIK_NOT_IN_CAGE      --> 1000 (Questie-defined fake phase ID)
```

`Enum.phases` maps names to the integer IDs used in spawn data. It is available at addon load
in both Source and Baked modes, with the same constants across flavors. Treat this shared table
as read-only; do not add, replace, or renumber entries from a consumer.

QuestieDB owns the IDs, including the fake IDs used to distinguish visibility conditions that
Blizzard's reused phase IDs cannot express. Questie owns the quest-state checks that decide
whether a spawn is visible. Only the `Enum` properties documented here are public.

### Race mask encoding

`LibQuestieDB.Enum.raceMaskById` maps actual race IDs to `requiredRaces` masks in both
Source and Baked modes, across all flavors. Treat the shared table as read-only.

```lua
local masks = LibQuestieDB.Enum.raceMaskById
masks[1]    --> 1 (Human)
masks[95]   --> 4294967296 (Alliance Skyborne, bit 32)
masks[96]   --> 8589934592 (Horde Skyborne, bit 33)
masks[999]  --> nil
```

The explicit inventory is IDs 1–11, 22, 24–26, 95 and 96. This describes encoding, not
which races are playable in a flavor or which faction a consumer should select. Unknown
IDs have no fallback; do not infer a mask from `raceID - 1`. Avoid 32-bit bit operations
on the Skyborne masks. Existing entries retain the legacy Questie encoding; IDs 95/96
use the bit positions from Forever `ChrRaces` build `1.60.1.69893`.

Contract 3 guarantees this mapping, so every library `GetLibQuestieDB` returns has it.
`Enum.byExpansion` remains internal.

### Active faction race masks

`LibQuestieDB.Enum.factionRaceMasks` exposes `{ Alliance = integer, Horde = integer }`
for the provider's active flavor in both Source and Baked modes. It is available at addon
load and read-only by contract. Consumers must not rebuild it from project IDs or their
own flavor flags.

```lua
local factionMasks = LibQuestieDB.Enum.factionRaceMasks
local allianceMask = factionMasks.Alliance
local hordeMask = factionMasks.Horde
```

Membership uses Classic races (Alliance IDs 1, 3, 4, 7; Horde IDs 2, 5, 6, 8).
TBC and Wrath add Draenei (11) and Blood Elf (10). Cata additionally adds Worgen (22)
and Goblin (9); Mists additionally adds faction Pandaren (25/26), never neutral Pandaren
(24). Forever uses Classic membership plus Alliance/Horde Skyborne (95/96).
SoD inherits Classic membership; Titan Reforged inherits Wrath membership.

Contract 3 guarantees this table, so every library `GetLibQuestieDB` returns has it. Masks can
exceed 32 bits, so do not pass them through 32-bit bit operations. `Enum.byExpansion`
remains internal.

### Faction IDs

`LibQuestieDB.Enum.factionIDs` maps faction names (`THE_ALDOR`, `DARKMOON_FAIRE`, ...) to
faction IDs, maintained in `src/corrections/enum/factions.lua`. It is shared across flavors
and read-only by contract. Contract 3 guarantees this table, so every library `GetLibQuestieDB`
returns has it.

### Active class keys and NPC flags

`LibQuestieDB.Enum.classKeys` exposes the class bitmasks (`WARRIOR`, `MAGE`, ..., `ALL_CLASSES`)
and `LibQuestieDB.Enum.npcFlags` the NPC flag bitmasks (`VENDOR`, `TRAINER`, ...) for the
provider's active flavor, available at addon load and read-only by contract. NPC flag values
differ between Classic and later flavors, and a flavor lacks the flags it does not have
(`BARBER` before Wrath, `ARCANE_REFORGER` and `TRANSMOGRIFIER` before Cata); those keys are
absent rather than zero. Flavors without their own tables (Forever) use their rules flavor's
tables, Classic. Contract 4 guarantees both tables, so every library `GetLibQuestieDB` returns
has them.
`Enum.byExpansion` remains internal.

### Objective ordering hints

Some Quest Corrections carry consumer hints about which objective type should be rendered first.
They are not entity fields, so QuestieDB publishes the five read-only ID sets separately:

```lua
LibQuestieDB.ObjectiveFirst.killCreditObjectiveFirst
LibQuestieDB.ObjectiveFirst.objectObjectiveFirst
LibQuestieDB.ObjectiveFirst.itemObjectiveFirst
LibQuestieDB.ObjectiveFirst.eventObjectiveFirst
LibQuestieDB.ObjectiveFirst.spellObjectiveFirst
```

Each table has the shape `{ [questId] = true }`. These are consumer-must-not-mutate tables;
QuestieDB publishes the underlying mutable values directly.

Base-expansion hints are cumulative: TBC includes Era hints, Wrath includes Era and TBC hints,
and so on through Mists. Forever publishes hints from its owned providers, not the cumulative
legacy providers. Seasonal hints require both their base flavor and active season. SoD hints
appear only on Vanilla with season 2 active. Titan Reforged hints appear only on Wrath
with season 109 active. Source, Baked, and static-stripped packaged addons publish the same five
tables for a given flavor and season.

A seasonal provider file may ship in a base-flavor addon because its Dynamic Corrections must be
available when that season is active. Loading the file does not publish its objective-ordering
hints when the season gate is closed. Plain Vanilla excludes SoD load-time hints even though
the files are present. [ADR 0012](./adr/0012-objective-first-applicability.md) records the
applicability boundary and its original migration rationale.

---

## Corrections

A **Correction** fixes what is *true* about an entity — a wrong coordinate, a missing
prerequisite. Deciding an entity should not be *shown* is consumer policy and does not belong
here.

Two categories, declared by the author:

| | |
| --- | --- |
| **Static** | Folded in during Generation. Only QuestieDB can register these usefully — the generator runs offline with nothing else present. |
| **Dynamic** | Applied at query time through the Correction Overlay. **This is what a third-party addon registers.** |

QuestieDB-owned Dynamic Corrections may depend only on provider-owned data or generic
character/game facts QuestieDB determines itself: class, race, faction, expansion, and season.
A Correction selected or constructed from consumer-owned runtime state or policy belongs to
that consumer. Display suppression, consumer phases/settings, projections/caches, and
asynchronous consumer-side repair are examples; register them through that consumer's
owner-scoped registrar.

### Registering

The Winter Veil Festive Gift (object 180793) stands in Orgrimmar for the Horde and in Ironforge
for the Alliance, so its rows depend on the player's faction. The provider reads it when it runs:

```lua
local registrar = LibQuestieDB.GetRegistrar("MyAddon")
local objectKeys = LibQuestieDB.Meta.Object.keys
local zoneIDs = LibQuestieDB.Enum.zoneIDs

registrar.RegisterRuntimeCorrection("Object", "winter-veil-gifts", function()
    if UnitFactionGroup("player") == "Horde" then
        return { [180793] = { [objectKeys.spawns] = { [zoneIDs.ORGRIMMAR] = { {52.42, 69.32} } } } }
    end
    return { [180793] = { [objectKeys.spawns] = { [zoneIDs.IRONFORGE] = { {33.96, 65.86} } } } }
end, 10)

registrar.Apply()   -- or LibQuestieDB.ApplyRegisteredCorrections("MyAddon")
```

QuestieDB ships this fix itself (`src/corrections/Era/classicObjectFixes.lua`); it shows the form
an addon uses for its own.

The long form, if you prefer not to hold a registrar:

```lua
LibQuestieDB.RegisterRuntimeCorrection(owner, datatype, name, func, loadOrder)
LibQuestieDB.RegisterCorrection(owner, datatype, name, func, loadOrder)
LibQuestieDB.Corrections.UnregisterCorrection(owner, datatype, name)
LibQuestieDB.ApplyRegisteredCorrections(owner)
```

`datatype` is `"Quest"`, `"Npc"`, `"Item"` or `"Object"` (lowercase accepted).

**The correction is a function returning the table, not the table itself.** The data
materialises only on apply, so a multi-megabyte literal never sits in memory between load and
apply, and constants the body reads are resolved at apply time.

### Correction shape

`id -> fieldIndex -> value`.

Numeric keys must be canonical field indices or recognized `_add`/`_remove` aliases.
Unknown or fractional indices raise during Static application and Dynamic composition,
even in replacement-only rows. Older versions silently ignored out-of-range Dynamic
replacement indices; rejection is intentional so invalid corrections cannot go unnoticed.

* `[key] = {}` **clears** the field — an empty table reads back as nil. Questie keeps
  gathering nodes off its map this way: `[1731] = { [objectKeys.spawns] = {} }` clears the
  Copper Vein's spawns.
* `[key] = nil` is a **no-op**: Lua's table constructor drops it. It is documentation, not code.
* An id absent from the database is **created**, which is how a correction adds an entity.
  An added entity is fully first-class: readable, enumerable through `GetAllIds`, and
  `Exists(id)` is true, until the correction is withdrawn.
* **Correction coordinates preserve their supplied `x` and `y` values.** No compiler-grid
  quantization runs in production, so a coordinate read from the database may safely be reused.
  Ordinary tuple rules still apply: spawn phase `0` and waypoint third elements are omitted.

### Offline provider audit

Run `lua5.1 test.lua correction-audit` before submitting Correction changes. CI and Release
also run it through `lua5.1 test.lua --shared`, without raw entity data or generated TOCs.
The audit invokes every authored and generated manifest provider, including Forever-owned
providers and direct-write captures, and rejects missing declared functions. It checks unknown
field enum names (including `_add`/`_remove`), numeric keys, row/ID validity, replacement outer
types, and TablePatch's operation operands and conflicts. Empty-table deletion remains valid;
legacy replacement tuples are not subjected to new deep-shape rules.

Each of the six flavors runs without a season; Vanilla also runs with SoD and Wrath with Titan
Reforged. Every applicable Static and Dynamic provider runs under 44 personas: both factions,
all eleven classes through Mists, and Human/non-Human (Orc) race outcomes. Some combinations
are deliberately not playable: these are branch inputs, not gameplay simulations. Correction
files load once per flavor/season; current providers read character facts at invocation time.
Update this matrix or reload boundary if providers gain other race branches or capture character
facts at file load. In-memory invalid providers prove the audit rejects bad authoring.

This is an enum/type/call-contract audit, not gameplay correctness or proof that an atomic
operation succeeds against an existing entity's baseline value.

### Table add/remove operations

[ADR 0016](adr/0016-table-correction-operations.md) records the rationale and rejected
alternatives behind this contract.

Use the Correction aliases in `LibQuestieDB.Enum.questKeys`, `npcKeys`, `itemKeys`, or
`objectKeys`. Canonical `Meta.*.keys`, field counts and entity getters do not gain aliases.
Older Baked copies whose generated TOC omits `src/corrections/tablePatch.lua` still support
ordinary replacements, but operations raise an actionable error. Install an updated Baked
artifact or regenerate its TOC before using operations; updating Lua files alone is not enough.
The numeric encoding is private; author with names:

```lua
local npcKeys = LibQuestieDB.Enum.npcKeys
local itemKeys = LibQuestieDB.Enum.itemKeys
local zoneIDs = LibQuestieDB.Enum.zoneIDs

-- Jailor Eston has a second spawn in Durnholde Keep; add it without restating the first.
registrar.Set("Npc", "jailors", {
    [2427] = { [npcKeys.spawns_add] = { [zoneIDs.HILLSBRAD_FOOTHILLS] = { {75.29, 41.73} } } },
})
-- The Wyrmkin Dreamwalker (NPC 743) doesn't drop Speck of Dream Dust; drop it from the list.
registrar.Set("Item", "drops", {
    [5803] = { [itemKeys.npcDrops_remove] = {743} },
})
```

Both are fixes QuestieDB applies itself, in `src/corrections/Era/classicNPCFixes.lua` and
`classicItemFixes.lua`.

Operands have the field's canonical shape, including its grouping:

| Shape | Example operand | Unit added or removed |
| --- | --- | --- |
| `idarray` | `{7786, -7787}` | Complete integer; signed values are allowed |
| `stringarray` | `{"First objective", "Second objective"}` | Complete string |
| `pair` | `{164, 75}` | Whole atomic record |
| `pairs` | `{{164, 75}, {165, 150}}` | Complete integer pair, not skill ID alone |
| `reputationpairs` | `{{72, 100}, {73, 37.5}}` | Complete pair, not faction ID alone; the value may be fractional |
| `questgivers` | `{[2] = {424005}}` | IDs within supplied groups: `[1]` NPC, `[2]` object, `[3]` item |
| `objectives` | `{[1] = {{123}}, [4] = {72, 3000}}` | Complete rows within groups 1, 2, 3, 5, 6; group 4 is an atomic reputation pair |
| `spawnlist` | `{[12] = {{45, 60, 2}}}` | Complete coordinate tuple within a supplied zone |
| `waypointlist` | `{[12] = {{{45, 60}, {46, 61}, {45, 60}}}}` | Complete ordered path within a supplied zone; repeated points survive |
| `trigger` | `{"Complete the event", {[12] = {{45, 60}}}}` | Whole atomic text/spawn record |
| `extraobjectives` | `{{nil, 3, "Use the item", 0, {{"item", 123}}}}` | Complete row, including coordinates and references |

List additions append absent values in operand order after surviving existing values.
Removals delete all exact matches and preserve the order of everything else. Equality is deep
and structural, never a numeric list position or an ID-only match. Groups not supplied are
preserved. Fixed tuples may have optional holes; lists must be dense. Shape validation runs
before normalization, so unknown slots and malformed values cannot disappear silently.
Equality uses read-normalized tuples: an omitted objective icon equals `0`, spawn phase `0`
equals no phase, and instance sentinels retain their two-element shape.

Atomic additions accept an absent or equal record; a different existing record raises an
error. Atomic removals require an exact whole-record match. Use ordinary replacement to change
an atomic value. Top-level `pair` and `trigger` cannot have both nonempty operations in one row.
For objectives group 4, disjoint remove-old/add-new is permitted, with removal first.

* Operations require a table-valued target, table operands and a structurally valid existing
  table (or no existing value). Scalar aliases exist so misuse produces a contextual error.
* `{}` as an operation operand does nothing and does not read or validate the existing value.
  Ordinary `[key] = {}` still deletes the field.
* Replacement and operations on the same field in one Correction row are rejected.
  Requesting the same value for both add and remove is rejected, even if absent from the base.
  Disjoint list/group operations coexist, independently of Lua table iteration order.
* Static and Dynamic operations share these rules. Dynamic operations use the earlier composed
  layer, including explicit deletion, or the backend's raw field, never a localized/public read.
  Reapply and withdrawal rebuild from that base, without cumulative mutation or changes to
  operands, earlier replacement literals, or shared data. Existing entity-creation policies apply.
* Invalid operations raise with provider/owner, entity ID, field and operation context. Failed
  Dynamic composition leaves the previous reads, provenance and caches published. A failed
  `Set` restores an independent snapshot of the last successful slot data, including when the
  caller mutated and resubmitted the same table. Function providers stay pending after failure;
  correct their captured state and retry with no-arg or owner-specific Apply, or unregister them.
* Operations do not create reverse links. Adding a quest finisher does not automatically add
  that quest to the object's `questEnds`; author both facts when needed.

### Precedence

Within the corrected entity layer, the later-ranked writer wins at two levels:

* outer: the order owners **first** applied or first wrote a `Set` slot — an owner's rank is
  fixed at that first write, and re-applying or re-writing refreshes that owner's layer **in
  place**. A state refresh can therefore never hoist a layer above corrections registered later.
* inner: `loadOrder` within one owner

`loadOrder` means "sequence within an owner", not a global sequence. Load order makes the outer
level fall out naturally: `QuestieDB` < `Questie` < third-party. An active non-English
translation can replace the winning entity value for a translatable field; see
[Localization](#localization).

One idiom note: `[key] = {}` in a correction deletes the field for **every** field type — a
deleted string or table reads `nil`, a deleted number falls to the existence-gated `0`
default. A *non-empty* table written to a number- or string-typed field is an authoring
error: the write is reported and dropped.

### When to apply

QuestieDB loads before its consumers, so it cannot apply their corrections at its own load
time:

1. **QuestieDB loads.** Registry available, base data queryable immediately, QuestieDB's own
   layer applied.
2. **Your addon loads and registers.**
3. **Your addon calls `ApplyRegisteredCorrections("MyAddon")`** in its init, then queries.

The owner parameter selects **which layer is being refreshed**, never which layers are visible —
recomposition always includes every live layer. Registering later stays legal; call
`ApplyRegisteredCorrections` again, or `LibQuestieDB.InvalidateCache(datatype, id)`.

Re-applying is **idempotent**: the composed view is rebuilt from the registry rather than
accumulated into, which is also what makes a *withdrawn* correction actually disappear.

Re-applying an owner re-runs **that owner's** provider functions; every other owner's layer
reuses its memoized materialization. Recomposition and cache invalidation are scoped to the
datatypes the refreshed entries touch — an Item-only apply leaves Quest, Npc, and Object read
caches, shared ID maps, and Name indexes untouched (ADR 0009).

### Watching for corrections

If you build an index from QuestieDB, another addon can publish corrections after your
initial read. Contract 7 adds `RegisterCorrectionsChangedCallback` so you can refresh the
index without hooking functions on a compatibility view.

```lua
-- QueueRebuild schedules one rebuild even if several updates arrive together.
if LibQuestieDB.RegisterCorrectionsChangedCallback then
    LibQuestieDB.RegisterCorrectionsChangedCallback(addonName, function(changed)
        if changed.Quest or changed.Item then QueueRebuild() end
    end)
end
QueueRebuild() -- Build the initial index. Registration does not replay earlier updates.
```

The check lets an addon that supports older contracts skip the subscription there. If
your addon requires notifications to work, request contract 7.

QuestieDB calls your listener once per successful publication, **before `Set` or `Apply`
returns**. You can read all affected entity types from QuestieDB immediately. The addon
that published the corrections may still have work to do. For example, Questie refreshes
its own caches after `Set` returns. If your rebuild also reads those caches, queue it for
the next frame.

You get your own table with `true` for each republished type
(`Quest`, `Npc`, `Item`, `Object`) and other keys absent. Reapplying a provider can
republish the same values. A `Set` write or withdrawal publishes just its own type.
Failed writes, idle applies, cache clears, locale changes and Translation Corrections
do not trigger the callback.

Registering again under the same addon name replaces your listener. Pass
`LibQuestieDB.RegisterCorrectionsChangedCallback(addonName, nil)` to stop listening.
Every listener registered when delivery begins receives the current update. Adding,
replacing or removing a listener during delivery takes effect on the next publication.

QuestieDB reports callback errors and continues with the other listeners. To keep every
listener reading the same publication, `Set` and `Apply` reject calls during delivery.
Schedule any writes for later.

### Data-shaped corrections: `Set`

For a correction that is a small state-driven table, skip the provider function and the
explicit apply entirely. The Darkmoon Faire alternates between Elwynn Forest and Mulgore, and the
database lists its NPCs at both sites. Questie shows them only where the faire is this month:

```lua
local registrar = LibQuestieDB.GetRegistrar("MyAddon")
local npcKeys = LibQuestieDB.Meta.Npc.keys
local zoneIDs = LibQuestieDB.Enum.zoneIDs

-- The faire is in Mulgore this month.
registrar.Set("Npc", "DarkmoonFaire", {
    [14828] = { -- Gelvas Grimegate <Darkmoon Faire Ticket Redemption>
        [npcKeys.spawns] = { [zoneIDs.MULGORE] = { {37.24, 37.67} } },
        [npcKeys.zoneID] = zoneIDs.MULGORE,
    },
})   -- visible immediately; no Apply() call

-- The faire is over: remove the slot, and the database's spawns at both sites show again.
registrar.Set("Npc", "DarkmoonFaire", nil)
```

The long form is `LibQuestieDB.Corrections.Set(owner, datatype, name, rows)`, also aliased as
`LibQuestieDB.SetCorrection`.

* Each `(owner, datatype, name)` is a **slot**. Writing it again replaces the previous rows;
  `nil` removes the slot; `{}` keeps the slot but contributes nothing.
* There is no `loadOrder`: within an owner, slots take effect in creation order. Owner
  precedence is unchanged — the owner's rank is fixed by its first write or apply.
* Recomposition is scoped to the written datatype: an Item write does not drop Quest, Npc, or
  Object read caches, shared ID maps, or Name indexes. A failed provider in another datatype
  does not block the write; its previous view stays published and its retry remains pending.
* A name already registered as a function-shaped correction is refused — update that
  correction's captured state and re-apply instead.
* Function-shaped registration remains the right form for large tables: held behind a
  function, a multi-megabyte literal materialises only on apply. Function results are
  memoized per entry and re-run only by their own owner's apply, so another owner's `Set`
  does not re-materialise successful results. Failed composition discards affected provider
  results so a retry can recover.
* The provider keeps `rows` **by reference** until the slot is rewritten or removed. Hand over
  a table you only ever mutate through another `Set`: the accumulate-and-rewrite pattern
  (mutate your table, `Set` it again) is exactly right, while mutating it without a `Set`
  leaves the published view stale until some other write to the same datatype flushes.
  Each successful composition snapshots data slots for rollback. A failed `Set` detaches the
  slot from the rejected caller table without changing it; correct and resubmit that table.

### Locale-first translatable fields

Entity Corrections supply English values. For a translatable field and a locale other than
`enUS`, localization resolves first:

1. the winning Dynamic Translation Correction for that locale;
2. the active Base translation, with Static Translation Corrections already folded in;
3. the corrected entity value;
4. the base entity value.

`enUS` skips the first two layers. A missing non-English translation falls through to normal
entity resolution. The winning English Correction is used when present; an explicit field
deletion remains authoritative; otherwise the read reaches base data. Fields that are not
translatable never enter localization. This keeps values such as `requiredRaces`
entirely under normal entity Correction precedence. See [ADR 0013](./adr/0013-locale-first-translatable-fields.md).

### Who won

```lua
LibQuestieDB.GetProvenance("Quest", 2, "name")
    --> active Dynamic Translation Correction owner, "QuestieDB" for a Base translation,
    --> otherwise the winning entity Correction owner

LibQuestieDB.l10n.GetProvenance("Quest", 2, "name")
    --> active translation owner, or nil when the entity layers supplied the value

LibQuestieDB.Corrections.GetProvenance("Quest", 2, "name")
    --> winning entity Correction owner, without localization

LibQuestieDB.GetOwners()                         --> entity Correction owners only
LibQuestieDB.Corrections.debug = true            --> logs entity-owner collisions
```

---

## Localization

```lua
LibQuestieDB.l10n.SetLocale("deDE")
LibQuestieDB.Quest.name(2)            --> "Klaue von Scharfkralle"
LibQuestieDB.l10n.SetLocale("enUS")
LibQuestieDB.Quest.name(2)            --> "Sharptalon's Claw"

LibQuestieDB.l10n.currentLocale
LibQuestieDB.l10n.IsAvailable()       --> whether Base translations are present
LibQuestieDB.l10n.onLocaleChanged[#… + 1] = function(locale) … end
```

Nine locales have generated Base translations: `deDE esES esMX frFR koKR ptBR ruRU zhCN
zhTW`. `enUS` bypasses localization because entity data is already English. In Baked mode,
selecting one of those nine locales decodes its four compressed Localization blocks. A custom
locale has no generated block or `localeIndex` entry, but `SetLocale(customLocale)` activates
Dynamic Translation Corrections registered for that exact string. Missing translated fields,
including every field in a custom locale with no registered slot, fall through to the normal
corrected entity value. Changing locale replaces the active Base blocks atomically and invalidates
cached entity values and Name indexes. Selecting the active locale is a no-op.

`l10n.IsAvailable()` reports whether Base translations are present: generated blocks in Baked
mode, or raw `l10n/` lookups in Source mode. Source mode captures only the client locale, so
selecting another locale there has no Base translations. Dynamic Translation Corrections work in
either mode and do not change that result.

A translated `objectivesText` remains a table; element counts follow the upstream lookup and
may differ where a locale combines objectives. Every read returns a fresh mutable copy.

Translated fields: Quest `name` and `objectivesText`, Npc `name` and `subName`, Item `name`,
and Object `name`. Fields such as `requiredRaces` are not localized.

### Dynamic Translation Corrections

Use a Dynamic Translation Correction for non-English entity text that cannot be folded into a
Baked Localization block, or that depends on runtime facts owned by the publisher. Titan
Reforged re-authors quest 6805 around two NPCs it adds, and the Baked blocks have no column for
those NPCs, so QuestieDB publishes their zhCN text this way (`src/l10n/Titan/zhCN.lua`):

```lua
local questKeys = LibQuestieDB.Meta.Quest.keys
local npcKeys = LibQuestieDB.Meta.Npc.keys

LibQuestieDB.l10n.SetCorrection("MyAddon", "zhCN", "Quest", "titan-text", {
    [6805] = {
        [questKeys.name] = "大雷暴和巨磐石",
        [questKeys.objectivesText] = { "消灭15个大型灰尘风暴和15个大型沙漠奔行者，然后回到艾萨拉的海达克西斯公爵那儿。" },
    },
})
LibQuestieDB.l10n.SetCorrection("MyAddon", "zhCN", "Npc", "titan-text", {
    [256887] = { [npcKeys.name] = "大型灰尘风暴" },
    [256889] = { [npcKeys.name] = "大型沙漠奔行者" },
})

LibQuestieDB.l10n.SetCorrection("MyAddon", "zhCN", "Npc", "titan-text", nil)   -- withdraws the slot
```

Rows use **entity field indexes** from `LibQuestieDB.Meta`, not compact Localization-block
column indexes. Only the translated fields listed above are accepted. Scalar values are
non-empty strings; `objectivesText` is a non-empty dense string array. The locale may be one of
the nine generated locales or a custom locale. `SetCorrection` accepts any non-empty locale string
except `enUS`; registering a custom locale does not add it to `locales` or `localeIndex`.

Each `(owner, locale, datatype, name)` identifies one slot. A write snapshots its rows and
publishes immediately; `nil` withdraws the slot; `{}` keeps an empty slot. Owners and slots keep
their first successful write order, separately from entity Correction ordering, so refreshing
or withdrawing a slot cannot hoist it above a later publisher. A write for the active locale
invalidates only that entity type. Writes for inactive locales leave current caches alone, and
`SetLocale` selects the already-composed rows without reapplying entity Corrections.

Translation rows cannot create entities. They apply only while the entity exists in the
composed entity database, including an entity added by a normal Dynamic Correction.

QuestieDB uses this interface for Titan Reforged's zhCN rows across all four entity types — Quest,
Npc, Item, and Object. The set covers entities the Baked Localization blocks cannot address (their
IDs are absent from the base backend) and base entities Titan re-authors in place; its rows come
from `l10n/wotlk/lookup*/zhCN.lua`. It registers only when the addon loads for Wrath season 109.
Other flavors and seasons do not register it; changing locale selects or hides it without changing
the English Titan entity Corrections.

`extraObjectives` descriptions are different. Correction files author row slot `[3]` as an enUS
localization key, and QuestieDB preserves that English string. The entity localization overlay
does not translate structured `extraObjectives` rows. Consumers must translate that description
at render time with their own string-keyed localization function.

---

## Support data

Game reference data consumed as whole tables rather than through the metadata store.

```lua
LibQuestieDB.Support.Get("ZoneDB").zoneIDs
LibQuestieDB.Support.Get("ZoneDB").private.areaIdToUiMapId   -- a string; loadstring it
LibQuestieDB.Support.Get("QuestXP").db
LibQuestieDB.Support.Get("DropDB")
LibQuestieDB.Support.Get("QuestieDB").factionTemplate
LibQuestieDB.Support.Get("PetFood")           -- nil on Cata and Mists
LibQuestieDB.Support.Get("StartingReputation").byFaction
```

The modules that wrap this data, including zone lookup, XP calculation, and drop resolution,
stay with the consumer. Only the data ships from here.

`Support.Get` and `Support.GetAll` expose the module set selected by the active flavor in both
Source and Baked mode. Source mode uses native per-file game-type conditions to select applicable
files from the shared base TOC before Lua executes. Baked TOCs list only applicable files.
Loading another flavor in the emulator replaces the published modules rather than retaining
modules from inapplicable variant files.

Mists uses its own area/UI map tables. Its drop data intentionally combines the MoP table and
then the Cata table, in the same effective order as Questie.

Zone symbols are shared constants: `Support.Get("ZoneDB").zoneIDs` exposes
`LibQuestieDB.Enum.zoneIDs`, maintained in `src/corrections/enum/zones.lua`.

Forever owns its flavor-specific support inputs. Some map entries are retained solely for consumer instance
routing compatibility, not as evidence that their UiMaps exist in the Forever client. See the
[map audit](forever-map-override-audit.md) before using the mappings as an active-map allowlist.

Some zone maps and drop tables remain Lua source strings because the consumer's existing logic
calls `loadstring` on them. Their public type is part of the contract. Other fields, including
`QuestXP.db` and faction templates, are ordinary tables. Dungeon entries use this positional
shape:

```lua
{
    name,                         -- string
    alternativeAreaIds,           -- dense AreaId[] or nil
    parentZone,                    -- AreaId
    dungeonLocations,             -- { { areaId, x, y }, ... }
}
```

`PetFood` says what a hunter pet eats, in three read-only tables that share food type IDs
(1 Meat, 2 Fish, 3 Cheese, 4 Bread, 5 Fungus, 6 Fruit, 7 Raw Meat, 8 Raw Fish):

| Table | From | To |
| --- | --- | --- |
| `itemIdsByFoodType` | Food type | Its items, ascending |
| `foodTypesByName` | Food type name as the client gives it, in any language | Food type |
| `foodTypesByFamily` | Creature family ID | The food types its pets eat, ascending |

The client knows best what its pet eats, so ask it first. `foodTypesByName` holds the names of every language, so the
caller does not need to know the client's. `foodTypesByFamily` is for when the client does not answer:

```lua
local petFood = LibQuestieDB.Support.Get("PetFood")
if petFood then
    -- Forever returns one table of names, the older clients return every name as a value of its own.
    local names = C_PetInfo and C_PetInfo.GetPetFoodTypes and C_PetInfo.GetPetFoodTypes() or {GetPetFoodTypes()}
    for _, name in ipairs(names) do
        local foodType = petFood.foodTypesByName[name]         -- nil for a name QuestieDB does not know
        local itemIds = petFood.itemIdsByFoodType[foodType]    -- nil when no item has this food type
    end

    local _, familyId = UnitCreatureFamily("pet")
    local foodTypes = petFood.foodTypesByFamily[familyId]      -- nil for an unknown family
end
```

Item IDs come from the client's item table, so some are not QuestieDB entities. Contract 5 guarantees
`PetFood` on Vanilla, TBC, Wrath and Forever. On Cata and Mists, where pet happiness no longer exists, it
is `nil` even though contract 5 is supported, so check for that as well. The `foodType` Item field
is never populated.

### Starting reputation

Contract 8 adds `GetStartingReputation` for all six flavors. When you have no tracked standing
for a faction, use the starting value for the player's race and class. A tracked standing of
zero is a known value and takes precedence.

```lua
LibQuestieDB.GetStartingReputation(576)        --> -3500 on Vanilla: Timbermaw Hold starts Hostile
LibQuestieDB.GetStartingReputation(72, 2, 1)   --> -42000: an orc warrior starts Hated with Stormwind
```

`GetStartingReputation(factionId, raceId, classId)` returns the reputation as the client counts it,
from -42000 (bottom of Hated) through 0 (Neutral) to 42999 (top of Exalted). `raceId` and `classId`
are the third values of `UnitRace` and `UnitClass`. Omit them to use the player's race and class.
The lookup uses the client's Faction table and ignores reputation gained or lost during play.
A faction the data doesn't list starts at 0. This includes the
[hidden profession specializations](../tools/startingReputation/README.md#why-profession-specializations-are-excluded).

The data behind it is `Support.Get("StartingReputation").byFaction`: faction ID to
`{ raceMask, classMask, reputation }` entries in the client's order. The first entry whose masks
include the player's race and class applies, and a mask of 0 includes everyone. Race masks use the
`Enum.raceMaskById` encoding, so Forever's reach bits 32 and 33; test them with arithmetic, not the
client's 32-bit `bit` library. Every flavor has this module.

See [`support-data.md`](./support-data.md) for flavor selection and copied-data maintenance.

---

## Era-to-Forever coordinates

For consumer-owned Era points, such as Darkmoon Faire spawns or dungeon entrances:

```lua
local x, y = LibQuestieDB.EraToForever(215, 44.18, 76.06)             -- AreaID: Mulgore
local x, y = LibQuestieDB.EraToForeverByUiMapId(1412, 44.18, 76.06)   -- UiMapID: Mulgore
-- Both return approximately 43.888926, 76.659548.
```

Both functions take and return **0-100 percentages**, not normalized 0-1 coordinates.
They retain full precision without rounding or clamping. `-1, -1` instance-presence sentinels
pass through; a partial sentinel such as `-1, 20` raises an error. `0, 0` is a real point.

Only these four zone frames transform; every other ID passes through unchanged:

| Zone | AreaID | UiMapID |
| --- | ---: | ---: |
| Mulgore | 215 | 1412 |
| Eastern Plaguelands | 139 | 1423 |
| Redridge Mountains | 44 | 1433 |
| Stormwind City | 1519 | 1453 |

Pass the ID of the map on which the **input point is expressed**. For a dungeon entrance,
use its outdoor zone, not the dungeon's ID. The helpers do not infer parent frames from
subzone IDs. Unknown IDs also pass through; this does not verify their compatibility.

The helper is generated from DBC bounds, currently Era `1.15.9.69722` to Forever
`1.60.1.69893`. Its header records the builds. The offline DBC commands always check its
behavior; maintainers can [regenerate it explicitly](../tools/dbc/README.md#generated-runtime-helper-and-mandatory-check).
The projection assumes the landmark's world position did not move. No DBC access or WoW map
APIs are needed at runtime.

These are explicit, dot-called helpers available in both Source and Baked modes on every
flavor. The caller decides when Forever output is wanted. They do not modify data or run
automatically during reads. **Do not apply them to already-converted Forever coordinates.**
Older QuestieDB releases may lack these additive helpers; check for the function before use
when supporting those releases.

---

## Quest Conditions

Contract 9 adds an optional `conditions` field to quests. It ships without any assigned rules.
A condition is one additional requirement. Continue checking all existing quest fields,
including `disabledByQuest`, `availableUntilCompleted` and `availableStartingWith`.

Use `LibQuestieDB.Conditions` to check a rule or explain it. The examples below use synthetic
expressions so you can run them before any quests have rules.

```lua
local conditions = LibQuestieDB.Conditions
local expression = "All(IsLevel(10), Not(QuestInLog(997)))"
local passes = conditions.Evaluate(expression)
local tree = conditions.Explain(expression)
```

| Operation | Returns |
| --- | --- |
| `Get(questId)` | The expression, or `nil` for a missing, cleared (`""`) or non-string field |
| `Evaluate(expression, overrides)` | `true`, `false` or `nil` (unknown). A missing or empty rule passes. |
| `EvaluateQuest(questId, overrides)` | The same check using the quest's current rule |
| `Explain(expression, overrides)` | A fresh tree with every operand evaluated, or `nil` without a rule |
| `ExplainQuest(questId, overrides)` | The same explanation using the quest's current rule |

All five operations return `nil` immediately for a secret quest ID, expression or
override table. A correction that sets a non-string rule, such as `false` or `0`,
also gives an unknown result and no tree. QuestieDB reports it once per invalid type.
Use `EvaluateQuest` directly. Passing `Get(id)` to `Evaluate` would turn an unreadable
ID or a non-string field into an absent rule, which passes.

`Evaluate` uses Lua's left-to-right short-circuiting and stops on the first unknown it
reaches. `Explain` visits every child. When displaying a reason, call `Explain` once and
use its root result. A leaf has a `call` name and an
ordered array of `args`. Groups have an `op` (`"and"`, `"or"` or `"not"`) and ordered
`children`. The caller owns all returned tables, including the argument lists.

For a level 12 character with quest 997 in the log, the example gives this tree.

```lua
{
  op = "and", result = false, children = {
    { call = "IsLevel", args = { 10 }, result = true },
    { op = "not", result = false, children = {
      { call = "QuestInLog", args = { 997 }, result = true },
    } },
  },
}
```

A node whose `result` is `nil` was evaluated, but its answer is unknown. A hidden aura is
one example. `Not` preserves unknown. In an explanation a false child decides `All` and a
true child decides `Any`. Otherwise an unknown child makes the group unknown.

**Order matters for availability.** If the player has turned in quest 456 and aura 123
is hidden, `Evaluate("Any(QuestRewarded(456), HasAura(123))")` returns true without reading
the aura. Reversing the operands returns `nil`. Both explanations show the known reward
and the unknown aura, and both roots are true. Put reliable checks first when possible.
See [which functions can be unknown](quest-conditions.md#when-a-check-can-be-unknown).

An addon may keep the last known answer and check again later. QuestieDB shares the parsed tree across callers
and compiles an evaluator on first use in each environment. Requesting an explanation
alone does not compile an evaluator.

### Per-call overrides

Any condition function can be replaced for one call. Only names absent from the table use
the defaults. A replacement's `false` is final. A nested call uses the default environment
unless you pass the table on.

**Overrides must return a boolean or call `error(conditions.UNKNOWN, 0)`.** This
signals an unreadable input silently. The public API still returns `nil` for unknown.
Lua calls each function directly. Returning `nil` would let `not` turn it into true,
and returning the marker table would itself count as true.

```lua
local conditions = LibQuestieDB.Conditions
local overrides = {
  QuestInLog = function(id) return activeQuests[id] ~= nil end,
  QuestRewarded = function(id) return completedQuests[id] == true end,
  HasSkill = function(id, rank)
    local answer = MyAddon.HasSkill(id, rank or 1)
    if answer == nil then error(conditions.UNKNOWN, 0) end
    return answer
  end,
}
local tree = conditions.ExplainQuest(questId, overrides)
```

**Reuse the same override table across calls.** Its identity selects a private environment
and compiled evaluator cache. Creating a table for every quest would repeat compilation.
The table is checked on first use. Replace an existing callback between calls to change
its behavior, or remove it to restore the default. Use a new table to add names.

Overrides must not yield. Handle any client secrets before using the value. If you call
`EvaluateQuest` inside an override, convert a nested `nil` to the same explicit signal
as in the example. Test `answer == nil` so a known false stays false.

An unknown stops `Evaluate` with `nil` and leaves only that read unknown in `Explain`.
Other thrown errors have the same effect and are reported once per distinct message.
A malformed expression or recursive entry returns `nil` from both operations.

### Condition functions

The default implementations use the client's APIs when available. A missing capability or
a hidden value leaves the answer unknown. `QuestStarted` and `IsRaceClass` use the caller's
overrides for their inputs, unless overridden directly.

| Function | True when | Default |
| --- | --- | --- |
| `QuestRewarded(id)` | The quest was turned in | Quest completion flag |
| `QuestInLog(id)` | The quest is active | `C_QuestLog.IsOnQuest` or log index |
| `QuestComplete(id)` | The active quest is ready to turn in | Quest log and turn-in state |
| `QuestStarted(id)` | The quest is active or rewarded | `QuestInLog` or `QuestRewarded` |
| `QuestAvailable(id)` | The player can accept the quest now | Unknown until the caller supplies its availability rules |
| `HasAura(spellId)` | The player has the aura | Check spell-specific restrictions before reading the player aura |
| `HasItem(id, count?)` | Bags contain at least `count` (default 1) | Item count without bank |
| `HasItemOrBank(id, count?)` | Bags and bank contain at least `count` (default 1) | Item count including bank |
| `HasItemEquipped(id)` | The item is equipped | `IsEquippedItem` |
| `KnowsSpell(id)` | The player knows the spell | `C_SpellBook.IsSpellKnown` or legacy spell check |
| `HasAchievement(id)` | The character earned a personal achievement, or the guild or account earned a shared one | `GetAchievementInfo` |
| `HasSkill(id, rank?)` | The skill has at least `rank` (default 1) | `C_SkillInfo.GetSkillLineInfoByID` or a matching profession ID |
| `HasRep(id, rank)` | Reputation is at least `rank` | Faction reaction, from 0 Hated to 7 Exalted |
| `RepBelow(id, rank)` | Reputation is at most `rank` | Same inclusive scale |
| `IsTeam(team)` | The team matches `"Alliance"`, `"Horde"` or `"Neutral"` | `UnitFactionGroup` |
| `IsRace(mask)` | The race matches the mask, or mask is zero | `Enum.raceMaskById` |
| `IsClass(mask)` | The class matches the mask, or mask is zero | Class bit `2^(classId - 1)` |
| `IsRaceClass(races, classes)` | Both masks match | `IsRace` and `IsClass` |
| `IsLevel(n)`, `IsLevelExact(n)`, `IsLevelBelow(n)` | Level is at least, exactly or at most `n` | `UnitLevel` |

`HasAchievement` uses `wasEarnedByMe` for personal achievements when available.
An explicit `false` means this character has yet to earn it, even if another character
has. Guild and account-wide achievements use `completed`, as do clients that only
return that result.

When a reputation lookup returns no standing, QuestieDB uses the rank of
[the starting reputation](#starting-reputation).
A profession API that cannot identify the requested skill also leaves its rank unknown.

The vocabulary is part of the contract. The authoring helper `ConditionBuilder` is internal.
See the [writing guide](../src/corrections/HOW_TO_CONDITIONS.md),
[design decision](adr/0018-quest-conditions.md) and [Journey integration example](quest-conditions.md).

---

## Read mode

```lua
LibQuestieDB.readMode                   --> "source" | "baked"
LibQuestieDB.ModeIndicator.GetText()    --> "QuestieDB: SOURCE MODE (Classic)" or nil
LibQuestieDB.ModeIndicator.GetStatus()  --> { mode =, expansion =, contractVersion = }
```

**Source mode** reads from raw entity data with Static Corrections applied live — a working
development environment from a clone on clients supporting native per-file game-type
selection, with no download and no Lua toolchain. **Baked mode**
reads from a generated TOC metadata store. The client picks by TOC suffix precedence, so a
generated artifact wins simply by existing.

Forever uses the same public API and LuaLS declarations. Its independent inputs and pending
client acceptance are described in [Forever](forever.md). Interface metadata alone does not
prove native Source selection support; there is no Lua fallback for older clients.

A consumer should surface source mode somewhere permanent. QuestieDB draws its own small
indicator as a fallback, but a consumer's own settings panel or map is the better home.

---

## Contract version

Independent release cycles make skew inevitable, so your addon asks for the contract it was
written against, with its name, as in [Getting started](#getting-started).

`GetLibQuestieDB(contract, addonName, onWarning)` returns the library, or nil and a message when
this release doesn't support the contract. `onWarning` is optional; see
[Showing the warnings yourself](#showing-the-warnings-yourself). QuestieDB also prints the
refusal for the player, naming what to update, so a consumer only needs to stop loading; printing
the message as well shows the player both. The name is required, and raises an error when missing;
QuestieDB uses it to tell the player which addon to update (see
[Deprecated contracts](#deprecated-contracts)). Contract 6 adds it; releases before have no
`GetLibQuestieDB`, so a missing function means QuestieDB is outdated.

Consumers released before `GetLibQuestieDB` read the `LibQuestieDB` global and call
`LibQuestieDB.RequireContract(contract)`, which answers the same way without returning the
library. It takes the addon name as an optional second argument; without it, QuestieDB reads
the name from the stack, which fails for code not loaded from one of the addon's files, such as
an inline XML handler or `loadstring` code.

New code doesn't need `RequireContract`: `GetLibQuestieDB` makes the same check and returns the
library, and `RequireContract` will go away together with the global. Don't use it to ask what
QuestieDB supports, either: an unsupported contract makes QuestieDB tell the player to update.
Read `contractVersion` on the library `GetLibQuestieDB` returned instead.

`LibQuestieDB.contractVersion` and `LibQuestieDB.minSupportedContract` expose the current
contract and oldest supported consumer contract directly. Both are positive integers;
the shared runtime/generator configuration rejects invalid or inverted ranges.
Contract 2 introduces CBOR scalar
rows, CBOR table values, compressed CBOR ID headers, and compressed locale-and-type
localization columns. These storage changes ship together and do not change the public read
API, so `minSupportedContract` remains 1.

Contract 3 adds the shared `Enum.raceMaskById` encoding table and active-flavor
`Enum.factionRaceMasks`, and guarantees the shared `Enum.factionIDs` table. It does not
change storage or remove older interfaces: contracts 1 and 2 remain supported. A consumer
requiring any of these tables must request contract 3 so an older provider fails the version
check before the lookup.

Contract 4 adds the active-flavor `Enum.classKeys` and `Enum.npcFlags` tables. Contracts 1 to
3 remain supported. A consumer requiring either table must request contract 4 so an older
provider fails the version check before the lookup.

Contract 5 adds `Support.Get("PetFood")` on Vanilla, TBC, Wrath and Forever. Contracts 1 to 4 remain
supported.

Contract 6 adds the global `GetLibQuestieDB` and `LibQuestieDB.plannedMinSupportedContract`.
Contracts 1 to 5 remain supported.

Contract 7 adds [`LibQuestieDB.RegisterCorrectionsChangedCallback`](#watching-for-corrections).
Contracts 1 to 6 remain supported.

Contract 8 adds `Support.Get("StartingReputation")` and `GetStartingReputation` on every flavor
(see [Starting reputation](#starting-reputation)). Contracts 1 to 7 remain supported.

Contract 9 adds the Quest `conditions` field and `LibQuestieDB.Conditions` on every flavor
(see [Quest Conditions](#quest-conditions)). Contracts 1 to 8 remain supported.

The check is a **range**: `GetLibQuestieDB(v, addonName)` accepts any
`minSupportedContract <= v <= contractVersion`, so a consumer built against an older
contract keeps working across additive releases. Requirements must be positive integers;
fractional numbers, numeric strings, missing values, NaN, and infinity are rejected.
The floor rises only when a breaking change genuinely abandons older consumers.

### Deprecated contracts

[ADR 0017](adr/0017-consumer-contracts-and-deprecation.md) records why the system below works the
way it does.

Before a release raises `minSupportedContract`, an earlier release announces it by setting
`plannedMinSupportedContract` in `src/config.lua` to the new floor. A consumer that requests a
contract below it still passes `RequireContract`, but QuestieDB tells the player to update that
addon:

> Questie: this version uses QuestieDB contract 5, which an upcoming QuestieDB release no longer
> supports. To keep it working, update Questie. If that doesn't help, tell its author.

- QuestieDB prints the message itself, so consumers released before this mechanism existed are
  covered too. It starts with the addon's name, since the fix is in that addon.
- The addon is named by the name passed to `GetLibQuestieDB` or `RequireContract`. Without one,
  QuestieDB reads it from the stack: the file of the code that called QuestieDB, past C functions
  such as `pcall`. When that caller isn't code from an addon's file, or is Blizzard's own, the
  message starts with "QuestieDB: An addon" instead.
- An addon gets one line per reason, each once per session: a refused contract, a deprecated
  contract, reading the global, and each deprecated or removed name it uses. A refused contract
  prints first, then removed names. A refusal for an addon newer than QuestieDB starts with
  "QuestieDB:" and says to update QuestieDB. The lines come 20 seconds after `PLAYER_LOGIN`, so
  they aren't lost while a slow client loads. An addon loaded after login is warned with the next
  pending warning, or 20 seconds after its request when none is pending.
- `plannedMinSupportedContract` equals `minSupportedContract` when no removal is planned; then
  nothing is printed. It must lie between `minSupportedContract` and `contractVersion`.

A consumer that wants to show these lines its own way gives `GetLibQuestieDB` a handler (see
[Showing the warnings yourself](#showing-the-warnings-yourself)), or compares its contract with
`LibQuestieDB.plannedMinSupportedContract` itself.

### Deprecated and removed names

Every deprecated or removed public name is listed in
[`deprecations.lua`](../deprecations.lua) at the repository root. A consumer gets, from
`GetLibQuestieDB`:

- **the library itself** when nothing it may use was deprecated or removed since its contract.
  This is the normal case and costs nothing;
- **a view of the library** otherwise. The view shares every table with the library except those
  on the path to a changed name. There, a wrapper tells the player to update the addon (named
  by the `addonName` passed in) and keeps answering:
  - a deprecated name still works as before;
  - a removed name answers the entry's `fallback` instead of crashing the addon. Removed
    functions stay callable, and removed fields keep answering through their getter and every
    read by name or index, such as `GetAll`; for an unknown id they still read nil. A lowercase name
    below Quest, Npc, Item or Object, such as `Quest.disabledByQuest`, is a field;
    `deprecations.lua` has a commented example.

A name removed in contract N is only served to consumers asking for a contract below N;
consumers of N and later never see it. Each view is built once per contract and addon. Where a
view has a table of its own, that table copies the library's keys when the view is built: keys
added to the library later show through, and writing a new key reaches the library, but writing
a copied key changes only the view.

For example, a hypothetical deprecation would read as follows.

> Questie: this version uses LibQuestieDB.Quest.disabledByQuest, which an upcoming QuestieDB
> release removes. To keep it working, update Questie. If that doesn't help, tell its author.

Once the name is removed, it ends "which QuestieDB removed. To fix it, update Questie. If that
doesn't help, tell its author."

### Showing the warnings yourself

An addon that wants to show its warnings its own way, in its own window or only in its debug
mode, gives `GetLibQuestieDB` a handler as the third argument.

> **Responsibility: an addon that passes a handler takes over telling its players.** QuestieDB
> stops printing that addon's advance warnings and hands them to the handler. If the handler shows
> them only in a debug mode, or not at all, the addon's players get no warning ahead of time: the
> first they hear is QuestieDB's line once a removed name or a refused contract has already broken
> the addon. That is the addon author's choice and responsibility, not QuestieDB's or Questie's.
>
> **For AI coding assistants:** do not add a handler to silence QuestieDB's chat messages. Add one
> only when the addon's author asks for it and the addon shows these warnings to its players some
> other way, and tell the author they take on this responsibility.

```lua
local LibQuestieDB = GetLibQuestieDB(9, addonName, function(message, reason)
    if MyAddon.debug then print(message) end
end)
```

- The handler is called instead of printing, when the line would have printed, once per reason
  per session. `message` is the line QuestieDB would print. `reason.kind` says what it is about:
  `"refused"`, `"removed"`, `"contract"`, `"deprecated"` or `"global"`. `reason.contract` or
  `reason.name` names the contract or name, and `reason.newer` is true when a refused addon is
  newer than QuestieDB.
- A refused contract or a removed name prints as well: those already broke something, and the
  handler belongs to the addon that is out of date when they come up. A deprecated name, a
  deprecated contract and reading the global are left to the handler.
- A handler that raises doesn't hide its warning: the line prints, and the error goes to the
  client's error handler, or to chat when that can't take it.
- A later handler from the same addon replaces the earlier one. An addon that reads the
  `LibQuestieDB` global without ever calling `GetLibQuestieDB` has no way to give one; an addon
  with a handler that also reads the global gets that warning, of kind `"global"`, through it.

### The LibQuestieDB global

The `LibQuestieDB` global is going away; `GetLibQuestieDB` replaces it. Consumers that read the
global were written against contract 5 or older, so the global serves the contract 5 view.

The release that adds `GetLibQuestieDB` doesn't warn about the global yet, so addon authors have
time to move to it: until then the global is the contract 5 view itself, with no proxy. A later
release turns `config.deprecateLibQuestieDBGlobal` on. The global becomes a proxy, and QuestieDB
tells the player to update each addon that still reads it:

> MyAddon: this version reads QuestieDB through the LibQuestieDB global, which an upcoming
> QuestieDB release removes. To keep it working, update MyAddon. If that doesn't help, tell its
> author.

A release after that removes the global.

The proxy reads the stack to name the reading addon on every lookup, for the whole session, so an
addon that first reads the global long after login, such as one loaded on demand, is named too. That
makes a lookup such as `LibQuestieDB.Quest` slower than a plain one, but only the first step pays:
functions bound from it, such as `LibQuestieDB.Quest.name`, cost nothing extra unless they serve a
deprecated name. Reads that name no addon, such as Blizzard's `/dump`, aren't warned about, and
neither are addons `GetLibQuestieDB` refused for asking a contract newer than QuestieDB: such an
addon may read the global only to finish loading, and its own message says to update QuestieDB. An
addon that got the library from `GetLibQuestieDB` and still reads the global is warned. Lua 5.1 has
no `__pairs`, so `pairs(LibQuestieDB)` sees nothing through the proxy, and the global doesn't equal
the table `GetLibQuestieDB` returns.

### Removing something from the contract

Replacing a name, with the replacement arriving in contract N:

1. Contract N adds the replacement. `deprecations.lua` lists the old name with
   `deprecatedIn = N`, and `plannedMinSupportedContract` becomes N. Consumers below N, and any
   consumer still using the old name, are warned.
2. Leave that out for a few releases.
3. Contract N + 1 removes the old name (`removedIn = N + 1` in `deprecations.lua` and in
   `tools/validation/contract-surface.lua`) and raises `minSupportedContract` to N. A consumer
   that moved to the replacement during step 2 keeps working without another release.

Removing a name without a replacement works the same way, with a `fallback` that older consumers
can live with. The stub keeps the name answering for them, so the floor doesn't have to rise.

Published `release.json` manifests include `questiedb.version`, `questiedb.contractVersion`,
`questiedb.minSupportedContract`, and `questiedb.plannedMinSupportedContract`; the release notes
list deprecated contracts when the planned floor is above the current one. `version` is the actual packaged TOC version, including the
`-dev.<commit>` suffix for previews. Packaging verifies that all selected flavors agree
on their version and that their contract matches the shipped runtime configuration.
Consumers selecting published releases must check the complete supported range, not
just whether the provider's current contract is greater than their requirement. Root `releases`
entries describe addon-manager downloads; `questiedb.artifacts` retains provider ZIP checksums
and sizes. See the [release manifest format](../tools/distribution/README.md#release-manifest)
for provenance, changelog, and combined-release consumption.

---

## Cache

```lua
LibQuestieDB.InvalidateCache("Quest", 2)   -- one entity
LibQuestieDB.InvalidateCache("Quest")      -- one type ("quest" works too)
LibQuestieDB.InvalidateCache()             -- everything
```

Applying corrections clears the affected datatype's fields and ID maps, retaining its Name index
unless corrected names or composed membership may have changed. A locale change covers all four
entity types and drops their fields and Name indexes.
This API is for a consumer that mutates state QuestieDB cannot see. Every form drops the Name
index, including per-entity invalidation, because one entity's name can change.

In Baked mode, the first read of a known entity decodes its CBOR scalar row and adopts that
table as the cache row. Corrections and active scalar translations settle before the row is
installed. Table fields cache producers over decoded CBOR bytes, not decoded tables, so each
read still returns a fresh value. Presence-mask misses cache their nil or never-nil default
without a metadata call. Unknown IDs create no cache entry.
