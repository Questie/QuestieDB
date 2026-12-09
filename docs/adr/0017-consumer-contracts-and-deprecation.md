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
message when this release doesn't support `contract`. QuestieDB also prints the refusal for the
player (below), since a consumer may not. The addon name is required and raises an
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

`RequireContract(required, addonName?)` stays for consumers released before `GetLibQuestieDB`,
and goes away with the global: the release that starts removing the global lists it in
`deprecations.lua` as well.
It takes the name optionally and reads the stack without one. A name that isn't a string is
ignored rather than an error, so an old consumer calling `LibQuestieDB:RequireContract(5)` with a
colon still gets `false` and a message, as before names existed.

## The planned floor announces a removal

`config.plannedMinSupportedContract` is the `minSupportedContract` an upcoming release will
raise the floor to, published as `LibQuestieDB.plannedMinSupportedContract`. A consumer below it
still passes, and the player is told to update that addon. It lies between
`minSupportedContract` and `contractVersion`; equal to `minSupportedContract`, nothing is
planned. Release notes and `release.json` carry it too, for addon authors and tooling.

## Warnings come from QuestieDB, once per reason, after login

Released consumers only read the contract check's yes or no, so QuestieDB prints the warning
itself:

> Questie: this version uses QuestieDB contract 5, which an upcoming QuestieDB release no longer
> supports. To keep it working, update Questie. If that doesn't help, tell its author.

- **Players see it, not just authors.** Updating the addon is the one fix a player can apply, and
  the message says which. When updating doesn't help, often because no update exists yet, it
  asks them to tell the author.
- **The line starts with the addon's name,** not QuestieDB's. The fix is in that addon, and
  players report a chat line to the name it starts with. The sentence still names QuestieDB, so
  the addon's author can tell where it comes from. When no addon could be named, the line starts
  with QuestieDB and says "An addon".
- **Colour marks what matters:** the addon in orange, what it uses in gold, and a name QuestieDB
  already removed in red.
- **One line per reason, once per session.** An addon that asks for a deprecated contract and
  also reads the global gets a line for each, so its author sees everything to fix at once. An
  addon's lines print most urgent first: a refused contract, removed names, the deprecated
  contract, deprecated names, then the global.
- **Refusals are printed too.** A valid contract outside the supported range means one side is
  outdated, and a consumer may ignore the message `GetLibQuestieDB` or `RequireContract` returns.
  When the addon is newer, QuestieDB is what to update, so the line starts with it: "QuestieDB:
  Questie needs QuestieDB contract 7, which this version doesn't support yet. To use Questie,
  update QuestieDB." When QuestieDB no longer supports the contract, the line starts with the
  addon. An invalid request, such as a colon call or a fraction, is a bug in the asking code, so
  only the caller hears about it. A consumer that prints the returned message too shows the
  player both, which is acceptable for something this rare.
- **20 seconds after `PLAYER_LOGIN`,** so the message isn't lost while a slow client loads. An
  addon loaded later is warned with the next pending warning, or 20 seconds after its request.
- **Login is QuestieDB's own flag,** set in its `PLAYER_LOGIN` handler, so a check in another
  addon's handler, where `IsLoggedIn()` may still answer false, doesn't wait for a second login.
- **An addon may take over its heads-ups, not its breakage.** `GetLibQuestieDB`'s optional third
  argument is a handler that receives each line, and a structured reason, instead of chat: an
  author can show them in their own window or only in a debug mode. A refused contract or a
  removed name prints as well. The handler is the addon's own code, so when these lines matter
  most, it is the outdated part: an abandoned addon that only shows warnings in debug mode would
  leave its players with a broken addon and no word of why. A handler that raises still prints its
  line, so a bug in it can't hide a warning.

## Older consumers get a view of the library

A consumer gets the library itself when nothing it may use was deprecated or removed since its
contract. That is the normal case, and it costs nothing.

Otherwise it gets a view built from `deprecations.lua`. The view shares every table with the
library except those on the path to a changed name, where it has a layer of its own: a plain
table holding a copy of the library's values, which reads any key it doesn't hold from the
library and writes such keys into it. A key it holds is the view's own, so writing it changes
only the view, and a plain value the library changes later, such as a flag or the current
locale, stays as it was in the view. At the changed name, a wrapper warns, naming the addon passed to `GetLibQuestieDB`, and keeps
answering:

