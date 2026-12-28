# Behavior fixtures

The `storage-contract` suite uses fixed examples with separately authored expected reads.
It tests each real backend against those expectations, not just Source/Baked agreement.
There is no snapshot generator or refresh command.

```sh
lua5.1 test.lua storage-contract
lua5.1 test.lua --shared
```

Both commands work without generated flavor TOCs. The fixture writes a tiny temporary
Lua payload and removes it after the test, including on failure.

## Inventory and scope

The initial audit used QuestieDB `f8447241f739506a1e2b2c13d5747bbf4f44def0`. It inspected
all 20 raw entity files across Vanilla, TBC, Wrath, Cata, and Mists, plus invoked Quest
correction providers across expansions, factions, SoD, and Titan. Source IDs in
[`storage-cases.lua`](../tools/validation/storage-cases.lua) identify representative origins;
some lists and text are shortened while preserving their shape. Synthetic cases are labeled.

The 54 cases represent every current schema structure, with additional scalar/default cases.
They do not enumerate every field combination, every localization file, or every non-Quest
correction output. Arbitrary different IDs, text, and coordinates are not separate behaviors.

| Structure | Variants covered through both readers |
| --- | --- |
| `objectives` | All six groups; sparse group positions; single/multiple entries; absent numeric tuple slots; explicit zero/nonzero icons and spell items; absent/empty text; missing/empty field |
| `questgivers` | All seven nonempty starter-group combinations; multiple IDs; mixed NPC/object finishers; missing/empty field |
| `extraobjectives` | References only; coordinates only; explicit index; coordinates and references; multiple entries; missing/zero/nonzero index |
| `trigger` | Text alone and text with coordinates |
| `idarray` | Single/multiple IDs, missing/empty field, large table |
| `pair` | Zero-pair absence, zero second component, signed reputation value |
| `pairs` | Single and multiple rank requirements |
| `reputationpairs` | Single and multiple reputation rewards |
| `stringarray` | Multiple elements including genuine empty strings |
| `spawnlist` | Phased spawn, instance sentinel, zero phase, zero/sub-grid coordinates |
| `waypointlist` | Multiple paths and removal of non-coordinate tuple slots |
| Scalars and defaults | Missing/zero number, missing/empty string, faction values; default-only/scalar-only/table-only entities; known versus unknown IDs |

The raw-data scan found ordinary, sentinel, and nonzero-phase coordinates, but no `{0,0}`
or explicit phase-zero spawn rows. It found no sparse ordinary ID/string/pair-list arrays or
bare waypoint paths. These are not inferred to be impossible: existing synthetic codec,
normalization, and Derived Pass tests retain their boundary coverage.

## What the fixture executes

[`storage-fixture.lua`](../tools/validation/storage-fixture.lua) supplies authored rows to the
real schema, Scalar row builder, field encoder, compressed ID lists, Lua payload writer,
addon chunk loader and readers. Localization goes through the real column builder, compression, and overlay.
Expectations never come from those components.

[`storage-contract.test.lua`](../tools/validation/storage-contract.test.lua) checks public
reads, nested caller-owned copies (including raw reads), sparse slots, clearing a
cached populated field, correction-added entities, enumeration, and withdrawal. It mutates
returned base, raw, corrected, and translated tables and checks that later reads remain unchanged;
these ownership checks do not install a freeze substitute. Translation IDs deliberately differ
from their stored positions. It checks translated scalar/list values, missing-translation
fallback, and locale switching. The synthetic Source fixture has no raw locale inputs.
The Source lookup tests cover the client locale. Baked artifact tests check all nine
TOC conditions, English and an unlisted client. The locale suite checks Ukrainian
translations published after selection and the English fallback. The `cbor-cache` suite checks page
boundaries, independent column access and reuse after cache invalidation.

This suite does not load production correction providers or Derived Pass sets, and it does
not invoke the full `generate.lua` orchestration. Existing tests cover those boundaries:

