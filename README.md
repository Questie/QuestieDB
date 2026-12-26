# QuestieDB

QuestieDB owns the database Questie consumes and the offline generator that prepares
the Baked Lua files. WoW selects the data for the current client through the addon's TOC.

Quests, NPCs, items and objects for Classic Era, TBC, Wrath, Cataclysm, Mists and Forever. Baked
artifacts ship nine language files. WoW loads only the matching text locale. Dynamic
Translation Corrections can also supply any custom non-English locale. Source and Baked modes
return the same base entity values.

---

## Two modes, and the client picks

The client searches for flavour-suffixed TOCs first and falls back to `QuestieDB.toc` only if
none are found. That rule selects the mode at no cost: **a generated artifact wins simply by
existing.**

| | Source mode | Baked mode |
| --- | --- | --- |
| TOC | `QuestieDB.toc` (committed) | `QuestieDB_Vanilla.toc` etc. (generated, gitignored) |
| Reads resolve from | raw entity data | CBOR rows and tables in the generated Lua file |
| Static Corrections | applied live | already folded in |
| Base translations | raw `l10n/` lookups, client locale only | client locale only via `[AllowLoadTextLocale]` |
| Dynamic Translation Corrections | any active non-English locale | any active non-English locale |
| Requires | a clone and native per-file game-type selection | one bootstrap command, or local Generation |