- **Deprecated:** the name works as before.
- **Removed:** the name answers the entry's `fallback` instead of crashing the addon. A removed
  function stays callable; a removed field answers through its accessor and through `Get`,
  `GetAll`, `GetRaw` and `GetByIndex`, by name and by index. The addon already behaves
  differently, so its warning says updating fixes it rather than keeps it working.

An entry doesn't say whether its name is a field: a lowercase name directly below Quest, Npc,
Item or Object is one, since fields are lowercase and entity methods uppercase. That still holds
once a field is removed, when nothing else in the library would tell. A removed function
elsewhere can't be told apart from a removed value, so its entry says `callable = true`. The
`contract-surface` suite checks both: the naming rule, and that `callable` is set exactly on
functions that aren't fields. A forgotten flag fails the suite rather than crashing an addon
after the removal.

An entry applies to a consumer of contract `c` when this release deprecates it and `c` is below
its `removedIn`. A name deprecated but not removed therefore wraps the latest contract too: a
consumer written for the latest contract that still uses it should hear about it. Views are built
once per contract and addon. A view built for one addon skips the warning's bookkeeping once it
has warned about a name, so later uses cost only the wrapper. The global's view serves every
addon that reads the global, so it reads the stack on each use of a changed name.

Layers rather than metatable proxies keep `pairs` and `rawget` working, since Lua 5.1 has no
`__pairs`. Wrapping per view rather than hooking the shared tables keeps the cost on the
consumers that use changed names; a hook on the library's own tables would run for everyone.

## The global is the contract 5 view, behind a proxy

Consumers that read the `LibQuestieDB` global don't say which contract they want. They were all
written before `GetLibQuestieDB`, so for contract 5 or older, and the global serves the contract
5 view.

The global is going away, and while `config.deprecateLibQuestieDBGlobal` is on it is a proxy
that warns each addon reading it. A shared table carries no name, so the proxy reads the stack:

- **On every lookup, for the whole session.** Most consumers bind the global while they load,
  but one loaded on demand, or an integration that waits for another addon to start, first
  reads it long after login. Each lookup reads the stack, so the global is slower than asking by
  name, on the first step only: `LibQuestieDB.Quest` returns a plain table, and functions bound
  from it cost nothing extra. The global is going away, so its readers pay that until they
  update.
- **Only the caller's frame names it.** The stack is read one frame at a time, past QuestieDB's
  own frames, C functions such as `pcall`, and frames lost to tail calls. The first frame after
  those is the reader. Frames below it belong to whoever called the reader, so reading on would
  name the wrong addon: a library that runs another addon's handler, for example.
- **Only named addons are warned.** Blizzard's own code such as `/dump`, and code with no addon
  path such as an inline XML handler, would otherwise produce "update your addons", which gives
  the player nothing to act on.
- **Addons newer than QuestieDB are not warned.** `GetLibQuestieDB` refuses an addon that asks
  for a contract this release doesn't have yet, and such an addon may read the global only to
  finish loading. Its own message says to update QuestieDB; "update the addon" would be wrong.
  Every other addon that asked `GetLibQuestieDB` is still warned when it reads the global, next
  to any contract warning, since each is a separate thing to fix.

The switch is off in the release that adds `GetLibQuestieDB`, and the global is the contract 5
view itself. Questie moves to `GetLibQuestieDB` in that release, but every other consumer reads
the global and none can have moved yet: turned on now, the warning would tell their players to
install an update that doesn't exist. It turns on in a later release, once addon authors have had
time to move.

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
- While the switch is on, every lookup through the global reads the stack, so a consumer that
  looks up `LibQuestieDB.Quest` in a loop instead of binding it pays a few microseconds each
  time, and more when the reader is an unnamed `loadstring` chunk, whose frame carries its whole
  source. That lasts only until the global goes.
- The global's own removal follows the same pattern: once consumers use `GetLibQuestieDB`, a
  later release removes it, and `GetLibQuestieDB` is the only way into QuestieDB. `RequireContract`
  goes with it, deprecated in the same release, since `GetLibQuestieDB` makes the same check.
