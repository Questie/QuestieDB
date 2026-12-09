# `debugstack` and naming the calling addon

QuestieDB reads the call stack to name the addon behind a request when the addon doesn't say
who it is: a read of the `LibQuestieDB` global, or `RequireContract` called without a name
(`deprecation.RequestingAddon`, `src/deprecation.lua`, ADR 0017). This document records how
`debugstack` and its neighbours behave on a live client, where the "long paths truncate" belief
comes from, and how QuestieDB reads the caller so it names the wrong addon less often. Recorded
so the probes are not repeated, like [`table.freeze.md`](./table.freeze.md).

## Verification scope

| Property | Value |
| --- | --- |
| Client | Forever `1.60.1`, build `71309`, `Dec 4 2026`, interface `16001` |
| Lua | `_VERSION` = `Lua 5.1`; the `debug` table is empty (no `debug.getinfo`) |
| QuestieDB | this repository at `b6a4b63` (PR #319), loaded into the client through a symlink |
| Blizzard source | Gethe `wow-ui-source`, branch `forever`, commit `e52e9b1`, subject `1.60.1 (71309)` |
| Date | 2026-12-08 |

Two harnesses, kept apart because the bridge is not a neutral observer:

- **Probe addons loaded from files**, the way consumers load. Every claim about real file paths,
  XML, event handlers, and QuestieDB's own warnings comes from these. The generator is
  [`tools/probe-addon/gen-debugstack-probes.py`](../tools/probe-addon/gen-debugstack-probes.py).
- **`wow-lua-bridge run`**, which runs force-tainted `loadstring` chunks. Used for length sweeps
  with `@`-named chunks and for timings. Wherever both harnesses covered a case, the stack text
  was the same.

Only Forever was measured live. Era's line format is confirmed from stacks BugGrabber saved on
an Era client (current as of 2026-12-04): the same `[Interface/AddOns/…]:N: in function '…'`,
`[C]: ?` and `[tail call]: ?` lines, bracketed paths complete up to the longest saved
(78 characters), and stock-truncated `<...dOns/…>` definitions. TBC, Wrath, Cata and Mists were
not checked.
Warcraft Wiki's version tables list `GetSourceLocation` from 1.15.8 (Era), 2.5.5 (TBC), 5.5.0
(Mists) and 1.60.1 (Forever), which suggests one shared engine.

## Answers

- **`debugstack` does not shorten file paths on this client.** Each frame's chunk name comes
  back whole: real file paths up to the longest one the client can load, and `@`-named chunks
  up to 5,000 characters.
- **The truncation people remember is real, but somewhere else.** Error messages (`error`,
  runtime errors) and the `in function <file:line>` part of a stack line still use stock
  Lua 5.1's 60-byte chunk id: `...` plus the last 52 characters of the path.
- **The hard limit on paths is Windows', not Lua's.** The client does not load a file whose full
  path reaches 260 characters, so the deepest chunk name depends on where WoW is installed.
- **PR #319's first version, a six-frame text scan, named every file-loaded consumer correctly
  in game**, at the maximum path, with backslashes in the TOC, through `pcall`, timers, events
  and tail calls. It also named the real Questie, installed through a symlink.
- **It named the wrong addon in two cases.** A `loadstring` chunk is named by its own source
  text, so a path *mentioned* in that code was read as the caller. And when the first frame
  outside QuestieDB named no addon, the scan kept reading and named whichever addon sat deeper
  in the stack. Both were reproduced against QuestieDB itself (below).
- **What QuestieDB does now:** `addonName` stays required in `GetLibQuestieDB`.
  `RequestingAddon` reads only the caller's frame, which fixes both cases. Warnings start with
  the addon's name. ADR 0017 and `docs/api.md` give these reasons instead of truncation.

## How `debugstack` works

### Signature and levels

`debugstack([coroutine,] [start [, count1 [, count2]]])` returns one string
([Warcraft Wiki](https://warcraft.wiki.gg/wiki/API_debugstack)):

- `start` defaults to 1, the function calling `debugstack`. `debugstack(2, …)` from inside a
  helper starts at the helper's caller.
- `count1` frames are printed from the top and `count2` from the bottom (defaults 12 and 10).
  Frames between them are replaced by a single `...` line, which also appears after
  `debugstack(n, 1, 0)` when more frames exist.
- A `start` past the bottom of the stack returns `""` (measured: `debugstack(500, 1, 0)`).
- Since 10.1.0 it returns nothing inside a `__gc` finalizer (wiki).

### What one line looks like

Each frame is one line, with the chunk name in square brackets. That bracket is the client's own
format; stock Lua would print `file.lua:14:` without it. Lines measured on this client:

| Frame | Line |
| --- | --- |
| Named call into a file-loaded function | `[Interface/AddOns/ZZSPShort/Main.lua]:14: in function 'name'` |
| No name to infer (anonymous via a table, event handler, tail-called) | `[Interface/AddOns/ZZSPXml/Code/Inner.lua]:3: in function <Interface/AddOns/ZZSPXml/Code/Inner.lua:3>` |
| A file's body while it loads | `[Interface/AddOns/ZZSPShort/Main.lua]:9: in main chunk` |
| C function | `[C]: in function 'pcall'`, `[C]: in function 'securecallfunction'`, `[C]: ?` |
| Lost to a tail call | `[tail call]: ?` |
| Inline XML handler | `[*ZZSPXml.xml:5_OnLoad]:1: in function <[string "*ZZSPXml.xml:5_OnLoad"]:1>` |
| `loadstring(code)` without a name | `[ZZSP.Probe('short:loadstring-unnamed')]:1: in main chunk`, the entire source text, newlines included |
| `loadstring(code, "ZZSPShort custom chunk")` | `[ZZSPShort custom chunk]:1: in main chunk` |
| `loadstring(code, "@Interface/AddOns/SpoofedAddon/file.lua")` | `[Interface/AddOns/SpoofedAddon/file.lua]:1: …`, the same as a real file |

Details that matter when parsing:

- **File chunk names are `Interface/AddOns/<Folder>/<path>`**, relative to the WoW root, always
  with forward slashes. TOC entries written with backslashes (`d0x…\B80.lua`) and XML
  `<Script file="Code\Inner.lua"/>` both came back with `/`.
- **The function name is inferred from the call site**, such as `'c1'` for a local or
  `'RunCallback'` for a field. It is not the name the function was defined under.
- **Inline XML handlers carry only the XML file's base name**, `*ZZSPXml.xml:5_OnLoad`, with no
  addon folder. Handlers bound with `<OnLoad function="Name"/>` show the Lua file that defines
  `Name`. An inline `<Script>` block does carry its path, as
  `[Interface/AddOns/BagBrother/libs/TaintLess/TaintLess.xml:<Scripts>]` (Era BugGrabber; the
  `ZZSPWalk` probe named its own block on Forever).
- **An unnamed `loadstring` chunk is named by its source text**, printed whole. A 9.8 KB chunk
  made `debugstack(1, 2, 0)` return 10,294 bytes; a 120 KB chunk produced one 120,064-byte line.
  The wiki's "long lines may become truncated" was not observed at any size tried.
- **Inside a coroutine the stack is the coroutine's alone.** `GetCallstackHeight()` is 1 in a
  `coroutine.wrap` body; the code that resumed it is not on the stack.

### What truncates, measured

Stock Lua 5.1 formats chunk names with `luaO_chunkid` and `LUA_IDSIZE` 60
([`lobject.c`](https://www.lua.org/source/5.1/lobject.c.html#luaO_chunkid),
[`luaconf.h`](https://www.lua.org/source/5.1/luaconf.h.html#LUA_IDSIZE)). A file name longer than
52 characters keeps its last 52 with a `...` prefix; a string chunk becomes
`[string "first line…"]`. The client still does that in some places, but not in `debugstack`'s
chunk names:

| Where | Behaviour | Evidence |
| --- | --- | --- |
| `debugstack` chunk name, `[…]` | Whole | 222-character real file paths; `@` names of 300, 1,024 and 5,000 characters returned complete |
| `debugstack` function definition, `<…:line>` | Stock: `...` + last 52 | A 180-character name printed as `<...aaaa….lua:1>` |
| `error(msg, level)`, runtime errors | Stock: `...` + last 52 | 60 chars: `...e/AddOns/ZZSPDeep/…L60.lua:3: e`; 222 chars: `...xxxx/…L222.lua:3: e` |
| String chunk in an error | Stock: `[string "…"]`, first line, cut | `[string "-- texture Interface\AddOns\FakeAddonInComm..."]:2: e` |
| `GetSourceLocation()` | Whole | 225 characters for the 222-character file |

An error message keeps `AddOns/<Name>/` only while the path is at most 62 characters, since the
10 characters of `Interface/` go first. `Interface/AddOns/Questie/Modules/FramePool/QuestieFramePool.lua`
is 63 characters and already loses it, as do 219 of the 364 Lua files under Questie's `Modules/`
and `Database/`.
Error positions being cut while stacks stay whole is the likely origin of "long paths truncate".
That is an inference; no older client was measured.

### The path limit that does exist

The client failed to load a file whose full Windows path reached 260 characters:

```text
Interface/AddOns/ZZSPDeep/ZZSPDeep.toc:12 Error loading Interface/AddOns/ZZSPDeep/d0x…/…L223.lua
```

With WoW in `C:\Games\World of Warcraft\_forever_\` (37 characters), a 222-character relative
path loaded (259 in full) and 223 did not. Windows' `LongPathsEnabled` is 1 on this machine, so
the client itself is not long-path aware. The longest loadable chunk name therefore depends on
the install folder: 222 here, 204 under `C:\Program Files (x86)\World of Warcraft\_classic_era_\`.
An addon whose own TOC lies beyond the limit (a 120-character folder name, TOC path 299
characters in full) does not appear in the addon list at all; a 60-character folder name loaded
and was named correctly.

New addon folders were picked up by `/reload`; no client restart was needed on this build.

## `GetSourceLocation` and `AddSourceLocationExclude`

Both are declared in `FrameScriptDocumentation.lua` without descriptions.

- **`GetSourceLocation()`** returns `@<chunk name>:<line>` for the function that calls it, at
  full length. It takes no level, so a library calling it always gets its own line, and returning
  it as a tail call changes nothing. Inside a coroutine it returned nothing. About 0.64 µs a call.
- **`AddSourceLocationExclude(fileName)`** is how Blizzard keeps pool internals out of
  object-creation records: "Script objects created from this file should have their source
  location set to the calling function, rather than generic Pools.lua internals"
  (`Blizzard_SharedXMLBase/Pools.lua:865-866`, also `FrameFactory.lua:64`). Measured from
  untainted, file-loaded code: a frame created in an excluded file reports its creator's line
  through `frame:GetSourceLocation()` (`Interface/AddOns/ZZSPShort/Main.lua:24`, without `@`).
  The global `GetSourceLocation()` was not affected, whether the file name was given as a base
  name, a full path or a suffix.

Using the exclusion to name a caller would mean creating a script object per lookup. Script
objects are never freed, and the exclusion is client-wide and has no way to undo it. Rejected.

`GetCallstackHeight`, `GetErrorCallstackHeight` and `SetErrorCallstackHeight` are what
Blizzard's error handler uses to turn "the stack when the error happened" into a `debugstack`
level (`Blizzard_ScriptErrors/Blizzard_ScriptErrors.lua:48-63`,
`Blizzard_SharedXMLBase/ErrorUtil.lua:1-6`). They count frames; they don't name them.

## How the six-frame scan fared

Until the walker below replaced it, `RequestingAddon` was this scan (PR #319 at `b6a4b63`):

```lua
local stack = debugstack(2, 6, 0) or ""
for addonName in stack:gmatch("[Aa][Dd][Dd][Oo][Nn][Ss][/\\]([^/\\]+)[/\\]") do
  if addonName ~= LibQuestieDB.addonName and addonName:sub(1, 9) ~= "Blizzard_" then return addonName end
end
return ""
```

It read six frames as one string and returned the first `AddOns/<Name>/` anywhere in that text
that wasn't QuestieDB or Blizzard. The probe library ran this loop verbatim, with its own name in
place of QuestieDB's, from file-loaded consumers:

| Caller | Named |
| --- | --- |
| Files at 60, 61, 80, 100, 150, 200 and 222 characters; TOC paths with `/` and with `\` | the addon ✓ |
| A 60-character addon folder name | the addon ✓ |
| `pcall(Probe)`, `pcall(function)`, `xpcall`, `securecallfunction`, `coroutine.wrap`, `C_Timer.After`, `PLAYER_LOGIN`, a tail call, a local helper | the addon ✓ |
| A consumer callback run by a helper in another addon's folder | the consumer ✓ (its frame comes first) |
| XML `<Script file>` and `<OnLoad function=…>` | the addon ✓ |
| Inline XML `<OnLoad>` | nobody |
| Unnamed `loadstring` run from a file | the file's addon, read from the next frame down |
| `loadstring` whose code mentions `Interface\AddOns\FakeAddonInComment\x.blp` | **`FakeAddonInComment`** ✗ |
| `loadstring(code, "@Interface/AddOns/SpoofedAddon/file.lua")` | `SpoofedAddon`: any chunk can claim a name |

Three probe addons read `LibQuestieDB.Quest` while loading, against QuestieDB at `b6a4b63`. The
chat 20 seconds after login:

```text
QuestieDB: ZZSPQDBDeep reads QuestieDB through the LibQuestieDB global, which an upcoming QuestieDB release removes. Update ZZSPQDBDeep to keep it working.
QuestieDB: Questie reads QuestieDB through the LibQuestieDB global, which an upcoming QuestieDB release removes. Update Questie to keep it working.
QuestieDB: SomeOtherAddon reads QuestieDB through the LibQuestieDB global, which an upcoming QuestieDB release removes. Update SomeOtherAddon to keep it working.
```

- `ZZSPQDBDeep` reads from a file at the 222-character limit: named correctly.
- Questie 12.18.0, installed through a symlink, still reads the global: named correctly.
- `ZZSPQDBLoadstring` runs `loadstring` code whose first line is a comment mentioning
  `Interface\AddOns\SomeOtherAddon\icon.blp`. The player is told to update an addon that isn't
  installed.
- `ZZSPQDBXml` reads in an inline `<OnLoad>` and gets no warning.

The scan named the wrong addon in two ways, neither of them truncation:

1. **Source text read as paths.** An unnamed `loadstring` chunk's name is its code, so any
   `AddOns\X\` text in that code, such as a texture path or a comment, named `X`. The same text
   made the stack string as long as the code.
2. **Reading past the caller.** When the first frame outside QuestieDB named no addon (inline
   XML, `loadstring`, `/run`), the loop went on to deeper frames and returned whichever addon was
   there. An inline handler run by a callback library shipped in `ConsumerD`'s folder came out as
   `ConsumerD`, and an addon that called Blizzard's `/dump` code was blamed for what `/dump` read.

## What QuestieDB does now

**`addonName` stays required in `GetLibQuestieDB`.** The stack is only for the global and for
`RequireContract` without a name, both of which go away with the global. A passed name has none
of the failure modes here and costs nothing.

**`RequestingAddon` reads only the caller's frame** (`src/deprecation.lua`). It walks the stack
one frame at a time with `debugstack(level, 1, 0)`, passes over QuestieDB's own frames, `[C]` and
`[tail call]`, and takes the addon from the chunk name at the start of the next frame. If that
frame names no addon, or a Blizzard one, it answers `""` instead of reading further.

Compared with the scan through the bridge, on `@`-named chunks that mimic QuestieDB's stacks:

| Case | Scan | Walker |
| --- | --- | --- |
| Direct call, `pcall`, `__index` read, tail call from a consumer file | consumer | consumer |
| `loadstring` code mentioning `Interface\AddOns\SomeOtherAddon\` | `SomeOtherAddon` ✗ | nobody |
| Inline XML run by another addon's callback library | that addon ✗ | nobody |
| Cost per call, called straight from a consumer file | 19.3 µs | 2.0 µs |

The scan's cost depended on what sat deeper in the stack: here its window reached the bridge's
3 KB chunk name, while from plain addon files it measured about 5 µs. The walker reads only up
to the caller. The proxy runs it on every lookup through the global, for the whole session, so
this is what each such lookup pays, with one exception: when the reader is an unnamed
`loadstring` chunk, its frame line carries the chunk's whole source, so each lookup copies it,
and the walker still names nobody.

The shipped `RequestingAddon`, called from the `ZZSPWalk` probe's own files on Forever:

| Caller | Named |
| --- | --- |
| Direct, `pcall`, `xpcall`, `securecallfunction`, a local helper, a tail call | the addon ✓ |
| `coroutine.wrap` body, `C_Timer.After` callback, `PLAYER_LOGIN` handler | the addon ✓ |
| A file at the 222-character limit; an inline XML `<Script>` block | the addon ✓ |
| A callback the addon hands to another addon's helper | the addon ✓ |
| QuestieDB's function handed to another addon's helper, which calls it | that helper's addon |
| Inline XML `<OnLoad>`; `loadstring` code, plain or mentioning another addon's path | nobody |
| A tail call at the bottom of a coroutine, which leaves no caller on the stack | nobody |

After a reload with the walker and the first name-first wording (since reworded), the same three
`ZZSPQDB*` readers and Questie produced:

```text
Questie: this version reads QuestieDB through the LibQuestieDB global, which an upcoming QuestieDB release removes. Update Questie to keep it working.
ZZSPQDBDeep: this version reads QuestieDB through the LibQuestieDB global, which an upcoming QuestieDB release removes. Update ZZSPQDBDeep to keep it working.
```

`SomeOtherAddon` is no longer blamed, and the inline-XML reader is still silent.

**What still can't be named:**

- Callers outside addon files: inline XML handlers, `loadstring` code, `/run` and `/dump`. ADR
  0017 chooses silence over "update your addons" for these. Code an addon compiles with
  `loadstring` and runs itself is not credited to that addon. WeakAuras custom code would have
  produced "update WeakAuras", which doesn't fix an aura either.
- A library from another addon that calls QuestieDB on an addon's behalf is named itself.
- A caller that tail-calls into QuestieDB (`return LibQuestieDB.RequireContract(5)`) leaves the
  stack, so its own caller is named. That is usually the same addon, but it is another addon's
  library when such a library ran the caller.
- The search stops after 20 levels, so a tail-recursive loop that ends in a call into QuestieDB
  can't make it read thousands of `[tail call]` frames.
- Any chunk compiled with an `@Interface/AddOns/X/…` name reads as addon `X`. That only decides
  whose name a warning carries, so it is not a security concern.

**Other clients.** The walker only accepts frames that start with `[Interface/AddOns/`. Era's
format matches (see Verification scope); TBC, Wrath, Cata and Mists were not checked. On a
client that printed stack lines differently, the walker would not even recognise QuestieDB's own
frame, so it would name nobody and warn nobody rather than blame the wrong addon.

**Tests.** `test.lua` builds its stack fixtures in the client's line format, with QuestieDB's own
frame on top, and its `debugstack` stub answers per level. The cases for Blizzard's `/dump`, an
inline XML handler run by another addon's library, and `loadstring` code mentioning a path fail
against the six-frame scan and pass with the walker. Further cases catch a walker that names the
last addon it saw when the stack ends, one that matches a path anywhere in the frame, and warnings
that let a deprecated contract or an earlier reason outrank a removed name.

**Rejected:** `GetSourceLocation` (no level argument); `AddSourceLocationExclude` with a script
object per lookup (leaks, client-wide); parsing error positions or the `<file:line>` part (cut at
52 characters).

## Reproducing

1. `uv run python tools/probe-addon/gen-debugstack-probes.py <WoW>/_forever_/Interface/AddOns`.
   It writes the `ZZSP*` addons. `ZZSPDeep` deliberately lists files past the path limit, so
   expect "Error loading" warnings; `ZZSPQDB*` and `ZZSPWalk` need QuestieDB installed.
2. `/reload`, then read the `ZZSP` global through `wow-lua-bridge run`: `ZZSP.order` and
   `ZZSP.results[label]` for the stack probes, and `ZZSP.results.walk`, where every case holds
   its `expected` and `actual` name, for QuestieDB's own `RequestingAddon`.
3. Read QuestieDB's chat lines 20 seconds after login with
   `wow-lua-bridge messages -C 'QuestieDB'`.
4. Remove every folder starting with `ZZSP` and `ZZStackProbeLib` when done.
