# `debugstack` and naming the calling addon

QuestieDB reads the call stack to name the addon behind a request when the addon doesn't say
who it is: a read of the `LibQuestieDB` global, or `RequireContract` called without a name
(`deprecation.RequestingAddon`, `src/deprecation.lua`, ADR 0017). This document records how
`debugstack` and its neighbours behave on a live client, where the "long paths truncate" belief
comes from, and what QuestieDB can do about the cases where the stack names the wrong addon or
none. Recorded so the probes are not repeated, like [`table.freeze.md`](./table.freeze.md).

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

Only Forever was measured. Warcraft Wiki's version tables list `GetSourceLocation` from 1.15.8
(Era), 2.5.5 (TBC), 5.5.0 (Mists) and 1.60.1 (Forever), so the other flavors probably run the
same engine, but nothing here was checked on them.

## Answers

- **`debugstack` does not shorten file paths on this client.** Each frame's chunk name comes
  back whole: real file paths up to the longest one the client can load, and `@`-named chunks
  up to 5,000 characters.
- **The truncation people remember is real, but somewhere else.** Error messages (`error`,
  runtime errors) and the `in function <file:line>` part of a stack line still use stock
  Lua 5.1's 60-byte chunk id: `...` plus the last 52 characters of the path.
- **The hard limit on paths is Windows', not Lua's.** The client does not load a file whose full
  path reaches 260 characters, so the deepest chunk name depends on where WoW is installed.
- **The PR's scan named every file-loaded consumer correctly in game**, at the maximum path, with
  backslashes in the TOC, through `pcall`, timers, events and tail calls. It also named the real
  Questie, installed through a symlink.
- **It names the wrong addon in two cases.** A `loadstring` chunk is named by its own source
  text, so a path *mentioned* in that code is read as the caller. And when the first frame
  outside QuestieDB names no addon, the scan keeps reading and names whichever addon sits deeper
  in the stack. Both were reproduced against QuestieDB itself (below).
- **What follows:** `addonName` stays required in `GetLibQuestieDB`, and ADR 0017, the
  `RequestingAddon` comment and `docs/api.md` now give these reasons instead of truncation.
  Still open: replacing the six-frame text scan with a walker that reads only the first frame
  outside QuestieDB.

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
  `Name`.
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

## What `RequestingAddon` does on a live client

```lua
local stack = debugstack(2, 6, 0) or ""
for addonName in stack:gmatch("[Aa][Dd][Dd][Oo][Nn][Ss][/\\]([^/\\]+)[/\\]") do
  if addonName ~= LibQuestieDB.addonName and addonName:sub(1, 9) ~= "Blizzard_" then return addonName end
end
return ""
```

It reads six frames as one string and returns the first `AddOns/<Name>/` anywhere in that text
that isn't QuestieDB or Blizzard. The probe library ran this loop verbatim, with its own name in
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

### End to end against QuestieDB

Three probe addons read `LibQuestieDB.Quest` while loading, against QuestieDB on this branch. The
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

## Where attribution still fails

1. **Source text is read as paths.** An unnamed `loadstring` chunk's name is its code, so any
   `AddOns\X\` text in that code, such as a texture path or a comment, names `X`. The same text
   makes the stack string as long as the code.
2. **The scan reads past the caller.** When the first frame outside QuestieDB names no addon
   (inline XML, `loadstring`, `/run`), the loop continues to deeper frames and returns whichever
   addon is there. An inline handler run by a callback library that ships in `ConsumerD`'s folder
   comes out as `ConsumerD`. With full paths in the stack, this, and not truncation, is how the
   scan blames the wrong addon.
3. **Some callers have no name to find:** inline XML handlers, `loadstring` code, `/run` and
   `/dump`. ADR 0017 already chooses silence over "update your addons" for these.
4. **Names can be claimed.** Any chunk compiled with an `@Interface/AddOns/X/…` name reads as
   addon `X`. That only decides whose name a warning carries, so it is not a security concern.
5. **The window is six frames.** Today's call paths put the consumer within the first three
   (`RequestingAddon` ← proxy `__index` ← reader; ← `checkContract` ← `RequireContract` ← caller).

## What we can do

**Keep `addonName` required in `GetLibQuestieDB`.** The stack is only for the global and for
`RequireContract` without a name, both of which go away with the global. A passed name has none
of the failure modes above and costs nothing.

**State the real reasons (done).** ADR 0017, the comment on `RequestingAddon` and `docs/api.md`
used to say Lua shortens long paths in the stack. They now give the reasons listed above: inline
XML and `loadstring` code have no path, and `loadstring` source text gets read as paths.

**Read only the first frame outside QuestieDB.** Walk the stack one frame at a time, skip
QuestieDB's own frames, `[C]` and `[tail call]`, and take the addon from the chunk name at the
start of the next frame. If that frame names no addon, or a Blizzard one, answer `""` instead of
reading further:

```lua
function deprecation.RequestingAddon()
  if type(debugstack) ~= "function" then return "" end
  for level = 2, 12 do
    local frame = debugstack(level, 1, 0)
    if frame == "" then return "" end
    local addonName = frame:match("^%[Interface/AddOns/([^/]+)/")
    if addonName ~= LibQuestieDB.addonName and not frame:find("^%[C%]") and not frame:find("^%[tail call%]") then
      if addonName and addonName:sub(1, 9) ~= "Blizzard_" then return addonName end
      return ""
    end
  end
  return ""
