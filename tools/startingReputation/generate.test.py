#!/usr/bin/env python3
"""Starting reputation generator tests; every wago.tools response is a fixture, nothing touches the network."""
import io
import json
from pathlib import Path
import re
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout
from unittest.mock import patch

import generate

BUILDS_URL = "https://wago.tools/api/builds"
BUILDS = {
    # wow_classic carries both Cata and Mists; each flavor must stay on its own expansion.
    "wow_classic": [{"version": "4.4.2.60895"}, {"version": "5.5.4.71317"}, {"version": "4.4.1.1"}],
    "wowf": [{"version": "1.60.1.71309"}],
}
CATA, MISTS, FOREVER = "4.4.2.60895", "5.5.4.71317", "1.60.1.71309"


HORDE_RACES, NEUTRAL_RACES = (2, 5, 6, 8, 9, 10, 26, 96), (24,)


def chr_races(bits, names=None):
    """ChrRaces rows for race ID to bit. Races are named "Race N" unless named here; sides are the real ones."""
    names = names or {}
    rows = ['%d,%d,"%s",%d\n' % (race, bit, names.get(race, "Race %d" % race),
                                 2 if race in NEUTRAL_RACES else 1 if race in HORDE_RACES else 0)
            for race, bit in bits.items()]
    return "ID,PlayableRaceBit,Name_lang,Alliance\n" + "".join(rows)


# Each flavor's playable races on the bits their clients give them. Both clients also give bit 20 to a race
# nobody plays there (27), and have a race without a bit (12).
CATA_BITS = {race: (21 if race == 22 else race - 1) for race in generate.FLAVORS["Cata"].races}
FOREVER_BITS = {race: {95: 32, 96: 33}.get(race, race - 1) for race in generate.FLAVORS["Forever"].races}
EXTRA_BITS = {27: 20, 12: -1}
# Forever's two Skyborne share a name here, so the comments must tell them apart by side.
CATA_RACES = chr_races({**CATA_BITS, **EXTRA_BITS})
FOREVER_RACES = chr_races({**FOREVER_BITS, **EXTRA_BITS}, {95: "Skyborne", 96: "Skyborne"})
CLASSES = "ID,Name_lang\n1,Warrior\n2,Paladin\n3,Hunter\n4,Rogue\n5,Priest\n7,Shaman\n8,Mage\n9,Warlock\n11,Druid\n"
EVERY_CLASS = 1503  # The bits of the classes above: their IDs minus 1.
CATA_PLAYABLE = sum(1 << bit for bit in CATA_BITS.values())

STANDING_HEADER = ",".join("Reputation%s_%d" % (kind, i)
                           for kind in ("ClassMask", "Base", "Flags", "Max") for i in range(4))
SPLIT_HEADER = ("ID,Name_lang,ReputationIndex," + STANDING_HEADER + ","
                + ",".join("ReputationRaceMasks%d_0,ReputationRaceMasks%d_1" % (i, i) for i in range(4)))
SINGLE_HEADER = ("ID,Name_lang,ReputationIndex," + ",".join("ReputationRaceMask_%d" % i for i in range(4)) + ","
                 + STANDING_HEADER)


def standing_columns(slots):
    """Each slot after its race mask is (class mask, base) with optional flags and maximum."""
    completed = [slot if len(slot) == 4 else (*slot, 0, 42999) for slot in slots]
    return ",".join(str(value) for column in zip(*completed) for value in column)


def split_row(faction_id, name, index, slots):
    """A row in the export of newer clients: each race mask as two signed 32-bit halves."""
    slots = list(slots) + [(0, 0, 0, 0)] * (4 - len(slots))
    masks = ["%d,%d" % (slot[0], slot[1]) for slot in slots]
    return '%d,"%s",%d,%s,%s' % (faction_id, name, index, standing_columns(s[2:] for s in slots), ",".join(masks))


def single_row(faction_id, name, index, slots):
    """A row in Cata's export: each race mask as one signed 64-bit value."""
    slots = list(slots) + [(0, 0, 0)] * (4 - len(slots))
    return '%d,"%s",%d,%s,%s' % (faction_id, name, index, ",".join(str(s[0]) for s in slots),
                                 standing_columns(s[1:] for s in slots))