| Contract | Existing suites |
| --- | --- |
| Expansion inheritance, static-before-derived order, waypoint simplification/subdivision and city scale | `derived-waypoints` |
| Expansion-varying constants and correction admission/order | `corrections` |
| Required-race inference and SoD masks | `derived-required-races`, `sod-required-races` |
| Flavor/season admission and correction-file loading | `objective-first`, `objective-first-source`, `objective-first-addon`, `personas`, `personas-titan` |
| Owner precedence, refresh, clearing, cache invalidation | `overlay`, `set-corrections` |
| Correction notifications through compatibility views, failed writes, retries and subscriber isolation | `correction-callbacks` |
| Table operations across all ten shapes, normalization-aware equality, conflicts, failure recovery and Static/Source/Baked composition | `table-corrections` |
| Locale precedence, custom locales, withdrawal and invalid inputs | `translation-corrections`, `titan-translations` |
| Whole-row localization overrides versus native field corrections | `localization-overrides` |
| CBOR holes, presence-mask limits, page access, TOC limits, constant fields | `cbor`, `rows`, `cbor-cache`, `toc-budget`, `constant-fields` |

Some existing integration suites require their flavor's generated artifact. Full Generation,
verification, equivalence, and validators continue to run on actual data in CI.
They complement these independent fixtures rather than supplying their expected results.

## Table correction matrix

`lua5.1 test.lua table-corrections` also runs the table-driven cases in
[`table-correction-cases.lua`](../tools/validation/table-correction-cases.lua).
The matrix covers all ten table shapes, each giver slot, and all six objective groups.
Every variant tests add/remove/replacement against missing and existing fields, duplicate
additions, absent removals, removal of the final member, and empty operands. List variants
also remove one member while retaining another. A differing atomic addition must error;
ordinary replacement changes that record.

The same cases run through Static merging and Dynamic corrections over the real Source and
Baked readers. Expected unions and empty-field results are literals, not computed by the
merger or normalizer. Successful applications are repeated to check idempotence. The suite
fails if a schema table shape has no matrix fixture. Existing specialized cases retain
coverage of normalization, untouched groups, conflicts, ownership, and failure recovery.

## Validation-message fixtures

`lua5.1 test.lua validator-diagnostics forever-data` runs without generated artifacts.
[`diagnostics.test.lua`](../validators/diagnostics.test.lua) uses named synthetic entities
and real area/map identities to check reciprocal quest links, missing entities and names,
prerequisite modes, race limits, and spawn-routing explanations. Expected message fragments
are authored separately from the formatter. The sizeable fixture tables sit above the tests;
comments distinguish synthetic entity IDs from real AreaIDs and UiMapIDs.

The child-process [failure fixture](../validators/fixtures/diagnostic-failures.lua) injects
bad rows in memory into the real validator CLI. It checks that all sixteen new findings reach
the console and saved report, a missing starter identifies the missing row instead of only
raising a nil-index error, and a failed correction-file write names its destination.
Temporary reports are removed after the tests. Owned data and baselines are not changed.

`lua5.1 test.lua validator-checks` also runs without generated artifacts.
[`checks.test.lua`](../validators/checks.test.lua) runs the `chainStepVersions` check over small
quest sets taken from real data. The Tier 0.5 class versions, Forever's Druid race versions, The
Pledge of Secrecy and a Cata race version without prerequisites produce no findings. Labelled
synthetic cases cover each finding kind. One of them rearranges real Skyborne masks so that only
the race bits above 32 show the overlap; it fails if race masks are compared in 32 bits.
Expected findings and message fragments are literals. Each case was checked to fail when the
condition it covers is removed from the check.

The Forever dataset suite keeps its reviewed expected-data tables near the top, with comments
naming the IDs. Its failures identify the support table, actual and expected values, the
reviewed rule, and input path. These reporting changes do not relax the validation rules.

## Maintaining coverage

- Production corrections do not update these fixtures. Their extracted inputs are fixed test data.
- Add a small named case when introducing a new structure or discovering a meaningful branch.
- Review expected results against the documented contract and consumer requirements. Do not
  regenerate expectations from the implementation to make a failing test green.
- Update an expectation only when the behavior contract intentionally changes, explaining why.
- Keep invalid inputs and boundary cases synthetic. Real data cannot demonstrate every failure mode.

The suite protects observed structural variants and selected behavioral boundaries. It does
not prove every gameplay fact correct or claim exhaustive coverage of all possible combinations.
