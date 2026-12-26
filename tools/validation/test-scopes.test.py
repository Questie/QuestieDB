"""Test scope selection and artifact admission using isolated builds.

Run with uv run tools/validation/test-scopes.test.py.
"""
from pathlib import Path
import os
import shutil
import subprocess
import tempfile
import unittest

from fixture import LuaFixture, ROOT

LUA = shutil.which(os.environ.get("LUA", "lua5.1"))


class EquivalenceScopes(LuaFixture):
    def test_object_only_build_proves_equivalence_without_quests(self):
        self.copy_inputs("Classic")
        # Source still loads the client lookup files even for an English-only Baked build.
        shutil.copytree(ROOT / "l10n/Classic", self.root / "l10n/Classic")
        for path in ("QuestieDB.toc", "data/_end.lua"):
            shutil.copyfile(ROOT / path, self.root / path)

        self.assert_success(self.run_lua("generate.lua", "Vanilla", "--types=Object",
                                         "--no-l10n", "--no-base-toc"))
        result = self.run_lua("equivalence.lua", "Vanilla", "--types=Object", "--sample=20")
        self.assert_success(result)
        self.assertIn("0 divergences, self-proof ok", result.stdout)


class TestScopes(unittest.TestCase):
    def run_test(self, *args, root=ROOT):
        return subprocess.run([LUA, "test.lua", *args], cwd=root,
                              capture_output=True, text=True, timeout=15)

    def selected(self, *args):
        result = self.run_test(*args, "--list")
        self.assertEqual(result.returncode, 0, result.stderr)
        return set(result.stdout.splitlines())

    def test_scopes_cover_every_suite_without_cross_flavor_ownership(self):
        shared = self.selected("--shared")
        flavors = {flavor: self.selected("--flavor=" + flavor)
                   for flavor in ("Vanilla", "TBC", "Wrath", "Cata", "Mists")}
        forever = self.selected("--flavor=Forever")
        self.assertEqual(forever, {"artifact-toc", "artifact-types",
                                   "forever-delta-base-baked"})
        self.assertFalse(shared & forever)
        self.assertIn("forever-data", shared)
        self.assertIn("validator-diagnostics", shared)
        self.assertIn("native-toc", shared)
        self.assertEqual(self.selected(), shared.union(forever, *flavors.values()))
        for suites in flavors.values():
            self.assertFalse(shared & suites)
            self.assertTrue({"artifact-toc", "artifact-types"} <= suites)
        self.assertIn("personas", flavors["Vanilla"])
        self.assertNotIn("personas-titan", flavors["Vanilla"])
        self.assertIn("personas-titan", flavors["Wrath"])
        self.assertNotIn("personas", flavors["Wrath"])
        self.assertIn("sod-required-races-baked", flavors["Vanilla"])
        self.assertIn("titan-translations-baked", flavors["Wrath"])
        self.assertIn("extra-objective-translations-baked", flavors["Vanilla"])

    def test_invalid_arguments_fail_instead_of_passing_zero_checks(self):
        for args in (("typo",), ("--flavor=Unknown",), ("--flavor=",),
                     ("--shared", "--flavor=Wrath"), ("--shared", "cbor"),
                     ("cbor", "--shared"), ("--shared", "--shared")):
            with self.subTest(args=args):
                result = self.run_test(*args)
                self.assertEqual(result.returncode, 2, result.stdout + result.stderr)
                self.assertNotIn("[PASS]", result.stdout)

    def test_invalid_filters_fail_before_reading_or_writing_a_build(self):
        # The disposable checkout has no TOCs or data. An invalid selection must report
        # the offending option before it can touch output or skip the entire sweep.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.copy_harness(root)
            for script in ("generate.lua", "verify.lua", "equivalence.lua"):
                shutil.copyfile(ROOT / script, root / script)
                cases = [
                    (("--types=Quset",), "Quset"),
                    (("--types=Quest,Bad",), "Bad"),
                    (("--types=",), "--types"),
                    (("--types=Quest,,Npc",), "--types"),
                ]
                if script != "equivalence.lua":
                    cases.extend([
                        (("--fields=",), "--fields"),
                        (("--fields=name,subName", "--types=Quest"), "subName"),
                    ])
                if script != "generate.lua":
                    cases.extend([((f"--sample={size}",), "--sample")
                                  for size in ("", "abc", "0", "-1", "1.5")])
                for args, reason in cases:
                    with self.subTest(script=script, args=args):
                        result = subprocess.run([LUA, script, "Forever", *args], cwd=root,
                                                capture_output=True, text=True, timeout=15)
                        self.assertNotEqual(0, result.returncode, result.stdout)
                        self.assertIn(reason, result.stderr)
                        self.assertNotIn("[PASS]", result.stdout)

    def test_legacy_names_keep_split_assertions(self):
        self.assertEqual(self.selected("personas"), {"personas", "personas-titan"})
        self.assertEqual(self.selected("toc-budget"), {"toc-budget", "artifact-toc"})
        self.assertEqual(self.selected("lua-types"), {"lua-types", "artifact-types"})

    def copy_harness(self, root):
        """Copy artifact-scope dependencies, without shared-only validators or entity data."""
        for path in ("generator", "src", "emulator", "l10n/ExtraObjectives"):
            shutil.copytree(ROOT / path, root / path, ignore=shutil.ignore_patterns("baked"))
        for path in ("test.lua", "deprecations.lua", "tools/validation/test-files.lua",
                     "tools/validation/storage-fixture.lua",
                     "tools/validation/test-scopes-fixture.lua",
                     "tools/validation/forever-delta-base.test.lua"):
            target = root / path
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / path, target)

    def test_unselected_diagnostic_fixtures_are_not_startup_dependencies(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.copy_harness(root)
            self.assertFalse((root / "validators").exists())
            for args in (("--list",), ("--shared", "--list"),
                         ("--flavor=Forever", "--list"), ("base64",)):
                with self.subTest(args=args):
                    result = self.run_test(*args, root=root)
                    self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

            # Missing selected fixtures must fail, not silently remove diagnostics coverage.
            selected = self.run_test("validator-diagnostics", root=root)
            self.assertNotEqual(selected.returncode, 0)
            self.assertIn("validators/diagnostics.test.lua", selected.stderr)

    def test_forever_artifact_scope_runs_without_entity_payloads(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.copy_harness(root)
            # The flavor scope now includes readable entity witnesses, not just headers.
            fixture = subprocess.run(
                [LUA, "tools/validation/test-scopes-fixture.lua", str(root)], cwd=root,
                capture_output=True, text=True, timeout=15)
            self.assertEqual(fixture.returncode, 0, fixture.stdout + fixture.stderr)
            self.assertFalse((root / "data").exists())
            self.assertFalse((root / "validators").exists())
            result = self.run_test("--flavor=Forever", root=root)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn("[PASS] forever-delta-base-baked", result.stdout)
            self.assertIn("0 failed", result.stdout)
            self.assertNotIn("SKIP", result.stdout)

            # Even an English test machine must catch a missing non-client locale.
            french = root / "src/baked/Forever/frFR.lua"
            saved = french.read_bytes()
            french.unlink()
            result = self.run_test("--flavor=Forever", root=root)
            self.assertEqual(1, result.returncode)
            self.assertIn("frFR.lua", result.stderr)
            french.write_bytes(saved)

            # A present selector must not let a missing payload pass an artifact-only run.
            (root / "src/baked/Forever.lua").unlink()
            result = self.run_test("--flavor=Forever", root=root)
            self.assertEqual(1, result.returncode)
            self.assertIn("src/baked/Forever.lua", result.stderr)
            self.assertNotIn("[PASS]", result.stdout)

    def test_type_check_distinguishes_comments_from_conditional_file_entries(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.copy_harness(root)
            selector = root / "QuestieDB_Forever.toc"
            entry = "src\\types\\Quest.t.lua [AllowLoadTextLocale deDE]\n"
            selector.write_text("# " + entry)
            result = self.run_test("artifact-types", root=root)
            self.assertEqual(0, result.returncode, result.stdout + result.stderr)
            selector.write_text(entry)
            result = self.run_test("artifact-types", root=root)
            self.assertEqual(1, result.returncode, result.stdout + result.stderr)
            self.assertIn("src/types/Quest.t.lua", result.stdout)

    def test_missing_and_partial_artifacts_fail_before_running_suites(self):
        # Only the harness's startup dependencies are copied. No owned data or real TOCs
        # are needed, and the caller's generated artifacts are never renamed or removed.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.copy_harness(root)
            toc = root / "QuestieDB_TBC.toc"
            for content in (None, "## X-Flavor: Wrath\n",
                            "## X-Flavor: TBC\n",
                            "## X-Flavor: TBC\n## X-Mode: baked\n"):
                with self.subTest(content=content):
                    if content is not None:
                        toc.write_text(content)
                    result = self.run_test("--flavor=TBC", root=root)
                    self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
                    self.assertIn("Artifact preflight failed", result.stderr)
                    self.assertNotIn("[PASS]", result.stdout)


if __name__ == "__main__":
    unittest.main()
