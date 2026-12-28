#!/usr/bin/env python3
"""Generate the starting reputation support files from wago.tools DB2 exports.

Usage: questiedb.sh starting-reputation [all | Vanilla TBC Wrath Cata Mists Forever] [--build FLAVOR=VERSION]

The client has no standing for a faction the player has not met, but its Faction table says where each race and
class starts. Each flavor's file lists those starting values from the flavor's own Faction and ChrRaces tables.
See README.md beside this file.
"""
from __future__ import annotations

import argparse
import csv
from dataclasses import dataclass
from functools import lru_cache
from http.client import HTTPException
import io
import json
from pathlib import Path
import sys
from typing import Optional
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[2]
BUILDS_URL = "https://wago.tools/api/builds"
SLOTS = 4  # Faction rows describe up to four groups of players.
LOWEST, HIGHEST = -42000, 42999  # Bottom of Hated, top of Exalted.
# Where each standing starts, highest first; anything lower is Hated.
STANDINGS = ((42000, "Exalted"), (21000, "Revered"), (9000, "Honored"), (3000, "Friendly"), (0, "Neutral"),
             (-3000, "Unfriendly"), (-6000, "Hostile"))
SIDES = {"0": "Alliance", "1": "Horde", "2": "neutral"}  # ChrRaces.Alliance


@dataclass(frozen=True)
class Flavor:
    """One file to generate. The prefix keeps it on its expansion when wago.tools' product moves on."""

    name: str
    product: str
    prefix: str
    output: str
    races: tuple[int, ...]  # Race IDs players can choose. ChrRaces also gives bits to races nobody plays.


CLASSIC_RACES = (1, 2, 3, 4, 5, 6, 7, 8)
TBC_RACES = CLASSIC_RACES + (10, 11)  # Blood elf, draenei.
CATA_RACES = TBC_RACES + (9, 22)  # Goblin, worgen.
FLAVORS = {flavor.name: flavor for flavor in (
    Flavor("Vanilla", "wow_classic_era", "1.15.", "support/StartingReputation/startingReputationClassic.lua",
           CLASSIC_RACES),
    Flavor("TBC", "wow_anniversary", "2.5.", "support/StartingReputation/startingReputationTBC.lua", TBC_RACES),
    Flavor("Wrath", "wow_classic_titan", "3.80.", "support/StartingReputation/startingReputationWotlk.lua",
           TBC_RACES),
    Flavor("Cata", "wow_classic", "4.4.", "support/StartingReputation/startingReputationCata.lua", CATA_RACES),
    # Pandaren: before choosing a faction, Alliance, Horde.
    Flavor("Mists", "wow_classic", "5.5.", "support/StartingReputation/startingReputationMoP.lua",
           CATA_RACES + (24, 25, 26)),
    # Skyborne: Alliance, Horde.
    Flavor("Forever", "wowf", "1.60.", "support/Forever/StartingReputation/startingReputationForever.lua",
           CLASSIC_RACES + (95, 96)),
)}


@lru_cache(maxsize=None)
def fetch(url: str) -> bytes:
    """Download one resource once per run, naming it in the error because urllib's message does not."""
    request = Request(url, headers={"User-Agent": "QuestieDB-startingReputation"})
    try:
        with urlopen(request, timeout=120) as response:
            return response.read()
    except (OSError, HTTPException) as error:  # HTTPException covers a truncated body
        raise ValueError("Download failed for %s: %s" % (url, error)) from error


def parse_version(version: str) -> tuple[int, ...]:
    parts = version.split(".")
    if len(parts) != 4 or not all(part.isdigit() for part in parts):
        raise ValueError("Not a full build version such as 1.60.1.71091: " + version)
    return tuple(int(part) for part in parts)


