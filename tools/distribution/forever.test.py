"""Real Forever Generation, stripping, and archive reads in a disposable fixture."""
import contextlib
import importlib.util
import io
from pathlib import Path
import shutil
import subprocess
import sys
import unittest
from unittest.mock import patch
import zipfile


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools/validation"))
from fixture import LuaFixture

SPEC = importlib.util.spec_from_file_location("bootstrap", ROOT / "tools/distribution/bootstrap.py")
bootstrap = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(bootstrap)


class ForeverDistributionTest(LuaFixture):
    def test_generated_forever_toc_loads_stripped_owned_providers(self):
        self.copy_inputs("Forever")
        (self.root / "icons").mkdir()
        shutil.copyfile(ROOT / "icons/QuestieTDB_64x64.png", self.root / "icons/QuestieTDB_64x64.png")
        for filename in ("LICENSE.md", "gpl-3.0.md"):
            shutil.copyfile(ROOT / filename, self.root / filename)
        for expansion in ("Classic", "TBC", "Wotlk", "Cata", "MoP"):
            shutil.copytree(ROOT / "data" / expansion, self.root / "data" / expansion)
        shutil.copytree(ROOT / "tools/distribution", self.root / "tools/distribution",
                        ignore=shutil.ignore_patterns("__pycache__"))
        self.write("QuestieDB.toc", "## Version: 1.2.3\n")
        self.assert_success(self.run_lua("generate.lua", "all", "--no-l10n", "--no-base-toc",
                                         "--types=Quest", "--fields=name", "--quiet"))
        # Ship one localized build alongside five English-only tracer builds.
        locales = self.run_lua("-e", 'print(table.concat(dofile("src/config.lua").locales, " "))')
        self.assert_success(locales)
        for locale in locales.stdout.split():
            self.write(f"l10n/Forever/lookupQuests/{locale}.lua",
                       f'QuestieLoader:ImportModule("l10n").questLookup["{locale}"] = function()\n'
                       f'return {{ [2] = {{ "Quest 2 in {locale}" }} }} end\n')
        primary = self.root / "QuestieDB_Forever.toc"
        generated = ["src/baked/Forever.lua", *(f"src/baked/Forever/{locale}.lua" for locale in locales.stdout.split())]
        generate = ("generate.lua", "Forever", "--no-base-toc", "--types=Quest", "--fields=name", "--quiet")
        self.assert_success(self.run_lua(*generate))
        expected = {path: (self.root / path).read_bytes() for path in [primary.name, *generated]}
        self.assert_success(self.run_lua(*generate))
        for path, content in expected.items():
            self.assertEqual(content, (self.root / path).read_bytes(), path)
        result = subprocess.run([sys.executable, "tools/distribution/package.py", "all"],
                                cwd=self.root, env=self.env, capture_output=True, text=True, timeout=120)
        self.assert_success(result)
        stage = self.temp / "staged addon"
        stage.mkdir()
        archive = next((self.root / ".out/dist").glob("QuestieDB-*-Forever.zip"))
        bootstrap.stage_archive(archive, stage)
        self.assertTrue((stage / primary.name).is_file())
        with zipfile.ZipFile(archive) as packaged:
            self.assertCountEqual(["QuestieDB/" + path for path in generated],
                                  [name for name in packaged.namelist()
                                   if name.startswith("QuestieDB/src/baked/") and not name.endswith("/")])
            for path, content in expected.items():
                self.assertEqual(content, packaged.read("QuestieDB/" + path), path)
            providers = [name for name in packaged.namelist()
                         if name.startswith("QuestieDB/src/corrections/Forever/") and name.endswith(".lua")]
            # Static-only providers are folded into Generation and omitted from Baked lists.
            self.assertEqual(9, len(providers))
            self.assertTrue(any("QuestieDB/support/Forever/" in name for name in packaged.namelist()))
            for name in providers:
                if name.endswith("foreverQuestDynamicTraces.lua"):
                    # Dynamic-only provider: it has no Static body to strip.
                    self.assertNotIn(b"Static body stripped at package time", packaged.read(name))
                    continue
                self.assertIn(b"Static body stripped at package time", packaged.read(name))
        # Exercise the real checksum/preflight/install path using only local release assets.
        addons = self.temp / "Interface" / "AddOns"
        addons.mkdir(parents=True)

        def download(url, destination):
            shutil.copyfile(self.root / ".out/dist" / url.rsplit("/", 1)[-1], destination)

        with patch.object(bootstrap, "download", side_effect=download), contextlib.redirect_stdout(io.StringIO()):
            installed = bootstrap.install(addons)
            # Replacing an existing install must clean up the TOC only once.
            self.assertEqual(installed, bootstrap.install(addons))
        for path, content in expected.items():
            self.assertEqual(content, (installed / path).read_bytes(), path)
        for locale in ("enUS", "deDE"):
            self.assert_success(self.run_lua("tools/distribution/fixtures/forever-read.lua",
                                             str(installed), primary.name, locale))

        # A combined stage can contain mutually exclusive providers sharing module names.
        # Each parity observation must still load a fresh sandbox for that file's flavor.
        both = self.temp / "combined corrections"
        for folder in ("Era", "Forever"):
            shutil.copytree(self.root / "src/corrections" / folder, both / "src/corrections" / folder)
        self.assert_success(self.run_lua("tools/distribution/strip-static.lua", str(both), "--quiet"))
        for folder in ("Era", "Forever"):
            self.assertTrue(any(b"Static body stripped at package time" in path.read_bytes()
                                for path in (both / "src/corrections" / folder).glob("*.lua")))


if __name__ == "__main__":
    unittest.main()
