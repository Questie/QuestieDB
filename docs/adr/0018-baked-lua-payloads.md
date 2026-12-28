# 18. Store Baked data in Lua files selected by flavor and text locale

Implemented 2026-12-21. Supersedes the metadata transport in ADR 0001, the chunking
requirement in ADR 0003, and the TOC key layouts in ADRs 0010 and 0011. Retains CBOR and
locale-first reads. Built-in language selection now follows the client.

## Why change

[Midnight 12.2 PTR 2, build 71330](https://warcraft.wiki.gg/wiki/Patch_12.2.0/API_changes#2026-12-08)
reports a 16 KiB metadata budget, 64 variables and a limit of 300 user addons. Adoption by
Classic clients is unconfirmed. Already the smallest build at `05524ae` used 94,101 directives.
Giving the old reader only its first 64 custom keys failed startup on all six flavors at
`X-Quest-IDS`. Splitting data across more addons would exhaust the addon budget.

## Decision

Keep one addon and the existing flavor TOCs. Each Baked TOC loads one generated entity
file and selects the matching language with `[AllowLoadTextLocale]`. The TOC, entity file
and nine language files are regenerated, hashed, transferred and packaged together.
Source mode still runs from the committed TOC alone. The 12.2 notes describe a limit
on metadata. The generator counts complete directive lines, including localized headers
and newlines, and checks both TOCs before writing them. File references and comments
fall outside that budget. This interpretation has not been tested on the PTR.

Regenerate or remove stale Baked TOCs when switching checkouts.

### Update 2026-12-26

With position-based translations, mixing valid files from different builds can return
another entity's name. A test loading Vanilla's German file alongside Forever's entities
reproduced this failure. Format 3 gives the TOC, entities and language files a shared
deterministic ID. The same Lua codec checks compatibility in the client and during packaging.
Generation stages and reads back the complete flavor, saves the previous files, and
installs the selector last. On failure it restores the prior set or leaves the selector
disabled with recoverable backups. [Build identity and replacement](../storage-format.md#build-identity-and-replacement)
describes the failure modes and the limits of multi-file replacement.

### Read behavior

The generated Lua table holds compressed ID lists, entity pages and Localization blocks.
Each page contains up to 64 independently encoded CBOR strings from one column. The scalar
row and each table field have separate columns. A name lookup opens no spawn pages. Opening
a page replaces its compressed string with its slots. Actual entity values are decoded on
demand and the composed cache can be discarded without losing the underlying bytes.
[Storage format](../storage-format.md) specifies indexing and omission rules.

Keep consumer contract 7 and its existing floor. The public functions remain callable.
`SetLocale` selects loaded translations and Dynamic Translation Corrections. It no longer
makes every built-in language available in one client. This matches Source mode and allows
an external addon to supply a custom locale such as `ukUA` after Questie selects it.
Untranslated fields fall back to corrected English. An explicit English selection bypasses
all translation layers. Version the private payload separately from the consumer API.

## Cost and alternatives

Keeping all nine languages in the entity file retained every compressed string on the Lua
heap, even on English clients. A separate addon per language would preserve arbitrary
language switching at the cost of more addons and a second loading mechanism. We accept
client-only Base translations instead. A developer can temporarily unguard a generated
TOC entry when testing another language.

In fresh Lua 5.1.5 emulator processes, we compared packaged builds before and after splitting
the language files. Retained memory is measured after loading and collecting garbage, relative
to the initialized emulator. English Forever dropped from 16.6 to 10.9 MiB and English Mists
from 46.8 to 27.4 MiB. German Forever dropped from 20.9 to 15.8 MiB and German Mists from
61.7 to 44.4 MiB. These are offline heap measurements.

Offline experiments used Lua 5.1.5 on Linux with inputs at `05524ae`. On Mists, a Lua map
of the old string keys and reassembled base64 values retained 93.2 MiB. Direct numeric
columns held 70.4 MiB with base64 and 59.0 MiB with escaped binary. Packing the binary into
strings with numeric offsets retained 51.3 MiB and required a second framing format. These
figures measure the stored payload alone, after collection, before reading IDs or entities.

The page-size experiment used the same Mists Quest and Item data, no localization, and the
Baked reader with the emulator's pure Lua codecs. Each run read required level, races and
classes for all 17,693 quests, repeated that sweep warm, then read 300 item names evenly
spaced over the sorted ID list. Median CPU time from three fresh processes per width follows.
Heap growth includes the loaded addon and caches after both workloads, measured against the
initialized emulator after collection.

| IDs per page | Cold quests | Warm quests | Sparse items | Retained |
| ---: | ---: | ---: | ---: | ---: |
| 16 | 655 ms | 11.5 ms | 96 ms | 27.1 MiB |
| 32 | 590 ms | 8.4 ms | 155 ms | 26.1 MiB |
| 64 | 587 ms | 8.4 ms | 297 ms | 25.7 MiB |
| 128 | 541 ms | 8.2 ms | 513 ms | 26.7 MiB |
| 256 | 485 ms | 7.9 ms | 938 ms | 28.3 MiB |

64 balances sparse reads and compression with one address rule. A sparse read still pays
for neighboring byte strings. Compare page sizes by changing `pageSize` in the codec and
regenerating before each run. Changing it for a shipped format requires a format bump.

Forever 1.60.1 build 71542 decoded a generated Mists quest page through the bridge using
native base64, zlib and CBOR. It held 53 slots and quest 2 returned `Sharptalon's Claw`.
A second probe ran the actual page codec on a generated Forever scalar page and its
`startedBy` page. Quest 2 returned level 20 and starter item 16305. The second page
lookup reused the opened slots and the table reads produced distinct nested tables.
The running addon was in Source mode. Full Baked file loading, startup time, memory and
sparse-read latency still need in-client measurement. The emulator's old metadata map
also consumed Lua memory that the old native client kept outside Lua, so comparing those
two emulator startups cannot establish a client memory saving.