def newest_build(builds: dict, flavor: Flavor) -> str:
    """Pick the numerically newest build of a flavor's product on its own expansion."""
    versions = [entry["version"] for entry in builds.get(flavor.product, ())
                if entry["version"].startswith(flavor.prefix)]
    if not versions:
        raise ValueError("%s: no build starting with '%s' in %s; pin one with --build %s=VERSION"
                         % (flavor.name, flavor.prefix, flavor.product, flavor.name))
    return max(versions, key=parse_version)


def read_rows(table: str, build: str, columns: tuple[str, ...]) -> list[dict[str, str]]:
    """Read a table's CSV export, rejecting one that is incomplete instead of generating less from it."""
    name = "%s %s" % (table, build)
    url = "https://wago.tools/db2/%s/csv?build=%s" % (table, build)
    reader = csv.DictReader(io.StringIO(fetch(url).decode("utf-8")))
    missing = [column for column in columns if column not in (reader.fieldnames or ())]
    if missing:
        raise ValueError("%s has no column %s" % (name, ", ".join(missing)))
    rows = list(reader)
    if not rows:
        raise ValueError("%s has no rows" % name)
    if any(None in row or None in row.values() for row in rows):
        raise ValueError("%s has a row of the wrong length" % name)
    return rows


@dataclass(frozen=True)
class Races:
    """The races players can choose, as ChrRaces describes them."""

    playable: int  # Their race bits. Every other bit names a race nobody plays.
    names: dict[int, str]  # Race bit to name; a name several races share gets its side added.
    sides: dict[str, int]  # "Alliance" and "Horde" to the race bits of their playable races.


def read_races(build: str, races: tuple[int, ...]) -> Races:
    rows = {int(row["ID"]): row for row in read_rows("ChrRaces", build, ("ID", "PlayableRaceBit", "Name_lang", "Alliance"))}
    playable, names, sides = 0, {}, {"Alliance": 0, "Horde": 0}
    for race in races:
        row = rows.get(race)
        bit = int(row["PlayableRaceBit"]) if row else -1
        if bit < 0:
            raise ValueError("ChrRaces %s has no race bit for race %d" % (build, race))
        if row["Alliance"] not in SIDES:
            raise ValueError("ChrRaces %s: race %d is on no known side: %s" % (build, race, row["Alliance"]))
        side = SIDES[row["Alliance"]]
        playable |= 1 << bit
        names[bit] = (row["Name_lang"], side)
        if side in sides:
            sides[side] |= 1 << bit
    shared = [name for name, _ in names.values()]
    labels = {bit: "%s (%s)" % (name, side) if shared.count(name) > 1 else name for bit, (name, side) in names.items()}
    return Races(playable, labels, sides)


def read_classes(build: str) -> dict[int, str]:
    """Class bit to name, for every class the flavor has. A class's bit is its ID minus 1."""
    return {int(row["ID"]) - 1: row["Name_lang"] for row in read_rows("ChrClasses", build, ("ID", "Name_lang"))}


def race_mask(row: dict[str, str], slot: int, name: str) -> int:
    """Read a slot's race mask as unsigned 64 bits. Newer exports split it into two signed 32-bit halves."""
    low, high = "ReputationRaceMasks%d_0" % slot, "ReputationRaceMasks%d_1" % slot
    if low in row and high in row:
        return (int(row[low]) & 0xFFFFFFFF) | (int(row[high]) & 0xFFFFFFFF) << 32
    single = "ReputationRaceMask_%d" % slot
    if single in row:
        return int(row[single]) & 0xFFFFFFFFFFFFFFFF
    raise ValueError("%s has no race mask for slot %d" % (name, slot))


def is_profession_reputation(flags: int, base: int, maximum: int) -> bool:
    """Exclude hidden profession specializations from the fallback for undiscovered factions."""
    # These standings stop at the first point of Friendly (3000). Blacksmithing starts at 0.
    # Leatherworking and Engineering start one point short at 2999. Require Hidden (0x04) alone.
    # Keep all three checks. Forever's Wildhammer Clan has flags 0x14 and a 3000 cap but starts
    # at 150. Nomi in Mists has flags 0x04 and starts at 0 but caps at 42999.
    # Checking every slot in 281 client builds matched exactly the same ten specializations.
    # See README.md for the audit scope and test.lua for the IDs checked in every flavor.
    return flags == 0x04 and base in (0, 2999) and maximum == 3000