# Faction IDs, names and values are invented, so they cannot be mistaken for the real data.
FOREVER_FACTIONS = "\n".join([
    SPLIT_HEADER,
    # All 64 bits set (-1, -1) includes every race: written as 0.
    split_row(9001, "Every race", 0, [(-1, -1, 0, -6500)]),
    # Skyborne Alliance on bit 32 sits in the high half; race 1 and an unplayable race's bit in the low half.
    split_row(9002, "Skyborne Alliance", 1, [(1 | 1 << 20, 0, 0, 4000), (0, 1, 0, 3100)]),
    # A slot of only unplayable races includes no player. A slot without masks includes everyone and ends
    # the list, so the slot after it never applies.
    split_row(9003, "Catch-all", 2, [(1 << 20, 0, 0, 999), (2, 0, 4, -42000), (0, 0, 0, 1), (1, 0, 0, 5000)]),
    # A slot with only a class mask is not a catch-all: the slots after it still apply.
    split_row(9004, "Druids first", 3, [(0, 0, 479, 0), (40, 0, 1024, 2000)]),
    # A negative low half must not spill into the high half, where Skyborne's bits are.
    split_row(9005, "Negative low half", 4, [(-2, 0, 0, -42000)]),
    # Trailing entries of 0 are the same as none.
    split_row(9006, "Trailing zero", 5, [(1, 0, 0, 300), (2, 0, 0, 0)]),
    # Exactly the Horde's races (2, 5, 6, 8 and Skyborne 96 on bit 33), and the Alliance's for every class.
    split_row(9009, "Horde side", 7, [(178, 2, 0, -3500)]),
    split_row(9010, "Alliance side", 8, [(77, 1, EVERY_CLASS, 9000)]),
    # No reputation at all, and a faction everyone starts at 0 with: both left out.
    split_row(9007, "No reputation", -1, [(-1, -1, 0, -42000)]),
    split_row(9008, "Neutral for everyone", 6, [(1, 0, 0, 0)]),
]) + "\n"
CATA_FACTIONS = "\n".join([
    SINGLE_HEADER,
    # Cata's single 64-bit column, negative when the top bit is set.
    single_row(9101, "Every race", 0, [(-1, 0, -2900)]),
    # Every playable race plus an unplayable one is still every race; without one playable race it is not.
    single_row(9102, "Every race and more", 1, [(CATA_PLAYABLE | 1 << 20, 0, -42000)]),
    single_row(9103, "All but one race", 2, [(CATA_PLAYABLE - 1, 0, 1000)]),
]) + "\n"


def wago_url(table, build):
    return "https://wago.tools/db2/%s/csv?build=%s" % (table, build)


TABLES = {
    wago_url("ChrRaces", FOREVER): FOREVER_RACES,
    wago_url("ChrClasses", FOREVER): CLASSES,
    wago_url("Faction", FOREVER): FOREVER_FACTIONS,
    wago_url("ChrRaces", CATA): CATA_RACES,
    wago_url("ChrClasses", CATA): CLASSES,
    wago_url("Faction", CATA): CATA_FACTIONS,
}


class FakeWago:
    """Stands in for urlopen; records every URL so tests can prove what was fetched."""

    def __init__(self, tables=None):
        self.tables = dict(TABLES if tables is None else tables)
        self.urls = []

    def __call__(self, request, timeout=None):
        url = request.full_url
        self.urls.append(url)
        if url == BUILDS_URL:
            return io.BytesIO(json.dumps(BUILDS).encode())
        if url not in self.tables:
            raise OSError("404 for " + url)
        return io.BytesIO(self.tables[url].encode("utf-8"))


