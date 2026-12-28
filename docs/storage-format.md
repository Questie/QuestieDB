# Baked storage format

A full build consists of `QuestieDB_<Flavor>.toc`, `src/baked/<Flavor>.lua` and nine
`src/baked/<Flavor>/<locale>.lua` files. The client selects a suffixed TOC before the
committed Source TOC. That TOC loads the schema and codec, the entity file, the matching
language file if present, then the Baked reader. The reader checks the payload format and
the TOC's `X-Flavor` and `X-BUILD-ID` before Dynamic Corrections register. See
[ADR 0018](adr/0018-baked-lua-payloads.md) for the tradeoffs and measurements.

Only small addon and build headers belong in the TOC. The offline checks budget 64
directives and 16 KiB for all directive lines together, including localized headers
and line endings. File references and comments do not count toward that budget.
The existing 1,023-byte limit applies to each line. Metadata keys must be distinct
under case folding. Generation checks both kinds of TOC before replacing them.

For example, the committed Source TOC is about 34 KB, of which only 761 bytes are
the 19 metadata directives (LF endings). The 434 file references all belong to one
addon. The [12.2 PTR notes](https://warcraft.wiki.gg/wiki/Patch_12.2.0/API_changes#2026-12-08)
describe a metadata limit. They give no separate size limit for the file list.
See [ADR 0018](adr/0018-baked-lua-payloads.md) for the client verification still needed.

## Lua payload

The file receives the addon's normal varargs and assigns one table. This abbreviated
example shows the shape for quests.

```lua
local _, db = ...
db.bakedData = db.Meta.codec.newPayload(3, "Forever", true, "Forever-12345678-9abcdef0", {
  Quest = {
    ids = "...",
    rows = { [0] = "...", [1] = "..." },
    tables = { [2] = { [0] = "..." } },
  },
  -- Npc, Item and Object use the same structure.
})
```

Every string shown as `"..."` contains deterministic CBOR, compressed with zlib level 9
and base64 encoded. The generator sorts encoded CBOR map keys at every nesting level.
Lua literals hold only controlled keys, numbers, booleans and text. Long blocks need
no chunk markers. The payload format version is separate from the public API contract.

## Build identity and replacement

Format 3 binds the selector, entity chunk and all language chunks to one build.
`src/meta/codec.lua` owns the private format, payload initialization, file compatibility,
page addressing and language attachment. Both package preflight and the game use it.
The reader compares the IDs written by the generator without hashing or decoding pages
at login. A format 2 build needs regeneration.

The build ID contains the flavor and two Adler-32 checksums over deterministic CBOR.
The first covers the format version, flavor, localization schema and each entity type's
encoded ordered ID list. The second covers the actual entity columns and language blocks
before the ID is added. Neither the timestamp nor the producing Git commit participates.
These checksums detect accidental mismatches. Release verification still uses SHA-256.

This matters even when two builds have the same number of entities. With base IDs
`[2,3]`, the second translation belongs to ID 3. In a newer build with IDs `[1,2]`,
the same position now belongs to ID 2. A stale language file must fail before a provider
can return the wrong name.

Generation stages each flavor under `.out/generate-<Flavor>/`, reads the staged files
back and compares them with the composed data. It checks destination writability,
moves the old selector aside first, saves the old data and installs the new selector
last. A failed replacement restores the previous files in reverse order. A successful
`--no-l10n` build retires the previous generated language files.

This is rollback on ordinary file errors. A process kill or machine failure can interrupt
the sequence. A failed rollback leaves the selector disabled and preserves the remaining
backups under `previous/` in the staging directory. A new run refuses to overwrite a
pre-existing staging directory. See [recovery instructions](../README.md#recovering-an-interrupted-build).

## ID lists and pages

Each type's `ids` block holds its ascending base ID list. The reader decodes all four
lists and builds existence maps at load. A type omitted with `--types` has an empty list
and empty columns. An ID added by a Dynamic Correction belongs to the composed view only.

The scalar column and each table column use the same address. For ID `id`, select
`page = floor(id / 64)` and `slot = id % 64 + 1`. ID 63 occupies page 0 slot 64,
ID 64 occupies page 1 slot 1. Pages may have holes. Empty pages are omitted.

The first read of a page replaces the compressed string with a table mapping slots to
CBOR byte strings. The outer CBOR decode leaves those strings intact. A read decodes only
the requested slot. Opening a scalar page never opens a table column. Open pages stay
available through cache invalidation and locale changes.

## Scalar rows and tables

Every known ID has a scalar slot, even if it encodes an empty row. A scalar row contains
numeric field indices for nonzero numbers and non-nil strings, including `""`. Constants
use schema defaults. The optional `p` field sums `2 ^ (fieldIndex - 1)` for each stored
table field. Generation rejects schemas wider than 52 fields to keep masks exact.

For quest 2, `rows[0]` slot 3 supplies the scalar row. When the bit for
field 2 is set (mask value 2),
`tables[2][0]` slot 3 supplies `startedBy`. A clear bit uses the field default without
opening a page. A missing row or a missing table marked present is corruption.

The composed cache owns each decoded scalar row. Table producers keep their CBOR bytes
and deserialize them on every call to return fresh mutable trees. `GetRaw` bypasses
the composed cache. Raw coordinates retain every authored or calculated bit (ADR 0006).
Sparse arrays preserve positions through CBOR nulls.

## Localization blocks

`config.l10nFields` defines the column order and shapes published as `l10n.fields`.
Source and Generation share the lookup adapter in `src/l10n/source/_begin.lua`.
It maps raw tuple positions to named fields and cleans display values. Baked
clients load the compact schema and skip the adapter.

There is one block per non-English locale and selected entity type. The ordinary columns
use **positions in the ascending base ID list**, independent of the page address. A nil
hole falls back to the corrected English field. Quest columns contain names, objective
lists and an English-to-translated-text dictionary for extra objectives. NPC columns
contain names and subnames. Item and Object have one name column each.

A Baked TOC selects a single file by client text locale. For example, the German line is

```toc
src\baked\Forever\deDE.lua [AllowLoadTextLocale deDE]
```

The generated file adds a set of type blocks to the table initialized by the entity file.

```lua
local _, db = ...
db.Meta.codec.attachLocale(db.bakedData, "deDE", {
  buildId = "Forever-12345678-9abcdef0",
  Quest = "...", Npc = "...", Item = "...", Object = "...",
})
```

The inventory ships in full, but only the selected locale enters Lua memory. English
loads none. Missing blocks for a selected entity type or a missing client file are
errors. `--no-l10n` sets `localized = false` and omits the language entries entirely.

`SetLocale` only uses files already loaded. A different UI language or a custom locale
can still select Dynamic Translation Corrections. Untranslated fields fall back to
corrected English. The offline sweeps load all declared language files to check them
against their sources. Artifact tests separately check the client selection of each file.

## Build metadata

The committed `QuestieDB.toc` owns the maintained `## Version: X.X.X`; regeneration preserves
it. Baked TOCs use `X.X.X-dev.<seven-character commit>` by default, or exactly `X.X.X` when
`QUESTIEDB_RELEASE=true`. The rolling GitHub pre-release is tagged `preview`; full releases
use `vX.X.X`. These addon versions are separate from the storage/API contract version.

Each generated flavor TOC records the build provenance.

```toc
## X-BUILD-ID: <flavor and layout and content checksums>
## X-BUILD-COMMIT: <sha or 40 zeros>
## X-BUILD-TIME: <ISO 8601 UTC>
```

`X-BUILD-COMMIT` is `git rev-parse HEAD`, or forty zeros when git is unavailable.

The producer commit identifies the generator and all owned entity, correction, localization,
and support inputs. Generation and verification require no external Questie checkout.
The former `X-QUESTIE-COMMIT` header and release-manifest `questieCommit` field were migration
stamps, not current inputs; new builds omit both. See
[ADR 0014](adr/0014-owned-data-after-migration.md).

## Nil and empty semantics

These read semantics preserve the consumer contract established during migration. They are
QuestieDB's maintained contract, not a requirement to compare against the retired compiler.

| Source value | Read back as | Note |
| --- | --- | --- |
| constant field | schema placeholder | Raw values are obsolete and no scalar-row slot is stored |
| number `nil` | **`0`** | Lossy, and deliberate — Questie's writers emit `value or 0` |
| number `n` | `n` | |
| string `nil` | `nil` | |
| string `""` | `""` | Empty is **distinct** from nil and must survive |
| table `nil` | `nil` | |
| table `{}` | **`nil`** | Empty tables never come back; both collapse to nil |
| `questgivers` / `objectives` structure | **`{}`** | These two readers build a table unconditionally, so `startedBy`, `finishedBy` and `objectives` are never nil for an entity that exists (ADR 0005). Absence still encodes it — the reader reconstitutes `{}` from the structure, so no bytes are stored |
| pair `{0, 0}` | `nil` | Questie's documented hack for coordinate-style pairs |
| unknown entity ID | `nil` | No pointer exists |

Two consequences for implementation:

- **Numeric getters must default to `0`, never `nil`.** An absent scalar-row slot means the
  field was nil or zero at source, and Questie returns `0` there. Note `0` is truthy in Lua,
  so consumers already test `~= 0` rather than truthiness; returning `nil` would change
  behaviour.
- **Ordinary table getters return `nil`, never an empty table.** The three never-nil fields
  above are explicit exceptions.

CBOR represents an empty string directly, so `""` occupies a scalar-row slot while nil has
no slot. Questie's compiler instead uses a literal `"nil"` sentinel and cannot represent a
genuine string with that value. QuestieDB needs no inference or sentinel on the entity path.

### Element-level, not field-level

**This section previously claimed the table above governs a *field's* value, and that nested
content is preserved verbatim with coordinates as the sole exception. That was wrong**, and
the migration reference differential proved it: coordinates were
not the exception, they were the one nested case anyone had checked. Questie's `nil number ->
0` rule applies **element-wise inside structured values too** — its tuple writers emit
`value or 0` and its readers read back every slot they wrote:

| Structure | Slot | Reads back as |
| --- | --- | --- |
| `objective` (creature/object/item) | `[3]` icon | `0` |
| `spellobjective` | `[3]` item | `0` |
| killcredit rows inside `objectives` | `[4]` icon override | `0` |
| `extraobjectives` rows | `[4]` objectiveIndex | `0` |

String slots are **not** padded: they are written `value or ""` and read back as nil for `""`.

Coordinate tuple shape remains a deliberate nested normalization, but `x` and `y` retain raw
precision (ADR 0006). Some legacy nested behaviors, such as converting absent objective text
to an empty string,
were deliberately not reproduced. The [migration checkpoint](adr/0014-owned-data-after-migration.md)
preserves the measured divergences; new data changes do not update that evidence.

## Round-trip requirement

For every entity, every field: decoding the stored value must reproduce the source value under
the semantics above. Coordinate-bearing structures reproduce raw authored or Derived Pass
values exactly. Round-trip Verification is a required CI gate, not a smoke test.