def read_factions(build: str, races: tuple[int, ...]) -> dict[int, tuple[str, list[tuple[int, int, int]]]]:
    """Map each faction with a non-zero start to its name and (race mask, class mask, reputation) entries.

    Entries keep the client's order, since the first one that includes the player applies, and a mask of 0
    includes everyone. Race masks are cut to the races players can choose, and one that includes all of them
    becomes 0. An entry that includes everyone ends the list, and trailing entries of 0 are dropped, since a
    player no entry includes starts at 0 anyway.
    """
    name = "Faction " + build
    columns = ("ID", "Name_lang", "ReputationIndex") + tuple(
        "Reputation%s_%d" % (kind, slot) for kind in ("ClassMask", "Base", "Flags", "Max") for slot in range(SLOTS))
    playable = read_races(build, races).playable
    factions = {}
    for row in read_rows("Faction", build, columns):
        if int(row["ReputationIndex"]) < 0:
            continue  # The faction has no reputation.
        entries = []
        for slot in range(SLOTS):
            raw_races = race_mask(row, slot, name)
            races = raw_races & playable
            if raw_races and not races:
                continue  # Only races nobody can play.
            classes = int(row["ReputationClassMask_%d" % slot]) & 0xFFFFFFFF
            reputation = int(row["ReputationBase_%d" % slot])
            flags = int(row["ReputationFlags_%d" % slot])
            maximum = int(row["ReputationMax_%d" % slot])
            if is_profession_reputation(flags, reputation, maximum):
                continue
            if not LOWEST <= reputation <= HIGHEST:
                raise ValueError("%s: faction %s starts at %d, outside Hated to Exalted"
                                 % (name, row["ID"], reputation))
            races = 0 if races == playable else races
            entries.append((races, classes, reputation))
            if not races and not classes:
                break  # Includes everyone, so no later entry ever applies.
        while entries and entries[-1][2] == 0:
            entries.pop()
        if entries:
            factions[int(row["ID"])] = (row["Name_lang"], entries)
    if not factions:
        raise ValueError("%s has no faction that starts away from Neutral" % name)
    return factions


def standing(reputation: int) -> str:
    return next((name for start, name in STANDINGS if reputation >= start), "Hated")


def describe(entry: tuple[int, int, int], races: Races, classes: dict[int, str]) -> str:
    """Name who an entry includes and where they start, for example "Horde; Druid: Hated"."""
    race_mask, class_mask, reputation = entry
    who = []
    remaining = race_mask
    for side, side_mask in races.sides.items():
        if side_mask and remaining & side_mask == side_mask:
            who.append(side)
            remaining &= ~side_mask
    who += [races.names[bit] for bit in sorted(races.names) if remaining >> bit & 1]
    # Bits of classes the flavor doesn't have include no player, so they go unnamed.
    class_names = [classes[bit] for bit in sorted(classes) if class_mask >> bit & 1]
    if class_mask and len(class_names) < len(classes):
        races_text = ", ".join(who) if who else "Every race"
        return "%s; %s: %s" % (races_text, ", ".join(class_names) or "no class", standing(reputation))
    return "%s: %s" % (", ".join(who) or "Everyone", standing(reputation))


def lua_comment(text: str) -> str:
    # Quoted CSV names can span lines. Lua's -- comment ends at the first CR or LF.
    return "-- " + " ".join(text.splitlines())


