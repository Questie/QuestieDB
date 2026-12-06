"""Test which flavors a change requires checking.

Run with python3 tools/validation/affected-flavors.test.py.
"""
from pathlib import Path
import os
import shutil
import subprocess
import unittest

ROOT = Path(__file__).resolve().parents[2]
LUA = shutil.which(os.environ.get("LUA", "lua5.1"))
ALL = ["Vanilla", "TBC", "Wrath", "Cata", "Mists", "Forever"]


def affected(*paths):
    result = subprocess.run([LUA, "tools/validation/affected-flavors.lua"], cwd=ROOT,
                            input="\n".join(paths) + "\n", capture_output=True, text=True,
                            timeout=15, check=True)
    return result.stdout.split()


class AffectedFlavors(unittest.TestCase):
    def test_should_check_only_forever_for_forever_corrections(self):
        self.assertEqual(affected("src/corrections/Forever/foreverQuestFixes.lua",
                                  "src/corrections/Forever/foreverNPCFixes.lua"), ["Forever"])

    def test_should_check_every_flavor_an_expansion_correction_reaches(self):
        self.assertEqual(affected("src/corrections/Cata/cataNPCFixes.lua"), ["Cata", "Mists"])
        self.assertEqual(affected("src/corrections/Era/classicQuestFixes.lua"), ALL[:5])

    def test_should_check_every_flavor_for_unscoped_paths(self):
        self.assertEqual(affected("src/corrections/Forever/foreverQuestFixes.lua",
                                  "generator/lib.lua"), ALL)
        self.assertEqual(affected("some/unknown/file.txt"), ALL)

    def test_should_check_every_flavor_without_changes(self):
        self.assertEqual(affected(), ALL)


if __name__ == "__main__":
    unittest.main()
