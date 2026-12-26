"""Local Generation/verification without Questie. Run: uv run tools/validation/localization-inputs.test.py."""
import json
import shutil
import unittest

from fixture import LuaFixture, ROOT


class LocalizationInputsTest(LuaFixture):
    def test_local_inputs_and_missing_input_protection(self):
        self.copy_inputs("TBC")
        trace = self.temp / "git-trace.json"
        self.env["GIT_TRACE2_EVENT"] = str(trace)
        source = self.write("QuestieDB.toc", "## Version: 1.2.3\n")
        locales = self.run_lua("-e", 'print(table.concat(dofile("src/config.lua").locales, " "))')
        self.assert_success(locales)
        lookup = "l10n/TBC/lookupQuests/"
        for locale in locales.stdout.split():
            self.write(lookup + locale + ".lua",
                       'QuestieLoader:ImportModule("l10n").questLookup["%s"] = function()\n' % locale +
                       'return { [2] = { "Owned translation", { "Owned objective" } } } end\n')
        override = self.write("l10n/lookupOverrides.lua",
                              'QuestieLoader:ImportModule("l10n").questLookupOverrides = function()\n'
                              'return { [2] = { "Owned override" } } end\n')
        generate = ("generate.lua", "TBC", "--types=Quest", "--quiet")
        verify = ("verify.lua", "TBC", "--types=Quest", "--quiet")
        self.assert_success(self.run_lua(*generate))
        baked = self.root / "QuestieDB_TBC.toc"
        source_bytes, baked_bytes = source.read_bytes(), baked.read_bytes()
        payload = self.root / "src/baked/TBC.lua"
        lua_bytes = payload.read_bytes()
        self.assertIn(b"src\\baked\\TBC.lua", baked_bytes)
        self.assertNotIn(b"## X-Quest-", baked_bytes)
        self.assertIn(b"src\\baked\\TBC\\deDE.lua [AllowLoadTextLocale deDE]", baked_bytes)
        self.assertIn(b"db.Meta.codec.newPayload(", lua_bytes)
        german = self.root / "src/baked/TBC/deDE.lua"
        german_bytes = german.read_bytes()
        self.assertIn(b"db.Meta.codec.attachLocale(db.bakedData, 'deDE'", german_bytes)
        self.assertEqual(sorted(locales.stdout.split()), sorted(p.stem for p in german.parent.glob("*.lua")))
        self.assert_success(self.run_lua(*verify))
        # Exercise the actual selection on a dataset much larger than the requested sample.
        sample = self.run_lua("verify.lua", "TBC", "--fields=name", "--types=Quest", "--sample=7")
        self.assert_success(sample)
        self.assertIn("[PASS] TBC: 7 entities, 7 fields,", sample.stdout)

        # A new field selection changes the entity file. A late write or replacement
        # failure must leave the entire previous generation selectable and byte-exact.
        files = [baked, payload, *german.parent.glob("*.lua")]
        previous = {path: path.read_bytes() for path in files}
        wrapper = str(ROOT / "tools/validation/publication-failure.lua")
        for failure in ("write", "read-only", "frFR.lua", baked.name):
            with self.subTest(failure=failure):
                result = self.run_lua(wrapper, failure, *generate[1:], "--fields=name", "--no-base-toc")
                self.assertNotEqual(0, result.returncode, result.stdout)
                self.assertIn("injected", result.stderr)
                self.assertFalse((self.root / ".out/generate-TBC").exists())
                for path, content in previous.items():
                    self.assertTrue(path.read_bytes() == content, f"failed generation changed {path.name}")

        # If even restoring the original fails, the client must see no selector.
        result = self.run_lua(wrapper, "rollback", *generate[1:], "--fields=name", "--no-base-toc")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("Rollback failed", result.stderr)
        self.assertFalse(baked.exists())
        stage = self.root / ".out/generate-TBC"
        self.assertEqual((stage / "previous" / baked.name).read_bytes(), baked_bytes)
        french = "src/baked/TBC/frFR.lua"
        self.assertEqual((stage / "previous" / french).read_bytes(), previous[self.root / french])
        # Do not let a retry overwrite the recovery copies.
        self.assertNotEqual(0, self.run_lua(*generate, "--fields=name", "--no-base-toc").returncode)
        self.assertEqual((stage / "previous" / baked.name).read_bytes(), baked_bytes)
        shutil.copytree(stage / "previous", self.root, dirs_exist_ok=True)
        shutil.rmtree(stage)

        # A missing requested flavor must fail even when another build exists.
        for command in ("verify.lua", "equivalence.lua"):
            result = self.run_lua(command, "Wrath", "TBC", "--types=Quest", "--quiet")
            self.assertNotEqual(0, result.returncode)
            self.assertIn("QuestieDB_Wrath.toc", result.stderr)
        # Real Git traces expose attempts to inspect/fetch external state without fake shell
        # executables. Only the producer commit lookup in this disposable root is permitted.
        calls = [json.loads(line)["argv"] for line in trace.read_text(encoding="utf-8").splitlines()
                 if json.loads(line).get("event") == "start"]
        self.assertTrue(calls, "Git tracing must observe the producer provenance lookup")
        for argv in calls:
            self.assertEqual(["rev-parse", "HEAD"], argv[1:])

        missing = self.root / (lookup + "deDE.lua")
        translation = missing.read_bytes()
        missing.unlink()
        result = self.run_lua(*generate)
        self.assertNotEqual(0, result.returncode)
        self.assertIn("deDE.lua", result.stderr)
        self.assertEqual(source_bytes, source.read_bytes())
        self.assertEqual(baked_bytes, baked.read_bytes())
        self.assertEqual(lua_bytes, payload.read_bytes())
        self.assertEqual(german_bytes, german.read_bytes())
        result = self.run_lua(*verify)
        self.assertNotEqual(0, result.returncode)
        self.assertIn("deDE.lua", result.stderr)
        missing.write_bytes(translation)

        overrides = override.read_bytes()
        override.unlink()
        result = self.run_lua(*generate)
        self.assertNotEqual(0, result.returncode)
        self.assertIn("lookupOverrides.lua", result.stderr)
        self.assertEqual(source_bytes, source.read_bytes())
        self.assertEqual(baked_bytes, baked.read_bytes())
        self.assertEqual(lua_bytes, payload.read_bytes())
        self.assertEqual(german_bytes, german.read_bytes())
        result = self.run_lua(*verify)
        self.assertNotEqual(0, result.returncode)
        self.assertIn("lookupOverrides.lua", result.stderr)
        override.write_bytes(overrides)

        # A missing extra objective translation fails before the artifact is opened.
        override.write_text('QuestieLoader:ImportModule("l10n").questLookupOverrides = function()\n'
                            'return { [2] = { "Owned override" } } end\n', encoding="utf-8")
        texts = self.root / "l10n" / "ExtraObjectives"
        for path in texts.iterdir():
            path.write_text("", encoding="utf-8")
        result = self.run_lua(*generate)
        self.assertNotEqual(0, result.returncode)
        self.assertIn("no translation entry", result.stderr)
        self.assertEqual(baked_bytes, baked.read_bytes())
        self.assertEqual(lua_bytes, payload.read_bytes())
        self.assertEqual(german_bytes, german.read_bytes())

        # Extra objective texts are required only by types that translate them.
        shutil.rmtree(self.root / "l10n" / "ExtraObjectives")
        for locale in locales.stdout.split():
            self.write("l10n/TBC/lookupNpcs/" + locale + ".lua",
                       'QuestieLoader:ImportModule("l10n").npcNameLookup["%s"] = function()\n' % locale +
                       'return {} end\n')
        self.assert_success(self.run_lua("generate.lua", "TBC", "--types=Npc", "--quiet"))
        result = self.run_lua("generate.lua", "TBC", "--types=Quest", "--quiet")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("ExtraObjectives", result.stderr)


if __name__ == "__main__":
    unittest.main()