end
```

Checked live against the six-frame scan on `@`-named chunks that mimic QuestieDB's stacks:

| Case | Scan | Walker |
| --- | --- | --- |
| Direct call, `pcall`, `__index` read, tail call from a consumer file | consumer | consumer |
| `loadstring` code mentioning `Interface\AddOns\SomeOtherAddon\` | `SomeOtherAddon` ✗ | nobody |
| Inline XML run by another addon's callback library | that addon ✗ | nobody |
| Cost per call, called straight from a consumer file (bridge) | 19.3 µs | 2.0 µs |

The scan's cost depends on what sits deeper in the stack: here its window reached the bridge's
3 KB chunk name, while from plain addon files it measured about 5 µs. The walker reads only up
to the caller. Either is cheap next to how rarely it runs, since the proxy stops reading the stack
the frame after `PLAYER_LOGIN`.

Replayed over the stacks the file-loaded probes recorded, the walker's rule agrees with the scan
for every file caller: `pcall` (direct and wrapping a function), `xpcall`, `securecallfunction`,
`coroutine.wrap`, a tail call, a local helper, a `C_Timer` callback, a `PLAYER_LOGIN` handler,
XML `<Script file>` and `<OnLoad function=…>`, the 222-character path, backslashes in the TOC,
the 60-character folder name, and a callback run by another addon's helper. It differs only for
`loadstring` chunks, where it names nobody. The replay applies the rule to recorded six-frame
stacks, so the walker itself has still not run from file-loaded code or inside QuestieDB's call
paths.

The trade-off: code an addon compiles with `loadstring` and runs itself is no longer credited to
that addon. WeakAuras custom code would have produced "update WeakAuras", which doesn't fix an
aura either.

The risk: the walker only accepts frames that start with `[Interface/AddOns/`, a format measured
only on Forever. On a client that prints stack lines differently it would name nobody, and so
warn nobody, where the scan still finds a name. Check one Era stack line before shipping it.

The tests would need the client's real line format. `test.lua` currently builds stack fixtures in
stock Lua's shape (`path:46: in function <path:40>`, `` [C]: in function `pcall' ``) and
includes a backslash path, which the client's file loader never produces. The walker anchors on `[Interface/AddOns/`,
so those fixtures should be rebuilt from the lines recorded above, and the stub must answer per
level.

**Rejected:** `GetSourceLocation` (no level argument); `AddSourceLocationExclude` with a script
object per lookup (leaks, client-wide); parsing error positions or the `<file:line>` part (cut at
52 characters).

## Reproducing

1. `uv run python tools/probe-addon/gen-debugstack-probes.py <WoW>/_forever_/Interface/AddOns`.
   It writes the `ZZSP*` addons. `ZZSPDeep` deliberately lists files past the path limit, so
   expect "Error loading" warnings; `ZZSPQDB*` need QuestieDB installed.
2. `/reload`, then read the `ZZSP` global (`ZZSP.order`, `ZZSP.results[label]`) through
   `wow-lua-bridge run`, and the QuestieDB chat lines 20 seconds after login with
   `wow-lua-bridge messages -C 'QuestieDB:'`.
3. Remove every folder starting with `ZZSP` and `ZZStackProbeLib` when done.