class StartingReputationTest(unittest.TestCase):
    def setUp(self):
        generate.fetch.cache_clear()

    def run_main(self, argv, wago):
        root = Path(tempfile.mkdtemp())
        out, err = io.StringIO(), io.StringIO()
        with patch.object(generate, "urlopen", wago), patch.object(generate, "ROOT", root), \
                redirect_stdout(out), redirect_stderr(err):
            code = generate.main(argv)
        return code, root, err.getvalue()

    def test_forever_masks_are_decoded_cut_to_playable_races_and_kept_in_order(self):
        with patch.object(generate, "urlopen", FakeWago()):
            factions = generate.read_factions(FOREVER, generate.FLAVORS["Forever"].races)
        races_2_to_8 = sum(1 << (race - 1) for race in range(2, 9))
        self.assertEqual({9001: ("Every race", [(0, 0, -6500)]),
                          9002: ("Skyborne Alliance", [(1, 0, 4000), (1 << 32, 0, 3100)]),
                          9003: ("Catch-all", [(2, 4, -42000), (0, 0, 1)]),
                          9004: ("Druids first", [(0, 479, 0), (40, 1024, 2000)]),
                          9005: ("Negative low half", [(races_2_to_8, 0, -42000)]),
                          9006: ("Trailing zero", [(1, 0, 300)]),
                          9009: ("Horde side", [(178 | 1 << 33, 0, -3500)]),
                          9010: ("Alliance side", [(77 | 1 << 32, EVERY_CLASS, 9000)])}, factions)

    def test_cata_reads_its_single_signed_column_and_every_race_becomes_0(self):
        with patch.object(generate, "urlopen", FakeWago()):
            factions = generate.read_factions(CATA, generate.FLAVORS["Cata"].races)
        self.assertEqual({9101: ("Every race", [(0, 0, -2900)]),
                          9102: ("Every race and more", [(0, 0, -42000)]),
                          9103: ("All but one race", [(CATA_PLAYABLE - 1, 0, 1000)])}, factions)

    def test_only_profession_standings_are_excluded(self):
        tables = dict(TABLES)
        tables[wago_url("Faction", FOREVER)] = "\n".join([
            SPLIT_HEADER,
            split_row(549, "Leatherworking - Tribal", 24, [(-1, -1, 0, 2999, 4, 3000)]),
            # Wildhammer Clan has the hidden bit and a low cap on Forever.
            split_row(471, "Wildhammer Clan", 8, [(73, 0, 0, 150, 20, 3000), (4, 0, 0, 500, 16, 3000)]),
            # Change one column at a time to guard against a broader filter.
            split_row(9201, "Additional flag", 1, [(1, 0, 0, 2999, 20, 3000)]),
            split_row(9202, "Higher cap", 2, [(1, 0, 0, 2999, 4, 42999)]),
            split_row(9203, "Different base", 3, [(1, 0, 0, 150, 4, 3000)]),
        ])
        with patch.object(generate, "urlopen", FakeWago(tables)):
            factions = generate.read_factions(FOREVER, generate.FLAVORS["Forever"].races)
        self.assertEqual({471: ("Wildhammer Clan", [(73, 0, 150), (4, 0, 500)]),
                          9201: ("Additional flag", [(1, 0, 2999)]),
                          9202: ("Higher cap", [(1, 0, 2999)]),
                          9203: ("Different base", [(1, 0, 150)])}, factions)

    def test_profession_filter_checks_flags_and_cap_per_slot(self):
        # A zero starting value before a nonzero one is normally kept. This makes the
        # Blacksmithing case observable independently of trailing-zero removal.
        tables = dict(TABLES)
        tables[wago_url("Faction", CATA)] = SINGLE_HEADER + "\n" + single_row(9204, "Mixed", 1, [
            (1, 0, 0, 4, 42999), (2, 0, 0, 4, 3000), (4, 0, 2999, 4, 3000), (8, 0, 2999, 0, 3000),
        ])
        with patch.object(generate, "urlopen", FakeWago(tables)):
            factions = generate.read_factions(CATA, generate.FLAVORS["Cata"].races)
        self.assertEqual([(1, 0, 0), (8, 0, 2999)], factions[9204][1])

    def test_a_playable_race_without_a_bit_is_an_error(self):
        tables = dict(TABLES)
        tables[wago_url("ChrRaces", CATA)] = chr_races({race: bit for race, bit in CATA_BITS.items() if race != 22})
        code, _, err = self.run_main(["Cata"], FakeWago(tables))
        self.assertEqual(1, code)
        self.assertIn("no race bit for race 22", err)

    def test_each_flavor_takes_the_newest_build_of_its_own_expansion(self):
        self.assertEqual(CATA, generate.newest_build(BUILDS, generate.FLAVORS["Cata"]))
        self.assertEqual(MISTS, generate.newest_build(BUILDS, generate.FLAVORS["Mists"]))

    def test_main_writes_the_lua_file_with_its_build(self):
        code, root, err = self.run_main(["Forever"], FakeWago())
        self.assertEqual(0, code, err)
        text = (root / generate.FLAVORS["Forever"].output).read_text(encoding="utf-8")
        self.assertIn("-- Factions: Faction %s. Races and classes: ChrRaces and ChrClasses %s." % (FOREVER, FOREVER), text)
        self.assertIn("--   ./questiedb.sh starting-reputation all\n", text)
        self.assertIn("--   ./questiedb.sh starting-reputation Forever --build Forever=%s\n" % FOREVER, text)
        self.assertIn("    [9002] = { -- Skyborne Alliance\n", text)

        def comment(code):
            match = re.search(r"^        %s +-- (.*)$" % re.escape(code), text, re.MULTILINE)
            return match and match.group(1)
        self.assertEqual("Everyone: Hated", comment("{0, 0, -6500},"))
        self.assertEqual("Race 1: Friendly", comment("{1, 0, 4000},"))
        self.assertEqual("Skyborne (Alliance): Friendly", comment("{4294967296, 0, 3100},"))
        self.assertEqual("Every race; Warrior, Paladin, Hunter, Rogue, Priest, Shaman, Mage, Warlock: Neutral",
                         comment("{0, 479, 0},"))
        self.assertEqual("Race 4, Race 6; Druid: Neutral", comment("{40, 1024, 2000},"))
        self.assertEqual("Horde: Hostile", comment("{%d, 0, -3500}," % (178 | 1 << 33)))
        self.assertEqual("Alliance: Honored", comment("{%d, %d, 9000}," % (77 | 1 << 32, EVERY_CLASS)))

    def test_multiline_names_stay_in_lua_comments(self):
        tables = dict(TABLES)
        tables[wago_url("Faction", FOREVER)] = SPLIT_HEADER + "\n" + split_row(
            9001, "Every\r\nrace", 0, [(1, 0, 1, 4000)])
        tables[wago_url("ChrRaces", FOREVER)] = FOREVER_RACES.replace('"Race 1"', '"Race\nOne"')
        tables[wago_url("ChrClasses", FOREVER)] = CLASSES.replace("1,Warrior", '1,"Arms\rWarrior"')

        code, root, err = self.run_main(["Forever"], FakeWago(tables))
        self.assertEqual(0, code, err)
        text = (root / generate.FLAVORS["Forever"].output).read_text(encoding="utf-8")
        self.assertIn("    [9001] = { -- Every race\n", text)
        self.assertIn("        {1, 1, 4000}, -- Race One; Arms Warrior: Friendly\n", text)

    def test_standing_names_start_at_the_game_thresholds(self):
        cases = {-42000: "Hated", -6001: "Hated", -6000: "Hostile", -3001: "Hostile", -3000: "Unfriendly",
                 -1: "Unfriendly", 0: "Neutral", 2999: "Neutral", 3000: "Friendly", 9000: "Honored",
                 21000: "Revered", 41999: "Revered", 42000: "Exalted"}
        self.assertEqual(cases, {reputation: generate.standing(reputation) for reputation in cases})

    def test_all_generates_every_flavor(self):
        # The fixtures cover two flavors, so "all" means those two here.
        flavors = {name: generate.FLAVORS[name] for name in ("Forever", "Cata")}
        with patch.dict(generate.FLAVORS, flavors, clear=True):
            code, root, err = self.run_main(["all"], FakeWago())
        self.assertEqual(0, code, err)
        self.assertEqual(sorted(flavor.output for flavor in flavors.values()),
                         sorted(path.relative_to(root).as_posix() for path in root.rglob("*.lua")))

    def test_a_bad_table_writes_nothing_for_any_flavor(self):
        tables = dict(TABLES)
        tables[wago_url("Faction", CATA)] = "ID,Name_lang\n576,Timbermaw Hold\n"
        code, root, err = self.run_main(["Forever", "Cata"], FakeWago(tables))
        self.assertEqual(1, code)
        self.assertIn("Faction %s has no column" % CATA, err)
        self.assertEqual([], list(root.rglob("*.lua")))

    def test_a_start_outside_hated_to_exalted_is_rejected(self):
        tables = dict(TABLES)
        tables[wago_url("Faction", CATA)] = SINGLE_HEADER + "\n" + single_row(9101, "Every race", 0, [(-1, 0, -50000)]) + "\n"
        code, _, err = self.run_main(["Cata"], FakeWago(tables))
        self.assertEqual(1, code)
        self.assertIn("outside Hated to Exalted", err)


if __name__ == "__main__":
    unittest.main()