On clients with native per-file game-type selection, a fresh clone needs no download or
Lua toolchain. Historical Interface metadata alone does not establish that support; older-client
Source acceptance remains pending. See
[Forever and client acceptance](docs/forever.md#client-support-and-acceptance) for the limited
mixed-token live-probe result and outstanding checks. Generation reads the owned localization
sources in `l10n/` and needs no Questie checkout or network access. It fails before writing output if required lookup files are missing.
Use `--no-l10n` only for an intentional partial artifact.

---

## For consumers

Start at **[`docs/api.md`](docs/api.md)**. It is written so a third-party addon author needs no
source reading. Release zips also include LuaLS declarations under `QuestieDB/Types`; point the
consumer's `workspace.library` at that folder for completion and diagnostics.

Get QuestieDB by asking for the contract your addon was written against, with your addon's name:

```lua
local addonName, addon = ...
if not GetLibQuestieDB then
    print(addonName .. " needs a newer QuestieDB. Update QuestieDB.") -- Older than contract 6.
    return
end
local LibQuestieDB = GetLibQuestieDB(7, addonName)
if not LibQuestieDB then
    return -- QuestieDB tells the player what to update.
end
addon.LibQuestieDB = LibQuestieDB

print(LibQuestieDB.Quest.name(2))  --> "Sharptalon's Claw"
```

Read everything through that `LibQuestieDB` local, as below.
[Getting started](docs/api.md#getting-started) shows how your addon's other files start, and
says why the `LibQuestieDB`, `QuestDB`, `NpcDB`, `ItemDB` and `ObjectDB` globals are not for
addon code.

```lua
LibQuestieDB.Quest.name(2)                       --> "Sharptalon's Claw"
LibQuestieDB.Quest.requiredLevel(2)              --> 20
LibQuestieDB.Npc.spawns(30)                      --> { [12] = { {36.43, 55.89}, ... } }

-- On a German client, return to its built-in translations after selecting English.
LibQuestieDB.l10n.SetLocale("enUS")
LibQuestieDB.l10n.SetLocale(LibQuestieDB.l10n.DetectLocale())

-- The Darkmoon Faire is in Mulgore this month: show its ticket redeemer only there. The write
-- shows immediately, and writing nil to the slot when the faire leaves withdraws it.
local npcKeys, zoneIDs = LibQuestieDB.Meta.Npc.keys, LibQuestieDB.Enum.zoneIDs
LibQuestieDB.GetRegistrar("MyAddon").Set("Npc", "DarkmoonFaire", {
    [14828] = {
        [npcKeys.spawns] = { [zoneIDs.MULGORE] = { {37.24, 37.67} } },
        [npcKeys.zoneID] = zoneIDs.MULGORE,
    },
})
```

[Corrections](docs/api.md#corrections) has real examples of the other forms: a provider function
that depends on the player's faction, adding or removing single list entries, and translations.

Names QuestieDB deprecates or removes are listed in [`deprecations.lua`](deprecations.lua). An
addon using one keeps working, and the player is told to update it;
[ADR 0017](docs/adr/0017-consumer-contracts-and-deprecation.md) explains how.

Three behaviours to internalise before writing anything:

* **Numeric getters return `0`, never `nil`.** Test `~= 0`, not truthiness.
* **Every table read returns a fresh, deeply independent copy you own.** Mutate it freely;
  the next read is unaffected, and `CopyTable` is wasted work. `GetAllIds` is the one
  exception: it hands back a shared table, so treat that one as read-only.
* **Non-English translations are authoritative for translatable fields.** Publish translated
  entity text through `LibQuestieDB.l10n.SetCorrection`, not an ordinary entity Correction.
  The locale may be one of the nine generated locales or a custom non-English locale.

---

## For contributors

There are two tiers of tooling. Correction work needs only a Lua interpreter, on any
operating system. The full validation and release toolchain adds Python.

### Working on corrections

Corrections are maintained under `src/corrections/<expansion>/`. Their original format came
from Questie's `Database/Corrections`, and the
[Questie wiki page on corrections](https://github.com/Questie/Questie/wiki/Corrections) still
applies. On clients supporting native file selection, a clone junctioned or symlinked into
`Interface/AddOns` runs your edits live in Source mode; nothing needs generating for that.
Generation produces the Baked artifact and lets you run offline checks against your change.

For available field names and their meanings, read the commented `keys` tables in:

- [`src/meta/questMeta.lua`](src/meta/questMeta.lua): `QuestieDB.questKeys`
- [`src/meta/npcMeta.lua`](src/meta/npcMeta.lua): `QuestieDB.npcKeys`
- [`src/meta/itemMeta.lua`](src/meta/itemMeta.lua): `QuestieDB.itemKeys`
- [`src/meta/objectMeta.lua`](src/meta/objectMeta.lua): `QuestieDB.objectKeys`

Correction providers receive authoring views derived from these schema keys through
`QuestieLoader:ImportModule("QuestieDB")`. Keep using names such as `questKeys.requiredLevel`;
there is no separate field-key definition to maintain or schema file to load inside a correction.

For table edits, use the provider's `QuestieDB.*Keys` aliases (or `LibQuestieDB.Enum.*Keys`):

```lua
[questKeys.finishedBy_add] = { [2] = {424005} },
[itemKeys.relatedQuests_remove] = {7786},
```

These work in Static and Dynamic Corrections. Add/remove preserves unsupplied groups and
compares complete rows, not list positions or just IDs. See the
[shape rule matrix](docs/api.md#table-addremove-operations) for all ten canonical shapes,
atomic records, validation and conflicts. Ordinary replacement and `{}` deletion are unchanged.
Regenerate or update older Baked builds before using operations. No reverse links are
added automatically. The shared behavior suite runs without Generation.

```sh
lua5.1 test.lua table-corrections correction-enums corrections set-corrections lua-types
```

Windows x64 and Linux x64 include Lua 5.1.5 in
[`tools/lua-binary/`](tools/lua-binary/README.md). From Bash:

```sh
./generate.sh Vanilla
```

| Shell/platform | Interpreter selected by `generate.sh` |
| --- | --- |
| Git Bash on Windows | Bundled `tools/lua-binary/lua.exe` |
| Linux/WSL x64 | Bundled static `tools/lua-binary/linux-x64/lua` |
| macOS | Installed `lua5.1`, `lua`, or `luajit` reporting Lua 5.1; otherwise an error |

On macOS, install Lua 5.1 or LuaJIT, for example `brew install luajit`. Other architectures
can use an installed Lua 5.1 interpreter by setting `LUA=/path/to/lua5.1`.

From Windows Command Prompt or PowerShell, use `generate.cmd`:

```powershell
.\generate.cmd Vanilla
.\tools\lua-binary\lua.exe verify.lua Vanilla
```

Omitting the flavor generates all six. Double-clicking `generate.cmd` also keeps the results
visible afterward. Both Generation shortcuts honor an explicit `LUA` and forward options to
`generate.lua`. Ordinary Generation needs no Python, LuaRocks or runtime installation on the
bundled platforms.

For direct Lua commands below, substitute the bundled path on Windows/Linux, or your installed
Lua 5.1-compatible command on macOS. LuaJIT reports `_VERSION` as Lua 5.1 and is accepted.

The loop, from the repository root:

```sh
lua5.1 generate.lua Vanilla          # regenerate one flavor (Vanilla also serves SoD)
lua5.1 verify.lua Vanilla            # every read of the artifact matches the corrected input
lua5.1 validators/run.lua Vanilla    # cross-entity invariants; fails only on findings not in the baseline
```

Flavors are `Vanilla TBC Wrath Cata Mists Forever`; `generate.lua all` does all six, which takes
several minutes and up to a couple of gigabytes of memory for Mists, so generate only the
flavor you are testing. Every script prints its options with `--help`. Nothing here needs
Python, Git, Bash, or network access; Git only adds the commit hash to the artifact's version
when it is present.

Each full build creates a gitignored TOC, an entity file and nine language files per
flavor. For Forever these are `QuestieDB_Forever.toc`, `src/baked/Forever.lua` and
`src/baked/Forever/<locale>.lua`. Regenerate older builds before testing. Removing
the flavor TOC returns a source checkout to Source mode.

The committed Source TOC is about 34 KB because it lists the source files for every
flavor. Only its 19 header directives use the [metadata budget](docs/storage-format.md).
Generation checks that budget before writing Source and Baked TOCs.

For a local test of another language, temporarily remove the `[AllowLoadTextLocale deDE]`
condition from the German line in the **generated** flavor TOC, reload, and call
`LibQuestieDB.l10n.SetLocale("deDE")`. Regeneration restores the condition. Keep this
override out of commits and packages. The offline checks already exercise every language.

The entity file contains compressed ID lists and entity pages. Reading
a scalar opens only its row page. Large table fields such as spawns have their own pages.
See the [storage format](docs/storage-format.md) and [measurements](docs/adr/0018-baked-lua-payloads.md).

### Recovering an interrupted build

The generator stages and checks each flavor before replacing it. The game and packager
reject files from different builds. Regenerate older Baked output after updating the reader.

If Generation reports an existing `.out/generate-<Flavor>/` directory, first check whether
another generator is running for that flavor. If it was interrupted, move that directory
aside to preserve any backups under `previous/`, then regenerate the complete flavor.
For example, run `./questiedb.sh generate Forever` or `.\questiedb.ps1 generate Forever`.
Keep the backups until the new build passes its checks.

### Understanding validation failures

`validators/run.lua` prints every new finding with the entity's name and ID, affected fields,
current values, the rule they break, and input files to inspect. Spawn errors distinguish
ordinary coordinates without a map route from dungeon markers with missing or unusable entrances.
The saved report includes the same explanations for all findings, including accepted ones:

```sh
lua5.1 validators/run.lua Forever
# Full report: .out/validators/Forever/report.txt
lua5.1 validators/run.lua Forever --raw  # compare with the uncorrected entity data
lua5.1 test.lua validator-diagnostics validator-checks forever-data  # output fixtures; no generated TOCs needed
```

Normal validation checks data after Static Corrections and Derived Passes. The value reported
may therefore come from a Correction rather than the raw data file. `--raw` helps distinguish
those cases; it can expose problems the existing Corrections already fix.

`known findings` are recorded in `validators/baseline/<Flavor>.txt`; they do not fail the run.
`new problems` and `validation errors` do. A validation error means a check could not finish
or its findings could not be accounted for, not that the data was accepted. Review cleared
findings before updating a baseline. Do not update it merely to silence a new problem.
The `Finding key` remains the stable baseline identity; names and explanations do not change it.
`--quiet` suppresses console messages, not the detailed report or failure exit code.

### The full toolchain

The root command orchestrates generation and every validation gate, in parallel, with per-job
logs under `.out/checks/`:

```sh
./questiedb.sh generate                    # generate every flavor
./questiedb.sh generate Vanilla            # generate one flavor
./questiedb.sh check Forever               # standard validation bundle for one flavor
./questiedb.sh check Vanilla
./questiedb.sh test Wrath                  # shared tests and existing Wrath artifact tests
./questiedb.sh verify equivalence Vanilla Mists
./questiedb.sh all                         # Generation, standard gates, and unit tests
./questiedb.sh package all                 # package already-generated artifacts
```

It needs Python 3.8+ in addition to Lua. On Windows, use the same arguments with
`./questiedb.ps1`, or invoke `py -3 tools/cli/questiedb.py` directly if PowerShell script
execution is restricted. The POSIX-shell and PowerShell launchers only locate Python and
forward arguments and exit codes. Command parsing, scheduling, timing, logging, and checksums
live in one Python standard-library implementation. No Bash installation, GNU utilities, or
pip packages are needed.

Run `./questiedb.sh --help` for every gate and option. On Windows/Linux x64, the runner prefers
the matching bundled interpreter. Otherwise it tries `lua5.1`, `lua`, then `luajit` on `PATH`,
accepting only an interpreter that reports Lua 5.1.
`LUA` and `--lua=` can select another Lua 5.1-compatible executable explicitly.
`all` validates but does not package;
packaging and bootstrap are separate commands, and bootstrap does not require Lua.
The `test` task runs shared Lua suites once, artifact suites for each selected flavor, and
all offline Python suites, including generation, packaging, bootstrap and release tests.
Generate the selected artifacts first. No test scope requires a Questie checkout.

The individual entry points remain useful while developing a gate. The Lua ones need only Lua:

```sh
lua5.1 generate.lua all
lua5.1 verify.lua
lua5.1 equivalence.lua
lua5.1 equivalence.lua Forever --baked-root=/path/to/extracted/QuestieDB
lua5.1 validators/run.lua
lua5.1 test.lua
lua-language-server --check=src/types --checklevel=Warning --check_format=pretty
```

Without flavor names, `verify.lua` and `equivalence.lua` discover generated builds.
Naming a flavor requires it to exist. All three Lua commands validate `--types`.
Generation and verification accept `--fields` drawn from the selected types.
For a smaller check, verification and equivalence accept a positive integer
`--sample=N` and sample up to N IDs per type for field comparisons.

Use `--toc-dir=DIR` for generated files with
the checkout runtime, or `equivalence.lua --baked-root=DIR` to test an unpacked
addon's TOCs, Lua payloads and runtime against the checkout's Source mode.

### Independent test scopes

CI and Release run shared checks alongside
[`database-checks.yml`](.github/workflows/database-checks.yml). Each flavor runs one job per
heavy check (Verification and Source/Baked Equivalence), and each job generates
its own TOC, entity file and language files, so a flavor finishes in one Generation plus its slowest check. Flavor unit tests
and data validators run with Verification. Determinism then requires every Generation of a
flavor to be byte-identical, one of them made by the bundled interpreter, which also proves each
check approved the bytes that were packaged. CI and Release both package all six flavors'
checked files together, only after every check passes. A flavor never requires another
flavor's generated output. Shared sources and configuration remain inputs.

The Lua harness exposes the same test scopes locally:

```sh
lua5.1 test.lua --shared                 # no generated TOCs required or discovered
lua5.1 test.lua --flavor=Wrath           # requires a complete, localized Wrath build
lua5.1 test.lua --flavor=Forever         # requires a complete, localized Forever build
lua5.1 test.lua --flavor=Wrath --list     # list selected suites without running them
```

Each flavor scope runs generic artifact checks and its own behavior tests. Vanilla owns the
Vanilla/SoD cases; Wrath owns Titan. Missing or incomplete selected artifacts fail rather than
skip. Forever's dataset and native TOC selection checks run in the shared scope; its flavor
scope runs the generic artifact checks. Shared and flavor tests use owned inputs and require
no external Questie checkout.

For fast checks of structured data through both real readers, run
`lua5.1 test.lua storage-contract`. Its [fixed behavior fixtures](docs/behavior-fixtures.md)
cover observed data shapes without loading production data or refreshing snapshots.

Named-suite and unfiltered `test.lua` runs retain opportunistic checks of available artifacts.
Use explicit scopes for required artifact coverage. The local command runner still uses phase
barriers: selected Generation jobs finish before Determinism, and both finish before checks.
It does not advance each flavor through those phases independently.

### Era-to-Forever coordinate conversion

Forever's coordinate-adjusted inputs are already adopted and selected by the runtime.
The DBC tools are for a deliberate new migration, not normal Generation or routine validation.
They compare explicit builds and create separate entity/Correction files without changing
Era inputs or runtime registration. Run a new migration only in an isolated workspace:

```sh
./questiedb.sh dbc-coordinates --from-build 1.15.9.69722 --to-build 1.60.1.69893 --allow-untracked-source --ui-map 1412 --point 44.18 76.06
./questiedb.sh convert-forever --from-build 1.15.9.69722 --to-build 1.60.1.69893 --allow-untracked-source --keep-unmapped --dry-run
```

Use the same arguments with `./questiedb.ps1` on Windows. Both commands download the DBC
SQLite to `.cache/dbc/dbc-source.db` only if missing; the private release needs an authenticated
`gh` login. Conversion also requires Lua 5.1. `--dry-run` validates temporary copies without
installing outputs, though it may populate that cache.

Review unmapped points before removing `--dry-run`. `--keep-unmapped` explicitly leaves those
coordinates unchanged; omitting it makes unresolved points block conversion. See
[DBC coordinate tools](tools/dbc/README.md) for all ten output paths, coverage flags,
provenance and overwrite protection. Existing authored Forever changes must be preserved.
The [current support-map workflow](docs/forever-data.md#how-it-works-now) is separate from
coordinate conversion and documents consumer compatibility links that later imports must review.

### Local packages on Linux, macOS, and Windows

Generation creates Baked TOCs and Lua payloads. Packaging creates installable ZIPs.

```sh
./questiedb.sh generate && ./questiedb.sh package all
# Or one flavor (Vanilla also serves SoD):
./questiedb.sh generate Vanilla && ./questiedb.sh package Vanilla
```

Packages go into `.out/dist/`: one ZIP per requested flavor, `release.json`, and release
notes. Selecting all six also creates `QuestieDB-<version>-all.zip`, for seven ZIPs in total. Both the
Forever ZIP and combined ZIP contain `QuestieDB_Forever.toc`, `src/baked/Forever.lua` and all nine language files.
ZIPs contain a `QuestieDB/` folder ready to extract into `Interface/AddOns/`, including
`QuestieDB/CHANGELOG.md` for that release. Packaging never installs or publishes.
Before replacing `.out/dist/` and `.out/stage/`, packaging loads the generated Lua
files, checks their flavor and format, and checks the language conditions and load
order. A later packaging failure can still leave incomplete output. Run the validation
gates before distributing a build. A local `--no-l10n` tracer omits all language files.

The manifest's `questiedb` object records the packaged addon `version`, `contractVersion`, and
`minSupportedContract`, alongside commit provenance and ZIP checksums. The version comes
from the Baked TOCs, not the current Source TOC or a moving release tag. Packaging rejects
mixed flavor versions, malformed version/contract headers, and TOC contracts that differ
from the runtime configuration it ships, before clearing previous output. Consumers require
an integer contract within the inclusive supported range; a higher current contract alone
is not proof of compatibility.

The Python standard library handles ZIP creation, archive inspection, file sizes, timestamps,
and SHA-256. Python needs its standard `zlib` module, not any installed Python packages.
No `zip`, `unzip`, GNU coreutils, or `jq` is required for packaging. Lua 5.1 is still needed
for Static Correction stripping and its behavior-parity check. Packaging honors `LUA`, then
prefers the matching Windows/Linux x64 bundle before trying `lua5.1`/`lua`/`luajit` on `PATH`.
Git supplies commit provenance and the release changelog when available. Packages built without
Git or from shallow checkouts explicitly report that a complete changelog is unavailable. The
bundled interpreter and other contributor tools are not included in addon ZIPs.

On macOS, no shell upgrade is needed. For example, Homebrew provides Python and the
Lua 5.1-compatible LuaJIT:

```sh
brew install python luajit
export LUA=luajit
./questiedb.sh generate
./questiedb.sh package all
```

On Windows, the full toolchain needs Python 3.8+; Lua is already bundled:

```powershell
.\questiedb.ps1 generate
if ($LASTEXITCODE -eq 0) { .\questiedb.ps1 package all }
```

An existing Lua 5.1 installation can likewise be selected with `LUA=/path/to/lua5.1` on POSIX.
To bypass Python orchestration, invoke Lua's `generate.lua` directly. The engine remains plain
Lua. Python runs parallel jobs on every platform; `--sequential` opts out. Without Linux memory
information the runner uses a fixed 4 GiB available-memory estimate; set `--budget-mb` explicitly
if needed. Determinism checks use `hashlib`, not an external checksum command.

The Lua unit suite, `lua5.1 test.lua`, needs only Lua; its few filesystem operations go
through the platform's own shell commands. The Python tooling tests use the standard library
for temporary files and subprocesses, and real Lua for database behavior. Substantial Lua
test code lives in `.lua` files, not escaped Python strings. The fixtures need no POSIX
commands or symlink privileges. Run them with Python or `uv run`; all writes and installations
use temporary fixtures:

```sh
python3 tools/cli/questiedb.test.py
python3 tools/distribution/package.test.py
python3 tools/distribution/bootstrap.test.py
python3 tools/validation/version.test.py
python3 tools/validation/test-scopes.test.py
python3 tools/validation/localization-inputs.test.py
```

The Windows and Linux bundles run the same Lua scripts. Nested checks reuse the
running interpreter unless `LUA` overrides it. On macOS, supply Lua 5.1 or LuaJIT.
See the [acceptance checklist](docs/forever.md#client-support-and-acceptance) for
in-game checks.

### Owned inputs

Generation and all validation gates read this repository's inputs. No Questie
checkout or migration pin is required. Edit the canonical schema in `src/meta/`, Corrections
in `src/corrections/`, translations in `l10n/`, and support data under `support/`.
See [localization inputs](l10n/README.md) and [support data](docs/support-data.md).

Generation validates the data files' field-key enums against the owned schema. When changing a
field, update its schema, affected data keys, and public declarations in the same change.
Correction providers receive schema-derived authoring views through the compatibility shim,
including add/remove aliases. Canonical schema keys remain unchanged; there are no separate
correction field-key definitions to maintain.
Public `compilerTypes` metadata remains for compatibility; it does not select a compiler or
derive the schema.

### Keeping LuaLS declarations in sync

The files in `src/types/` are shipped to consumers and are part of the public API. Update them
when a change affects an entity schema or getter, a public function signature or overload,
return nilability, a structured value such as objectives or Correction entries, or the
`LibQuestieDB` and Corrections interfaces. Pure implementation changes that preserve those
contracts do not need a type edit.

Update `src/types/consumer.test.lua` when the changed contract needs a semantic LuaLS check.
Run the `lua-types` suite and LuaLS command above before packaging. `AGENTS.md` maps each kind
of public change to the declaration files that own it.

`questiedb.sh` and `questiedb.ps1` are the full-toolchain entry points. Both delegate to
`tools/cli/questiedb.py`; no arguments prints help, and `check` selects the standard check bundle.
`generate.sh` and Windows' `generate.cmd` are Lua-only Generation shortcuts, not separate
orchestration runners.

The sweep parallelises by memory budget rather than core count, because the jobs are wildly
uneven — equivalence on Mists peaks at 1.66 GB and 57 s, on Vanilla at 0.42 GB and 19 s — so a
flat `-j N` either thrashes a laptop or leaves a workstation idle. `all` finishes Generation
for every selected flavor before any artifact reader or unit test starts. Determinism
remains available as an explicit gate. The budget comes from `MemAvailable` at
startup on Linux, with the fallback described above on other platforms; `--budget-mb=N` overrides it
with a value from 1 to 2147483647 MB, and `--sequential`
turns fan-out off. Per-job logs land in `.out/checks/`.

Small, explicit behavior fixtures protect against shared Source/Baked mistakes, including
correction ordering, expansion and season admission, localization, and storage semantics.
Caller-owned return values are checked by mutating normal, raw, corrected, and translated
reads and confirming later reads are unchanged. These checks do not depend on freezing.
`lua5.1 equivalence.lua Vanilla --freeze` is an optional diagnostic for Source's internal
base-table guard; CI does not run it.
Ordinary data edits need no golden refresh or compiler-divergence allowance. The full-database
checks still protect data invariants and generated reads. See
[ADR 0014](docs/adr/0014-owned-data-after-migration.md) for the retired migration checks and checkpoint.

Generation and runtime database logic use plain Lua 5.1 with no `lfs`, LuaRocks, or C dependency.
Inputs are enumerated in `src/config.lua` rather than discovered by scanning directories.
Python's standard library handles orchestration and distribution.

To refresh a local install instead of regenerating:

```sh
./questiedb.sh bootstrap "/path/to/Interface/AddOns"           # latest stable release
./questiedb.sh bootstrap "/path/to/Interface/AddOns" preview   # rolling development build
```

Bootstrap verifies the checksum of `QuestieDB-<version>-all.zip` and stages it before
changing the install. A combined Lua release must select all six entity files and every
language file in the archive. Older metadata-only releases with a nested `questiedb`
manifest can still have five flavors. Installing one removes a stale Forever TOC.

The final file merge is not transactional. Matching runtime files are replaced, while unrelated
files are retained. Back up local edits before bootstrapping over a source clone; returning to Source
mode then requires restoring its full runtime sources as well as removing the generated TOCs.

### Releases

Successful default-branch builds recreate the **Unstable Pre-Release Build** at tag `preview`
so each build has a fresh publication date. The moving tag identifies the commit used to build
its assets; older runs cannot roll it back. Preview downloads are briefly unavailable during replacement. Preview
never becomes GitHub's latest stable release, but remains publicly visible in the releases list.
Direct normal users to the [latest stable release](https://github.com/Questie/QuestieDB/releases/latest).
Preview notes warn at the top and directly above the download assets that the build is for testing
only. CI still provides per-run artifacts.

Release notes recommend `QuestieDB-<version>-all.zip`, list the smaller per-flavor downloads, and explain
installation. Commit provenance, API contracts, and checksum instructions live in a collapsed
build-details section.

Every release ZIP includes `QuestieDB/CHANGELOG.md` and the license files `LICENSE.md` and
`gpl-3.0.md`. The separate `release.json` asset lists
addon-manager downloads under `releases` and keeps build metadata, ZIP checksums, and structured
changelog entries under `questiedb`. See the [manifest format](tools/distribution/README.md#release-manifest).

For contributors and release maintainers, see the distribution guide:

- [Dry-run release previews](tools/distribution/README.md#dry-runs), enabled by default for manual runs
- [Writing changelog entries](tools/distribution/README.md#changelog-entries)
- [Changelog format and author credits](tools/distribution/README.md#packaged-and-structured-changelogs)
- [Publishing and failure recovery](tools/distribution/README.md#publishing)

### Maintaining owned data

Edit the sources here rather than re-importing Questie's retired database. The Correction
manifest declares each provider's Static/Dynamic classification and expansion applicability;
the compatibility shim supports the existing module-based authoring format.

After changing file lists, regenerate the committed Source TOC:

```sh
lua5.1 generate.lua toc
lua5.1 test.lua --shared
```

Generate and validate affected flavors using the [correction loop](#working-on-corrections).
For runtime or storage changes, exercise the relevant [flavor test scopes](#independent-test-scopes)
as well. Check inherited Corrections on later expansions when their applicability changes.

Titan Corrections remain Dynamic over Wrath and require active season 109. Consumer policy,
such as quest availability blacklists and content-phase selection, stays in Questie.
[Localization inputs](l10n/README.md) documents whole-row translation overrides and
[support data](docs/support-data.md) documents flavor selection.

---

## Layout

```text
QuestieDB.toc            base TOC — source mode (committed)
QuestieDB_<Flavor>.toc   generated Baked TOC (gitignored)
src/baked/<Flavor>.lua    generated entity data (gitignored)
src/baked/<Flavor>/       generated language files (gitignored)
deprecations.lua         public names that are deprecated or removed, and their fallbacks

src/
  config.lua              flavors, entity types, file lists, l10n block contract
  flavors/                native-selected Source flavor initializers
  meta/                   schema, nil/empty semantics, chunk markers
  types/                  distributable LuaLS declarations, never loaded by a TOC
  read/                   shared getters + the two backends that differ
  corrections/            registry, compat shim, owned correction sets
  l10n/                   active-locale blocks and Dynamic Translation Corrections
  support/                whole-table game reference data
  ui/                     the source-mode indicator

data/                     raw entity data
l10n/                     owned entity translations and static lookup overrides
support/                  zones, quest XP, drop tables, faction templates

questiedb.sh / .ps1        thin contributor launchers for the shared Python command
generate.lua              data + Static Corrections -> Baked Lua payload and TOC
verify.lua                round-trip verification, including localization blocks against l10n/
equivalence.lua           source/baked equivalence, every read form, self-proving
test.lua                  unit tests and negative controls
generator/                offline internals, deterministic CBOR and vendored codecs
emulator/                 metadata and C_EncodingUtil stand-ins, client stubs, freeze substitute
validators/               data-invariant checks
tools/                    Python orchestration, distribution, DBC tools, behavior fixtures
docs/                     api.md, storage-format.md, adr/
```

`src/read/` is the only place the two modes diverge. Both backends expose field reads and ID
lists; Baked mode also exposes scalar rows and table producers for its cache fast paths.

---

## Documentation

| | |
| --- | --- |
| [`docs/forever.md`](docs/forever.md) | Forever inputs, selection, tooling and client acceptance |
| [`docs/api.md`](docs/api.md) | the public surface, for consumers |
| [`docs/release-format.md`](docs/release-format.md) | shared release metadata and addon composition rules |
| [`tools/README.md`](tools/README.md) | tooling categories and ownership |
| [`docs/storage-format.md`](docs/storage-format.md) | the on-disk contract and the nil/empty rules |
| [`docs/support-data.md`](docs/support-data.md) | support-data selection, shapes, and validation |
| [`DESIGN.md`](DESIGN.md) | architecture, locked decisions, rejected alternatives |
| [`CONTEXT.md`](CONTEXT.md) | vocabulary |
| [`docs/adr/`](docs/adr/) | decision records |
| [`ADR 0016`](docs/adr/0016-table-correction-operations.md) | why table Corrections use shape-aware add/remove operations |
| [`ADR 0017`](docs/adr/0017-consumer-contracts-and-deprecation.md) | how consumers ask for a contract, and how names are deprecated and removed without breaking them |
| [`docs/adr/0005-element-level-nil-semantics.md`](docs/adr/0005-element-level-nil-semantics.md) | never-nil structures and element-level nil→0, which amend the storage contract |
| [`docs/adr/0014-owned-data-after-migration.md`](docs/adr/0014-owned-data-after-migration.md) | migration checkpoint and owned-data workflow |
| [`PROVENANCE.md`](PROVENANCE.md) | source references and prototype lineage |
| [`docs/behavior-fixtures.md`](docs/behavior-fixtures.md) | fixed examples and validation coverage |
| [`docs/read-performance.md`](docs/read-performance.md) | what a read costs and why, measured in a live client against the prototype and Questie's compiler |
| [`docs/client-metadata-probes.md`](docs/client-metadata-probes.md) | historical metadata and native codec probes |
| [`docs/table.freeze.md`](docs/table.freeze.md) | live-client freeze research |
