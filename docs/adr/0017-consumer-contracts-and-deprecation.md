# 17. Consumer contracts and deprecation

Status: accepted.

QuestieDB and its consumers release separately, and players update them separately. Until
contract 6, a consumer checked its contract with `LibQuestieDB.RequireContract(n)` and read the
`LibQuestieDB` global. That check only answers yes or no, so QuestieDB could add to the API but
never remove anything without breaking every consumer that still used it, with no warning
beforehand.

Contract 6 makes the contract request the way into QuestieDB, warns the player before anything a
consumer uses goes away, and keeps answering for older consumers after it does. The deprecated
names live in [`deprecations.lua`](../../deprecations.lua) at the repository root;
[`src/deprecation.lua`](../../src/deprecation.lua) applies them; `docs/api.md` "Deprecated
contracts" is the consumer-facing description.

## Consumers ask for a contract, by name

`GetLibQuestieDB(contract, addonName)` is a global that returns the library, or nil and a
message when this release doesn't support `contract`. The addon name is required and raises an
error at the caller's line when missing.

Knowing who asks for what lets QuestieDB warn the right addon and serve it the right view
(below). The name can't be read reliably any other way:

- `...` names only the addon owning the file it is read in, so inside QuestieDB it always says
  QuestieDB.
- `C_AddOns` has no "calling addon" function: every function there looks up an addon already
  named (checked against the Era and Forever API documentation).
- `debugstack` names the caller only when its code was loaded from a file. Inline XML handlers
  and `loadstring` code carry no addon path, and a `loadstring` chunk shows its source text, so a
  path that code merely mentions reads as the caller. File paths themselves come back whole; see
  [`docs/debugstack.md`](../debugstack.md).

`RequireContract(required, addonName?)` stays for consumers released before `GetLibQuestieDB`.
It takes the name optionally and reads the stack without one. A name that isn't a string is
ignored rather than an error, so an old consumer calling `LibQuestieDB:RequireContract(5)` with a
colon still gets `false` and a message, as before names existed.

## The planned floor announces a removal

`config.plannedMinSupportedContract` is the `minSupportedContract` an upcoming release will
raise the floor to, published as `LibQuestieDB.plannedMinSupportedContract`. A consumer below it
still passes, and the player is told to update that addon. It lies between
`minSupportedContract` and `contractVersion`; equal to `minSupportedContract`, nothing is
planned. Release notes and `release.json` carry it too, for addon authors and tooling.

## Warnings come from QuestieDB, once, after login

Released consumers only read the contract check's yes or no, so QuestieDB prints the warning
itself:

> QuestieDB: Questie uses QuestieDB contract 5, which an upcoming QuestieDB release no longer
> supports. Update Questie to keep it working.

- **Players see it, not just authors.** Updating the addon is the one fix a player can apply, and
  the message says which.
- **Once per addon per session.** A deprecated contract is named in preference to other reasons,
  since updating fixes them all.
- **20 seconds after `PLAYER_LOGIN`,** so the message isn't lost while a slow client loads. An
  addon loaded later is warned with the next pending warning, or 20 seconds after its request.
- **Login is QuestieDB's own flag,** set in its `PLAYER_LOGIN` handler, so a check in another
  addon's handler, where `IsLoggedIn()` may still answer false, doesn't wait for a second login.

## Older consumers get a view of the library

A consumer gets the library itself when nothing it may use was deprecated or removed since its
contract. That is the normal case, and it costs nothing.

Otherwise it gets a view built from `deprecations.lua`. The view shares every table with the
library except those on the path to a changed name, where it has a layer of its own: a plain
table holding the library's values, reading anything missing from the library and writing into
it. At the changed name, a wrapper warns, naming the addon passed to `GetLibQuestieDB`, and keeps
answering:

- **Deprecated:** the name works as before.
- **Removed:** the name answers the entry's `fallback` instead of crashing the addon. A removed
  function stays callable; a removed field answers through its accessor and through `Get`,
  `GetAll`, `GetRaw` and `GetByIndex`, by name and by index.

An entry applies to a consumer of contract `c` when this release deprecates it and `c` is below
its `removedIn`. A name deprecated but not removed therefore wraps the latest contract too: a
consumer written for the latest contract that still uses it should hear about it. Views are built
once per contract and addon.

