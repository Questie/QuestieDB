-- deprecations.lua
--
-- Every public QuestieDB name that is deprecated or removed. Consumers that ask GetLibQuestieDB
-- for an older contract get a view in which these names warn the player to update the addon,
-- and keep answering with `fallback` after removal instead of crashing it.
-- src/deprecation.lua applies this list. docs/adr/0017-consumer-contracts-and-deprecation.md records
-- the design; docs/api.md "Deprecated contracts" describes it for consumers.
--
-- An entry:
--   name          Path below LibQuestieDB, such as "Quest.disabledByQuest" or "RequireContract".
--   deprecatedIn  The contract that deprecates it. Warnings start in a release with this contract.
--   removedIn     Optional. The first contract without it. Consumers asking for an older
--                 contract still get the name, as a stub answering `fallback` once it's gone.
--   field         true for an entity field: reads through Get, GetAll, GetRaw and GetByIndex
--                 warn too, by name and by index.
--   callable      true for a removed function, so its stub stays callable.
--   fallback      What the name answers once removed. Defaults to nil.
--
-- Replacing a name:
--   1. Add the replacement in contract N and list the old name with deprecatedIn = N.
--   2. Set plannedMinSupportedContract to N, so consumers below it are warned too.
--   3. A few releases later, remove the old name in contract N + 1 (removedIn = N + 1) and
--      raise minSupportedContract to N. Consumers that moved to the replacement keep working.
-- Removing a name without a replacement: the same, with a fallback the old consumers can live
-- with; the floor doesn't have to rise, since the stub keeps the name answering.

local _, LibQuestieDB = ...

LibQuestieDB.deprecations = {
}
