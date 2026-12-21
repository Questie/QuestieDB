# QuestieDB Agent Notes

The database Questie consumes. Owns the offline generator that writes Baked Lua
payloads and the flavor TOCs that load them.

This repo is **implemented**: the generator, both runtime modes, corrections,
localization, validators, CI, and release tooling all exist. `DESIGN.md` describes the
architecture as designed; where it and the code disagree, read the ADRs in `docs/adr/` —
`0003-merged-storage-and-read-contract.md` remains the broad contract statement. ADR 0006
supersedes its coordinate decision, ADR 0010 defines Baked entity storage, ADR 0011 defines
compressed Localization blocks, and ADR 0013 defines locale-first reads and Translation
Corrections. ADR 0014 retires migration tooling and establishes the owned schema and data workflow.
ADR 0018 supersedes the TOC metadata transport with paged Lua payloads.
No external Questie checkout, compiler comparison, or full-data golden refresh is required.

## Read first

- `DESIGN.md` — architecture, locked decisions, rejected alternatives, phasing
- `CONTEXT.md` — glossary
- `docs/storage-format.md` — the Baked payload and TOC contract and nil/empty rules
- `docs/adr/` — decision records; `0003` is the broad contract, `0006` supersedes its
  coordinate decision, `0010` defines CBOR entity storage, `0011` defines compressed
  Localization blocks, `0013` defines locale-first reads and Translation Corrections, and
  `0014` records post-migration ownership and verification
- `PROVENANCE.md` — Questie source reference, source origins, and prototype lineage
- `docs/behavior-fixtures.md` — fixed examples and the boundaries each validation suite covers
- `docs/client-metadata-probes.md` — measured live-client behavior (trimming, key
  case-folding, the 1,023-byte line limit, freeze ownership, read-path costs)
- `docs/read-performance.md` — what a read costs and why, measured against the `Getters`
  prototype and Questie's compiler; the cost model behind the caching design
- `docs/table.freeze.md` — live-client research on `table.freeze` / `table.isfrozen`

## LuaLS declaration maintenance

Treat `src/types/*.t.lua` as part of the public API. Update the declarations in the same
change when any of these contracts change:

- an entity field is added, removed, or renamed, or its value shape or nilability changes —
  update `General.t.lua` and the affected entity declaration;
- a public global, property, function signature, return type, overload, or dot-call/method-call
  convention changes — update the affected entity declaration or `LibQuestieDB.t.lua`;
- a public structured value changes, including IDs, coordinates, spawn maps, objectives, or
  Correction entries and callbacks — update its shared alias in `General.t.lua`;
- the exported Correction API changes — update both `General.t.lua` and
  `LibQuestieDB.t.lua`;
- type packaging paths or the shipped declaration set changes — update `tools/distribution/package.py`,
  the LuaLS tests, and the consumer documentation together.

Internal refactors that preserve these contracts do not require a type change. Keep declarations
out of TOCs; WoW must never load them. Add or strengthen `src/types/consumer.test.lua` when a
signature, overload, or structured type needs semantic coverage, then run:

```sh
lua5.1 test.lua lua-types
lua-language-server --check=src/types --checklevel=Warning --check_format=pretty
```

## Contract surface

`tools/validation/contract-surface.lua` lists the public names each consumer contract promises;
the `contract-surface` suite fails when a supported contract's name is missing. When bumping
`contractVersion`, append the new names with `since` set to the new contract. Never delete or
edit a promised entry: to drop one, set `removedIn`, then either raise `minSupportedContract` past
it or list it in `deprecations.lua` (below).

Deprecating or removing a public name goes through [`deprecations.lua`](./deprecations.lua) at the
repository root. Consumers asking `GetLibQuestieDB` for an older contract then get a view that
warns the player to update the addon and, after removal, answers the entry's fallback instead of
crashing. The file's header lists the steps; `src/deprecation.lua` applies them; ADR 0017
(`docs/adr/0017-consumer-contracts-and-deprecation.md`) records why it works this way.

## Agent skills

### Issue tracker

Issues, specs, and Wayfinder maps live in GitHub Issues at `Questie/QuestieDB`, via the `gh` CLI. This repository configuration overrides Wayfinder's default local Markdown tracker. See `docs/agents/issue-tracker.md`.

### Triage labels

The five canonical triage roles, using the default label strings. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context — `CONTEXT.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

### Commit Message Standard

Use logical commits and conventional commits standard for messages.

### User-facing change log commits

Commits that change actual data entries (quests, NPCs, objects, items, corrections, trace data, translations) feed the user-facing change log and must use this format instead of
conventional commits:

```
[<category>][<Version>] <message>
```

- `<category>`: `db` (data updates/corrections), `quest` (quest-specific fixes), `locale` (translations).
- `<Version>`: the affected game version, e.g. `Forever`, `Era`.
- `<message>`: short, user-readable; quote quest/NPC names, e.g. `[quest][Forever] show objective locations for "My Little Friends"`.

Examples: `[db][Forever] Update quests, NPCs, objects and items data`, `[locale][Forever] Update all translations`.

All other commits (tooling, docs, tests, refactors) keep the conventional commits standard.