Layers rather than metatable proxies keep `pairs` and `rawget` working, since Lua 5.1 has no
`__pairs`. Wrapping per view rather than hooking the shared tables keeps the cost on the
consumers that use changed names; a hook on the library's own tables would run for everyone.

## The global is the contract 5 view, behind a proxy

Consumers that read the `LibQuestieDB` global don't say which contract they want. They were all
written before `GetLibQuestieDB`, so for contract 5 or older, and the global serves the contract
5 view.

The global is going away, and while `config.deprecateLibQuestieDBGlobal` is on it is a proxy
that warns each addon reading it. A shared table carries no name, so the proxy reads the stack:

- **Only while addons load and log in,** which is when consumers bind the global, including
  other addons' `PLAYER_LOGIN` handlers such as AceAddon's `OnEnable`. From the frame after
  `PLAYER_LOGIN` it only forwards, so a stack read never lands on a hot path. Forwarding costs
  about twice a plain lookup on the first step only: `LibQuestieDB.Quest` returns the real
  table, and functions bound from it cost nothing extra.
- **Only named addons are warned.** Blizzard's own code such as `/dump`, and code with no addon
  path such as an inline XML handler, would otherwise produce "update your addons", which gives
  the player nothing to act on.
- **Addons that asked `GetLibQuestieDB` are not warned.** Such an addon has moved off the global
  and reads it only to finish loading after its contract was refused. Its own message then says
  which side to update; "update the addon" would be wrong when the addon is the newer one.

The switch is on from contract 6, because Questie ships with QuestieDB and moves to
`GetLibQuestieDB` in the same release: the warning reaches only addons that have an update to
install. Turned on before any consumer had moved, it would tell every player to install an update
that doesn't exist.

## Replacements keep the updated consumers working

Replacing a name, with the replacement arriving in contract N:

1. Contract N adds the replacement, `deprecations.lua` lists the old name with
   `deprecatedIn = N`, and the planned floor becomes N.
2. A few releases pass, with every affected consumer warned.
3. Contract N + 1 removes the old name (`removedIn = N + 1`) and raises `minSupportedContract`
   to N, not N + 1.

Raising the floor only to N is what makes the switch painless. A consumer that moved to the
replacement during step 2 asks for N and keeps working through step 3 without another release.
Raising it to N + 1 would make every consumer release again at the same moment as QuestieDB,
including those that had already moved: the lockstep update the contract range exists to avoid.

A name removed without a replacement takes the same steps with a `fallback` older consumers can
live with. Its stub keeps the name answering for them, so the floor doesn't have to rise at all.

## Rejected alternatives

- **No contract bump for a public field.** Publishing `plannedMinSupportedContract` without a
  bump would have left consumers unable to rely on it; contract 6 promises it together with
  `GetLibQuestieDB`.
- **Stack reading alone.** It works for consumers already released, but code outside an addon's
  files names no addon or the wrong one, and every new consumer can simply pass its name.
- **A metatable proxy over the whole library for every consumer.** Every lookup would pay for a
  function call, and `pairs` and `==` would break for everyone. Views pay only where a name
  changed, and only for the consumers that may use it.
- **Returning nil for removed functions.** The caller would crash on the call instead; removed
  functions are stubs that answer the fallback.
- **Raising the floor to the removal contract.** See "Replacements keep the updated consumers
  working".

## Consequences

- Contract 6 promises `GetLibQuestieDB` and `LibQuestieDB.plannedMinSupportedContract`. A
  consumer that wants its own message can compare its contract with the planned floor.
- `deprecations.lua` is the single list of what is going away. The `contract-surface` suite
  checks that it lists only names a contract promised before deprecating them, and a malformed
  entry stops QuestieDB from loading.
- A removed name that returns its fallback changes behaviour instead of crashing: a removed field
  that hid a quest stops hiding it. The warning makes that visible. Where a wrong answer is worse
  than an error, the entry should not get a fallback, and the floor should rise instead.
- The proxy can't name an addon that loads on demand and reads the global after login.
- The global's own removal follows the same pattern: once consumers use `GetLibQuestieDB`, a
  later release removes it, and `GetLibQuestieDB` is the only way into QuestieDB.