def render(flavor: Flavor, build: str, factions: dict[int, tuple[str, list[tuple[int, int, int]]]], races: Races,
           classes: dict[int, str]) -> str:
    lines = [
        "-- GENERATED by tools/startingReputation/generate.py. Do not edit; regenerate instead.",
        "-- Update every flavor to its newest build, from the root of the QuestieDB repository:",
        "--   ./questiedb.sh starting-reputation all",
        "-- Rebuild this file from the build it was made from:",
        "--   ./questiedb.sh starting-reputation %s --build %s=%s" % (flavor.name, flavor.name, build),
        "-- On Windows use .\\questiedb.ps1; without the wrapper, python3 tools/startingReputation/generate.py.",
        "-- Factions: Faction %s. Races and classes: ChrRaces and ChrClasses %s." % (build, build),
        "",
        "---@type QuestieDBStartingReputation",
        'local StartingReputation = QuestieLoader:ImportModule("StartingReputation")',
        "",
        "-- Faction ID to where players start, as { raceMask, classMask, reputation } in the client's order. The",
        "-- first entry whose masks include the player's race and class applies; a mask of 0 includes everyone.",
        "-- A faction that is not listed, or a player no entry includes, starts at 0 (Neutral). Each entry's",
        "-- comment names who it includes and the standing they start at.",
        "StartingReputation.byFaction = {",
    ]
    entry_code = {entry: "{%d, %d, %d}," % entry for _, entries in factions.values() for entry in entries}
    width = max(len(code) for code in entry_code.values())
    for faction_id in sorted(factions):
        faction_name, entries = factions[faction_id]
        lines.append("    [%d] = { %s" % (faction_id, lua_comment(faction_name)))
        for entry in entries:
            comment = lua_comment(describe(entry, races, classes))
            lines.append("        %s %s" % (entry_code[entry].ljust(width), comment))
        lines.append("    },")
    lines += ["}", ""]
    return "\n".join(lines)


def generate_flavor(flavor: Flavor, build: str) -> str:
    return render(flavor, build, read_factions(build, flavor.races), read_races(build, flavor.races),
                  read_classes(build))


def parse_pin(value: str) -> tuple[str, str]:
    name, _, version = value.partition("=")
    if name not in FLAVORS:
        raise argparse.ArgumentTypeError("no flavor %s; use %s" % (name, ", ".join(FLAVORS)))
    try:
        parse_version(version)
    except ValueError as error:
        raise argparse.ArgumentTypeError(str(error)) from error
    if not version.startswith(FLAVORS[name].prefix):
        raise argparse.ArgumentTypeError("%s builds start with %s, not %s" % (name, FLAVORS[name].prefix, version))
    return name, version


def main(argv: Optional[list[str]] = None) -> int:
    parser = argparse.ArgumentParser(prog="questiedb.sh starting-reputation", description=__doc__.splitlines()[0])
    parser.add_argument("flavors", nargs="*", metavar="FLAVOR",
                        help="flavors to generate, or all (the default): " + ", ".join(FLAVORS))
    parser.add_argument("--build", action="append", default=[], type=parse_pin, metavar="FLAVOR=VERSION",
                        help="use this build instead of the flavor's newest")
    options = parser.parse_args(argv)
    unknown = [name for name in options.flavors if name not in FLAVORS and name != "all"]
    if unknown:
        parser.error("no flavor %s; use all or %s" % (", ".join(unknown), ", ".join(FLAVORS)))
    names = list(FLAVORS) if not options.flavors or "all" in options.flavors else list(dict.fromkeys(options.flavors))

    try:
        builds = dict(options.build)
        unpinned = [name for name in names if name not in builds]
        if unpinned:
            published = json.loads(fetch(BUILDS_URL))
            builds.update({name: newest_build(published, FLAVORS[name]) for name in unpinned})
        # Render everything first, so a bad table never leaves the flavors at different builds.
        outputs = {FLAVORS[name].output: generate_flavor(FLAVORS[name], builds[name]) for name in names}
    except ValueError as error:
        print("starting-reputation: %s" % error, file=sys.stderr)
        return 1

    for relative, text in outputs.items():
        path = ROOT / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(text.encode("utf-8"))
        print("Wrote " + relative)
    return 0


if __name__ == "__main__":
    sys.exit(main())
