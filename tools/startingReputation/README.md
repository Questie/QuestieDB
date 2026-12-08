# Starting reputation tool

`generate.py` writes the starting reputation support data that `LibQuestieDB.Support.Get("StartingReputation")`
publishes and `LibQuestieDB.GetStartingReputation` answers from. It is never run by Generation or CI; run it when a
client update may have changed where players start, then review the diff and commit it.

```sh
./questiedb.sh starting-reputation all                          # all flavors, newest builds
./questiedb.sh starting-reputation Forever                      # one flavor
./questiedb.sh starting-reputation --build Cata=4.4.2.60895     # pin a build; repeat for more flavors
```

It needs Python 3.8+ and its standard library, and writes nothing when a table is missing or malformed.

## Why

The client has no standing for a faction the player hasn't met. Questie used to guess: Neutral for every faction, except
eight it counted as Hated. The client's own data disagrees with that list. Timbermaw Hold starts Hostile (Unfriendly
from Cata on) and Sporeggar Unfriendly, while the Mag'har and the Kurenai start Unfriendly for one faction and Hated for
the other. Many factions
missing from the list don't start at Neutral either: every Horde race starts Hated with Stormwind.

## Sources

The generator downloads three tables per flavor from wago.tools. Each generated file names the build it was made from.

| Fact | Table and columns |
| --- | --- |
| Where each group of players starts | `Faction`: `ReputationBase_0..3`, `ReputationClassMask_0..3`, and the race masks |
| Which bit each race has in those masks | `ChrRaces.PlayableRaceBit` |
| Race names and sides, for the comments | `ChrRaces.Name_lang` and `ChrRaces.Alliance` (0 Alliance, 1 Horde, 2 neutral) |
| Class names, for the comments | `ChrClasses.Name_lang`; a class's bit is its ID minus 1 |

Cata exports each race mask as one signed 64-bit column, `ReputationRaceMask_N`. The other clients split it into two
signed 32-bit halves, `ReputationRaceMasksN_0` and `ReputationRaceMasksN_1`. Factions with a negative
`ReputationIndex` have no reputation and are left out, and so are factions every player starts at 0 with.

| Flavor | Product | Builds |
| --- | --- | --- |
| Vanilla | `wow_classic_era` | `1.15.*` |
| TBC | `wow_anniversary` | `2.5.*` |
| Wrath | `wow_classic_titan` | `3.80.*` |
| Cata | `wow_classic` | `4.4.*` |
| Mists | `wow_classic` | `5.5.*` |
| Forever | `wowf` | `1.60.*` |

## Races

`ChrRaces` gives race bits to races nobody can play in that flavor: Era's gives one to goblins, and Forever's gives
bits to retail races, from goblins, worgen and pandaren to the allied races. Each flavor in `generate.py` therefore
lists the races players can choose, and the generator keeps only their bits. A mask that includes all of them is
written as 0. The race bits match `LibQuestieDB.Enum.raceMaskById`, which `test.lua`'s `starting-reputation` suite
checks for every flavor.

## Comments

Every entry gets a comment that names who it includes and the standing they start at:

```lua
    [47] = { -- Ironforge
        {73, 0, 3100},             -- Human, Night Elf, Gnome: Friendly
        {8589934770, 0, -42000},   -- Horde: Hated
        {4294967296, 0, 2000},     -- High Order Skyborne: Neutral
    },
```

A mask that holds all of one side's playable races says "Alliance" or "Horde". Races that share a name, like the three
Pandaren, get their side added. A class mask that holds every class of the flavor is left out of the comment, and a
race mask of 0 reads "Everyone", or "Every race" before a list of classes. Standings start at the game's thresholds:
-6000 Hostile, -3000 Unfriendly, 0 Neutral, 3000 Friendly, 9000 Honored, 21000 Revered, 42000 Exalted.

## Which entry applies

A faction has up to four entries. The first one whose masks include the player's race and class applies, and a mask
of 0 includes everyone. A player no entry includes starts at 0. This is the rule of cMaNGOS (`FactionEntry::
GetIndexFitTo`) and of TrinityCore's master branch (`ReputationMgr::GetFactionDataIndexForRaceAndClass`). TrinityCore's
3.3.5 branch differs: there an entry without masks includes nobody.

So an entry without masks includes every player the entries before it missed, and the entries after it never
apply. The generator keeps such an entry and drops what follows. Usually it is an unused slot with a
reputation of 0, which the generator also drops, since a player no entry includes starts at 0 anyway. Forever's
faction 2801 is the exception: its first entry has no masks and a reputation of 1, so every player starts at 1.
