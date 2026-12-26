"""Portable packaging tests, using only disposable tiny inputs.

Run: uv run tools/distribution/package.test.py
No generated checkout artifacts, Questie inputs, network, or installed addons are used.
"""

import contextlib
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest
import zipfile
from unittest.mock import patch

import bootstrap
import release_artifacts


ROOT = Path(__file__).resolve().parents[2]
FLAVORS = ("Vanilla", "TBC", "Wrath", "Cata", "Mists", "Forever")
MANAGER_FLAVORS = {
    "Vanilla": "classic",
    "TBC": "bcc",
    "Wrath": "wrath",
    "Cata": "cata",
    "Mists": "mists",
    "Forever": "forever",
}
TOC_INTERFACES = {
    "Vanilla": "11508, 11509",
    "TBC": "20506",
    "Wrath": "30405, 38000, 38001, 38002",
    "Cata": "40402",
    "Mists": "50503, 50504",
    "Forever": "16001",
}
CREDIT_FIXTURES = json.loads(
    (ROOT / "tools/distribution/fixtures/author-credits.json").read_text(encoding="utf-8")
)

SPEC = importlib.util.spec_from_file_location(
    "questiedb_package", ROOT / "tools/distribution/package.py"
)
packager = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = packager
SPEC.loader.exec_module(packager)

try:
    LUA = packager.find_lua()
except ValueError:
    LUA = None


class LuaSelectionTest(unittest.TestCase):
    def test_bundle_matches_platform_and_explicit_override_wins(self):
        with tempfile.TemporaryDirectory(prefix="package Lua ") as directory:
            root = Path(directory)
            cases = [
                ("win32", "AMD64", "", root / "tools/lua-binary/lua.exe"),
                ("win32", "x86", "", root / "lua5.1"),
                ("win32", "ARM64", "", root / "lua5.1"),
                ("linux", "x86_64", "", root / "tools/lua-binary/linux-x64/lua"),
                ("linux", "aarch64", "", root / "lua5.1"),
                ("darwin", "arm64", "", root / "lua5.1"),
                ("win32", "AMD64", "custom", root / "custom"),
                ("linux", "x86_64", "custom", root / "custom"),
            ]
            # Keep one mock per line; Python 3.8 requires continuations for this layout.
            # fmt: off
            for platform, machine, override, expected in cases:
                with self.subTest(platform=platform, machine=machine, override=override), \
                        patch.object(packager, "ROOT", root), \
                        patch.object(packager.sys, "platform", platform), \
                        patch.object(packager.platform, "machine", return_value=machine), \
                        patch.dict(os.environ, {"LUA": override}), \
                        patch.object(packager.shutil, "which", side_effect=lambda name: str(root / name)), \
                        patch.object(packager.subprocess, "run", return_value=subprocess.CompletedProcess(
                            [], 0, stdout="Lua 5.1", stderr="")) as run:
                    self.assertEqual(str(expected.resolve()), packager.find_lua())
                    self.assertEqual(str(expected), run.call_args.args[0][0])

            with patch.dict(os.environ, {"LUA": "missing-override"}), \
                    patch.object(packager.sys, "platform", "win32"), \
                    patch.object(packager.shutil, "which", return_value=None), \
                    self.assertRaisesRegex(ValueError, "Lua 5.1 is required"):
                packager.find_lua()
            # fmt: on


class CreditNameTest(unittest.TestCase):
    def test_corrupt_git_output_fails_without_echoing_private_data(self):
        sha = "a" * 40
        outputs = [
            f"Signature for private@example.invalid\n{sha}\0Alice\0[fix] Test\0\0",
            f"{sha}\0private@example.invalid\0[fix] Missing field\0",
            f"{sha}\0Alice\0[fix] Missing terminator\0private@example.invalid",
            f"{sha}\0Alice\0[fix] Extra field\0\0private@example.invalid\0",
        ]
        for output in outputs:
            with self.subTest(output=output), patch.object(
                packager.release_notes.subprocess,
                "run",
                side_effect=[
                    subprocess.CompletedProcess([], 0, stdout=b"false\n"),
                    subprocess.CompletedProcess([], 0, stdout=b""),
                    subprocess.CompletedProcess([], 0, stdout=output.encode("utf-8")),
                ],
            ):
                with self.assertRaisesRegex(ValueError, "Git changelog") as error:
                    packager.release_notes.changelog(
                        ROOT, "1.2.3", sha, "https://github.com/Questie/QuestieDB"
                    )
                self.assertNotIn("private@example.invalid", str(error.exception))

    def test_display_name_privacy_fixtures(self):
        for case in CREDIT_FIXTURES["names"]:
            with self.subTest(case=case["case"]):
                self.assertEqual(
                    case["public"], packager.release_notes.public_credit_name(case["name"])
                )

    def test_controls_are_rejected_at_every_position_not_trimmed(self):
        for code in [*range(32), *range(127, 160)]:
            for template in ("{}Alice", "Ali{}ce", "Alice{}"):
                with self.subTest(code=code, template=template):
                    self.assertIsNone(
                        packager.release_notes.public_credit_name(template.format(chr(code)))
                    )
        for name in ("", "   ", "[]", "---"):
            with self.subTest(name=name):
                self.assertIsNone(packager.release_notes.public_credit_name(name))


@unittest.skipUnless(shutil.which("git"), "Git is required for changelog fixtures")
class ChangelogTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix="questiedb changelog ")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.git("init", "--quiet")
        self.git("config", "user.name", "Release test")
        self.git("config", "user.email", "release@example.invalid")
        self.git("config", "commit.gpgsign", "false")
        self.git("config", "tag.gpgsign", "false")
        self.url = "https://github.com/Questie/QuestieDB"

    def git(self, *args, env=None):
        return subprocess.run(
            ["git", "-C", str(self.root), *args],
            check=True,
            env=env,
            capture_output=True,
            text=True,
            encoding="utf-8",
        ).stdout.strip()

    def commit(self, subject, author=None):
        env = (
            None
            if author is None
            else dict(
                os.environ, GIT_AUTHOR_NAME=author, GIT_AUTHOR_EMAIL="private@example.invalid"
            )
        )
        self.git(
            "-c", "core.hooksPath=", "commit", "--quiet", "--allow-empty", "-m", subject, env=env
        )
        return self.git("rev-parse", "HEAD")

    def changes(self, version="1.2.3-dev.abcdef0"):
        return packager.release_notes.changelog(
            self.root, version, self.git("rev-parse", "HEAD"), self.url
        )

    def notes(self, version="1.2.3-dev.abcdef0"):
        return self.changes(version).markdown

    def test_questie_prefixes_group_sort_and_preserve_authored_text(self):
        for subject in (
            "[fix] Zed",
            "[FEATURE] Added a feature",
            "[Fix] Alpha [fix] stays",
            "[quest] Quest change",
            "[db] Database change",
            "[locale]Translation change",
            "[fix]   ",
            "[other] Not included",
            "fix: Not included",
            "Some [fix] Not included",
            "Internal change\n\n[fix] Body is not a subject",
        ):
            self.commit(subject)
        notes = self.notes()
        headings = [
            "New features",
            "General fixes",
            "Quest fixes",
            "Database fixes",
            "Localization fixes",
        ]
        self.assertEqual(
            sorted(notes.index("### " + heading) for heading in headings),
            [notes.index("### " + heading) for heading in headings],
        )
        self.assertLess(notes.index("- Alpha [fix] stays"), notes.index("- Zed"))
        self.assertIn("- Translation change", notes)
        self.assertIn("- Added a feature", notes)
        self.assertNotIn("Not included", notes)
        self.assertNotIn("Body is not", notes)
        self.assertEqual(6, notes.count("\n- "))
        self.assertEqual(
            [
                {"category": "feature", "text": "Added a feature"},
                {"category": "fix", "text": "Alpha [fix] stays"},
                {"category": "fix", "text": "Zed"},
                {"category": "quest", "text": "Quest change"},
                {"category": "db", "text": "Database change"},
                {"category": "locale", "text": "Translation change"},
            ],
            [
                {"category": entry["category"], "text": entry["text"]}
                for entry in self.changes().entries
            ],
        )

    def test_identical_entries_keep_newest_commit_and_combine_credits(self):
        self.commit("[fix] Correct quest\n\nCo-authored-by: Dana <dana@example.invalid>", author="Alice")
        self.commit(
            "[fix] Correct quest\n\nCo-authored-by: Carol <carol@example.invalid>\n"
            "Co-authored-by: Dana <dana@example.invalid>", author="Bob",
        )
        newest = self.commit(
            "[fix] Correct quest\n\nCo-authored-by: alice <alice@example.invalid>", author="Carol",
        )
        changes = self.changes()
        self.assertEqual([{
            "category": "fix", "text": "Correct quest", "commit": newest,
            "author": "Carol", "coAuthors": ["alice", "Bob", "Dana"],
        }], changes.entries)
        self.assertEqual(1, changes.markdown.count("- Correct quest ("))
        for name in ("Carol", "alice", "Bob", "Dana"):
            self.assertIn(f"[{name}]({self.url}/commit/{newest})", changes.markdown)
        self.assertNotIn("example.invalid", changes.markdown + json.dumps(changes.entries))

    def test_deduplication_uses_exact_text_within_each_category(self):
        for subject in (
            "[fix] Correct quest", "[FIX]   Correct quest   ", "[db] Correct quest",
            "[fix] correct quest", "[fix] Correct  quest", "[fix] Correct quest.",
        ):
            self.commit(subject)
        self.assertEqual([
            ("fix", "Correct  quest"), ("fix", "Correct quest"),
            ("fix", "Correct quest."), ("fix", "correct quest"), ("db", "Correct quest"),
        ], [(entry["category"], entry["text"]) for entry in self.changes().entries])

    def test_author_and_coauthor_credits_use_trailers_not_committer_or_body(self):
        self.git("config", "user.name", "Committer")
        self.git(
            "-c",
            "core.hooksPath=",
            "commit",
            "--quiet",
            "--allow-empty",
            "--author",
            "Álice [DB] <alice@example.invalid>",
            "-m",
            "[fix] Authored fix\n\n"
            "Co-authored-by: Body Mention <body@example.invalid>\n"
            "This paragraph is not a trailer block.\n\n"
            "Co-authored-by: Bob <bob@example.invalid>\n"
            "co-authored-by: Chloé <chloe@example.invalid>\n"
            "Co-authored-by: Bob <another@example.invalid>\n"
            "Co-authored-by: Álice [DB] <alice@example.invalid>\n"
            "Co-authored-by: Broken <private@example.invalid> <other@example.invalid>\n"
            "Co-authored-by: Missing address",
        )
        authored = self.git("rev-parse", "HEAD")
        solo = self.commit("[fix] No trailers")
        changes = self.changes()
        self.assertEqual(
            [
                {
                    "category": "fix",
                    "text": "Authored fix",
                    "commit": authored,
                    "author": "Álice [DB]",
                    "coAuthors": ["Bob", "Chloé"],
                },
                {
                    "category": "fix",
                    "text": "No trailers",
                    "commit": solo,
                    "author": "Committer",
                    "coAuthors": [],
                },
            ],
            changes.entries,
        )
        url = f"{self.url}/commit/{authored}"
        self.assertIn(
            f"- Authored fix ([Álice \\[DB\\]]({url}), [Bob]({url}), [Chloé]({url}))",
            changes.markdown,
        )
        self.assertIn(f"- No trailers ([Committer]({self.url}/commit/{solo}))", changes.markdown)
        self.assertNotIn("@example.invalid", changes.markdown + json.dumps(changes.entries))
        self.assertNotIn("Body Mention", changes.markdown)
        self.assertNotIn("Missing address", changes.markdown)

    def test_display_names_survive_real_git_without_publishing_private_metadata(self):
        for index, case in enumerate(CREDIT_FIXTURES["names"]):
            self.commit(f"[fix] Primary {index}", author=case["name"])
            self.commit(
                f"[fix] Coauthor {index}\n\nCo-authored-by: {case['name']} <hidden@example.invalid>"
            )
        changes = self.changes()
        entries = {entry["text"]: entry for entry in changes.entries}
        self.assertEqual(2 * len(CREDIT_FIXTURES["names"]), len(entries))
        for index, case in enumerate(CREDIT_FIXTURES["names"]):
            with self.subTest(case=case["case"]):
                self.assertEqual(
                    case["public"] or "Contributor", entries[f"Primary {index}"]["author"]
                )
                self.assertEqual([], entries[f"Primary {index}"]["coAuthors"])
                self.assertEqual("Release test", entries[f"Coauthor {index}"]["author"])
                self.assertEqual(
                    [case["public"]] if case["public"] else [],
                    entries[f"Coauthor {index}"]["coAuthors"],
                )
        self.assertNotIn("example.invalid", changes.markdown + json.dumps(changes.entries))

    def test_malformed_folded_and_duplicate_trailers_use_real_git_parsing(self):
        for index, case in enumerate(CREDIT_FIXTURES["trailers"]):
            self.commit(f"[fix] Trailer {index}\n\n{case['text']}")
        changes = self.changes()
        entries = {entry["text"]: entry for entry in changes.entries}
        self.assertEqual(len(CREDIT_FIXTURES["trailers"]), len(entries))
        for index, case in enumerate(CREDIT_FIXTURES["trailers"]):
            with self.subTest(case=case["case"]):
                self.assertEqual(case["public"], entries[f"Trailer {index}"]["coAuthors"])
        self.assertNotIn("example.invalid", changes.markdown + json.dumps(changes.entries))

    def test_privacy_filters_credits_not_explicitly_authored_changelog_text(self):
        self.commit(
            "[fix] Document contact@example.invalid\n\n"
            "Private body: private@example.invalid\n\n"
            "Co-authored-by: private@example.invalid <hidden@example.invalid>",
            author="private@example.invalid",
        )
        changes = self.changes()
        self.assertEqual("Document contact@example.invalid", changes.entries[0]["text"])
        self.assertEqual("Contributor", changes.entries[0]["author"])
        self.assertEqual([], changes.entries[0]["coAuthors"])
        self.assertIn("contact@example.invalid", changes.markdown)
        for address in ("private@example.invalid", "hidden@example.invalid"):
            self.assertNotIn(address, changes.markdown + json.dumps(changes.entries))

    @unittest.skipUnless(
        shutil.which("ssh-keygen"), "ssh-keygen is required for the signed-commit fixture"
    )
    def test_signature_diagnostics_cannot_enter_commit_links_or_manifest(self):
        key = self.root / "signing-key"
        subprocess.run(
            ["ssh-keygen", "-q", "-t", "ed25519", "-N", "", "-C", "fixture", "-f", str(key)],
            check=True,
            capture_output=True,
        )
        signers = self.root / "allowed-signers"
        address = "signature-private@example.invalid"
        signers.write_text(address + " " + key.with_suffix(".pub").read_text(), encoding="utf-8")
        self.git("config", "gpg.format", "ssh")
        self.git("config", "user.signingkey", str(key))
        self.git("config", "gpg.ssh.allowedSignersFile", str(signers))
        self.git("config", "log.showSignature", "true")
        self.git(
            "-c",
            "core.hooksPath=",
            "commit",
            "--quiet",
            "--allow-empty",
            "-S",
            "-m",
            "[fix] Signed fix",
        )
        sha = self.git("rev-parse", "HEAD")
        self.assertIn(address, self.git("log", "-1", "--format=%H"))
        changes = self.changes()
        self.assertEqual(
            [
                {
                    "category": "fix",
                    "text": "Signed fix",
                    "commit": sha,
                    "author": "Release test",
                    "coAuthors": [],
                }
            ],
            changes.entries,
        )
        self.assertIn(f"[Release test]({self.url}/commit/{sha})", changes.markdown)
        self.assertNotIn(address, changes.markdown + json.dumps(changes.entries))

    def test_stable_boundary_preview_and_override_with_mixed_tags(self):
        old = self.commit("[fix] Old fix")
        self.git("tag", "v1.9.0")
        self.commit("[fix] Already released")
        self.git("tag", "-a", "v1.10.0", "-m", "Stable release")
        self.commit("[db] New data")
        for tag in ("preview", "build-123", "v2.0.0-beta", "v01.20.0"):
            self.git("tag", tag)
        self.commit("[fix] New fix")
        # The moving preview tag does not cut the upcoming release's changelog short.
        upcoming = self.notes("1.11.0")
        self.assertEqual(upcoming, self.notes("1.11.0-dev.abcdef0"))
        self.assertIn("- New data", upcoming)
        self.assertIn("- New fix", upcoming)
        self.git("tag", "v1.11.0")
        head = self.commit("[locale] New translation")
        # An unreachable higher version must not hide changes from this release line.
        self.git("checkout", "--detach", old)
        self.commit("[fix] Unrelated branch")
        self.git("tag", "v99.0.0")
        self.git("checkout", "--detach", head)

        stable = self.notes("1.11.0")
        self.assertIn("- New data", stable)
        self.assertIn("- New fix", stable)
        self.assertIn("- New translation", stable)
        self.assertIn(f"/compare/v1.10.0..{head}", stable)
        self.assertNotIn("Already released", stable)
        self.assertNotIn("Old fix", stable)
        self.assertNotIn("Unrelated branch", stable)

        preview = self.notes("1.11.0-dev.abcdef0")
        self.assertIn("- New translation", preview)
        self.assertIn(f"/compare/v1.11.0..{head}", preview)
        self.assertNotIn("- New fix", preview)
        self.assertNotIn("- New data", preview)

    def test_first_release_and_empty_selection_are_not_no_changes_claims(self):
        first = self.commit("[feature] First feature")
        self.git("tag", "preview")
        self.git("tag", "build-123")
        self.assertIn("- First feature", self.notes())
        self.assertIn(f"/commits/{first}", self.notes())
        self.git("tag", "v1.0.0")
        self.commit("Internal change")
        notes = self.notes()
        self.assertIn("No changelog entries were marked", notes)
        self.assertIn("/compare/v1.0.0..", notes)
        self.assertNotIn("###", notes)
        self.assertEqual([], self.changes().entries)

    def test_shallow_checkout_does_not_present_partial_history_as_complete(self):
        self.commit("[fix] Older change")
        self.git("tag", "v1.0.0")
        head = self.commit("[fix] New change")
        with tempfile.TemporaryDirectory(prefix="questiedb shallow ") as directory:
            clone = Path(directory) / "clone"
            subprocess.run(
                ["git", "clone", "--quiet", "--depth=1", self.root.as_uri(), str(clone)],
                check=True,
                capture_output=True,
            )
            changes = packager.release_notes.changelog(clone, "1.1.0", head, self.url)
        self.assertEqual([], changes.entries)
        notes = changes.markdown
        self.assertIn("shallow Git history", notes)
        self.assertIn(f"/commits/{head}", notes)
        self.assertNotIn("- New change", notes)


class PackageTest(unittest.TestCase):
    def setUp(self):
        if not LUA:
            self.skipTest("Lua 5.1 is required for the packaging fixture")
        self.temp = tempfile.TemporaryDirectory(prefix="questiedb package ")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.bin = self.root / "bin"
        self.bin.mkdir()

        # Python and Lua are explicit: no external ZIP, checksum, Git, or shell tools.
        (self.root / "tools/distribution").mkdir(parents=True)
        for filename in ("package.py", "release_notes.py", "baked_files.py", "check-build.lua"):
            shutil.copy(
                ROOT / "tools/distribution" / filename, self.root / "tools/distribution" / filename
            )

        # Minimal runtime payload, plus files that must not leak into the archives.
        for path in ("src/config.lua", "src/meta/codec.lua",
                     "generator/artifact.lua", "generator/lib.lua", "generator/toc.lua"):
            (self.root / path).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / path, self.root / path)
        self.write("src/read/baked.lua", "-- reader\n")
        self.write("src/types/Quest.t.lua", "---@meta _\n")
        self.write("src/types/General.t.lua", "---@meta _\n")
        self.write("src/types/consumer.test.lua", "-- not shipped\n")
        self.write("src/runtime.lua", "return 'shared runtime'\n")
        (self.root / "icons").mkdir()
        shutil.copyfile(
            ROOT / "icons/QuestieTDB_64x64.png", self.root / "icons/QuestieTDB_64x64.png"
        )
        self.write("icons/QuestieTDB.pdn", "unshipped artwork\n")
        self.write("LICENSE.md", "# Licensing\n")
        self.write("gpl-3.0.md", "# GNU GENERAL PUBLIC LICENSE\n")
        self.write("src/corrections/Era/fixes.lua", "return 'unstripped'\n")
        self.write("data/raw.lua", "-- source-only data\n")
        self.write("l10n/translation.lua", "-- source-only localization\n")
        self.write("QuestieDB.toc", "-- source-only TOC\n")
        self.write("tools/lua-binary/lua.exe", "contributor-only executable\n")
        self.write("tools/lua-binary/linux-x64/lua", "contributor-only executable\n")
        self.write("generate.cmd", "contributor-only launcher\n")

        # Only the stripper is substituted: the packager still invokes real Lua on staged
        # files. Production stripping has its own behavior-parity checks.
        shutil.copyfile(
            ROOT / "tools/distribution/fixtures/strip-static.lua",
            self.root / "tools/distribution/strip-static.lua",
        )

        self.locales = ("deDE", "esES", "esMX", "frFR", "koKR", "ptBR", "ruRU", "zhCN", "zhTW")
        for flavor in FLAVORS:
            for locale in self.locales:
                self.write(f"src/baked/{flavor}/{locale}.lua",
                           f"local _, db = ...\ndb.Meta.codec.attachLocale(db.bakedData, '{locale}', {{buildId='{flavor}-test'}})\n")
            self.write(f"src/baked/{flavor}.lua",
                       "local _, db = ...\n"
                       "local empty = {ids='ids',rows={},tables={}}\n"
                       f"db.bakedData = db.Meta.codec.newPayload(3, '{flavor}', true, '{flavor}-test', "
                       "{Quest=empty,Npc=empty,Item=empty,Object=empty})\n")
            self.write(f"support/{flavor}.lua", f"return '{flavor}'\n")
            self.write(
                f"QuestieDB_{flavor}.toc",
                "## Version: 1.2.3-dev.abcdef0\n## X-Contract-Version: 7\n"
                f"## Interface: {TOC_INTERFACES[flavor]}\n## X-Mode: baked\n## X-Flavor: {flavor}\n"
                f"## X-BUILD-ID: {flavor}-test\n"
                "## IconTexture: Interface\\AddOns\\QuestieDB\\icons\\QuestieTDB_64x64.png\n"
                "src\\config.lua\nsrc\\meta\\codec.lua\nsrc\\runtime.lua\nsrc\\corrections\\Era\\fixes.lua\n"
                f"support\\{flavor}.lua\nsrc\\baked\\{flavor}.lua\n"
                + "".join(f"src\\baked\\{flavor}\\{locale}.lua [AllowLoadTextLocale {locale}]\n"
                          for locale in self.locales)
                + "src\\read\\baked.lua\n",
            )

        self.env = dict(
            os.environ,
            PATH=str(self.bin),
            LUA=LUA,
            SOURCE_DATE_EPOCH="1700000000",
            QUESTIEDB_TEST_FAIL_STRIP="0",
        )
        self.env.pop("GITHUB_REPOSITORY", None)

    def write(self, relative, content):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(content.encode("utf-8"))

    def run_package(self, *flavors):
        command = [sys.executable, str(self.root / "tools/distribution/package.py"), *flavors]
        return subprocess.run(
            command, cwd=self.bin, env=self.env, capture_output=True, text=True, timeout=30
        )

    def preserve_previous_output(self):
        self.write(".out/dist/previous.zip", "previous package")
        self.write(".out/stage/previous.txt", "previous stage")

    def assert_previous_output(self):
        self.assertEqual("previous package", (self.root / ".out/dist/previous.zip").read_text())
        self.assertEqual("previous stage", (self.root / ".out/stage/previous.txt").read_text())

    def test_all_archives_preserve_union_types_stripping_and_manifest(self):
        result = self.run_package("all")
        self.assertEqual(0, result.returncode, result.stdout + result.stderr)
        dist = self.root / ".out/dist"
        document = json.loads((dist / "release.json").read_text())
        self.assertEqual({"releases", "questiedb"}, set(document))
        manifest = document["questiedb"]
        self.assertEqual(
            [entry["file"] for entry in manifest["artifacts"]],
            [entry["filename"] for entry in document["releases"]],
        )
        releases = {entry["filename"]: entry for entry in document["releases"]}
        self.assertEqual("https://github.com/Questie/QuestieDB", manifest["repository"])
        self.assertEqual("0" * 40, manifest["producerCommit"])
        self.assertEqual(7, manifest["contractVersion"])
        self.assertEqual(1, manifest["minSupportedContract"])
        self.assertEqual("1.2.3-dev.abcdef0", manifest["version"])
        self.assertEqual("2023-11-14T22:13:20Z", manifest["builtAt"])
        self.assertIs(manifest["nolib"], False)
        self.assertEqual([], manifest["changelog"])
        self.assertEqual("changelog", list(manifest)[-1])
        changelog = "# QuestieDB 1.2.3-dev.abcdef0\n\nChangelog unavailable: this package was built without Git history.\n"
        self.assertEqual([*FLAVORS, "All"], [entry["flavor"] for entry in manifest["artifacts"]])

        # Each flavor stands alone; the combined ZIP is exactly their union.
        union = set()
        for entry in manifest["artifacts"]:
            archive_path = dist / entry["file"]
            self.assertEqual(hashlib.sha256(archive_path.read_bytes()).hexdigest(), entry["sha256"])
            self.assertEqual(archive_path.stat().st_size, entry["bytes"])
            flavors = FLAVORS if entry["flavor"] == "All" else (entry["flavor"],)
            with zipfile.ZipFile(archive_path) as archive:
                self.assertIsNone(archive.testzip())
                names = {info.filename for info in archive.infolist() if not info.is_dir()}
                expected = {
                    "QuestieDB/src/config.lua",
                    "QuestieDB/src/runtime.lua",
                    "QuestieDB/src/meta/codec.lua",
                    "QuestieDB/src/read/baked.lua",
                    "QuestieDB/src/corrections/Era/fixes.lua",
                    "QuestieDB/Types/Quest.t.lua",
                    "QuestieDB/Types/General.t.lua",
                    "QuestieDB/icons/QuestieTDB_64x64.png",
                    "QuestieDB/CHANGELOG.md",
                    "QuestieDB/LICENSE.md",
                    "QuestieDB/gpl-3.0.md",
                }
                expected.update("QuestieDB/QuestieDB_%s.toc" % f for f in flavors)
                expected.update("QuestieDB/src/baked/%s.lua" % f for f in flavors)
                expected.update(f"QuestieDB/src/baked/{f}/{locale}.lua"
                                for f in flavors for locale in self.locales)
                if "Forever" in flavors:
                    primary = archive.read("QuestieDB/QuestieDB_Forever.toc")
                    self.assertEqual(primary, (self.root / "QuestieDB_Forever.toc").read_bytes())
                self.assertEqual(
                    sum(
                        info.file_size
                        for info in archive.infolist()
                        if info.filename.endswith(".toc") or info.filename.startswith("QuestieDB/src/baked/")
                    ),
                    entry["rawBytes"],
                )
                expected.update("QuestieDB/support/%s.lua" % f for f in flavors)
                self.assertEqual(expected, names)

                # Manager metadata must describe the TOCs actually inside this ZIP.
                metadata = []
                for flavor in flavors:
                    toc = archive.read(f"QuestieDB/QuestieDB_{flavor}.toc").decode("utf-8")
                    interfaces = next(
                        line.split(":", 1)[1]
                        for line in toc.splitlines()
                        if line.startswith("## Interface:")
                    )
                    metadata.extend(
                        {"flavor": MANAGER_FLAVORS[flavor], "interface": int(value)}
                        for value in interfaces.split(",")
                    )
                self.assertEqual(
                    {"filename": entry["file"], "nolib": False, "metadata": metadata},
                    releases[entry["file"]],
                )
                self.assertEqual(
                    (self.root / "src/config.lua").read_bytes(),
                    archive.read("QuestieDB/src/config.lua"),
                )
                self.assertEqual(
                    (self.root / "icons/QuestieTDB_64x64.png").read_bytes(),
                    archive.read("QuestieDB/icons/QuestieTDB_64x64.png"),
                )
                self.assertEqual(
                    b"return 'dynamic only'\n",
                    archive.read("QuestieDB/src/corrections/Era/fixes.lua"),
                )
                self.assertEqual(changelog, archive.read("QuestieDB/CHANGELOG.md").decode("utf-8"))
                for name in names:
                    self.assertEqual(zipfile.ZIP_DEFLATED, archive.getinfo(name).compress_type)
                if entry["flavor"] == "All":
                    self.assertEqual(union, names)
                else:
                    union.update(names)

        self.assertEqual(
            "return 'unstripped'\n", (self.root / "src/corrections/Era/fixes.lua").read_text()
        )
        self.assertFalse((self.root / ".out/stage").exists())

        # Preview warnings and download links describe the artifacts actually built.
        notes = (dist / "RELEASE_NOTES.md").read_text()
        self.assertTrue(
            notes.startswith("# Unstable Pre-Release Build (v1.2.3-dev.abcdef0)\n\n> [!WARNING]")
        )
        self.assertEqual(2, notes.count("> [!WARNING]"))
        self.assertIn(
            "**Looking for the Questie quest helper? "
            "[Download Questie here](https://github.com/Questie/Questie/releases/latest).**",
            notes,
        )
        self.assertIn(
            "QuestieDB is the standalone database used by Questie. "
            "It does not provide quest tracking or map markers on its own. "
            "Install it alongside Questie or another addon that uses its data.",
            notes,
        )
        self.assertLess(
            notes.index("Looking for the Questie quest helper?"), notes.index("## What's new")
        )
        self.assertIn("**Recommended: [QuestieDB-1.2.3-dev.abcdef0-all.zip]", notes)
        self.assertIn(
            "Includes all game flavors. Your client automatically loads the matching database.",
            notes,
        )
        self.assertIn("/releases/download/preview/QuestieDB-1.2.3-dev.abcdef0-all.zip", notes)
        self.assertIn("Interface/AddOns/QuestieDB/QuestieDB_<Flavor>.toc", notes)
        self.assertIn("src/baked/", notes)
        self.assertIn("GitHub's **Source code** archives are not the packaged addon", notes)
        self.assertIn(
            "The all-flavors ZIP works on every client. A single-flavor ZIP must match your game "
            "client; one for another flavor contains no TOC your client recognizes, so QuestieDB "
            "will not appear in the AddOns list.",
            notes,
        )
        self.assertIn("<summary>Build details and checksums</summary>", notes)
        self.assertIn("Producing commit: Unavailable", notes)
        self.assertIn("Supported API contracts: `1` to `7`", notes)
        self.assertIn("without Git history", notes)
        self.assertLess(notes.index("</details>"), notes.rindex("> [!WARNING]"))
        self.assertTrue(notes.rstrip().endswith("/releases/latest)."))

    @unittest.skipUnless(shutil.which("git"), "Git is required for changelog fixtures")
    def test_release_changelog_matches_manifest_notes_zips_and_bootstrap(self):
        def git(*args):
            return subprocess.run(
                ["git", "-C", str(self.root), *args],
                check=True,
                capture_output=True,
                text=True,
                encoding="utf-8",
            ).stdout.strip()

        # A prior release and hostile credits exercise selection and privacy end to end.
        git("init", "--quiet")
        git("config", "user.name", "Builder private@example.invalid")
        git("config", "user.email", "release@example.invalid")
        git("config", "commit.gpgsign", "false")
        git("config", "tag.gpgsign", "false")
        commits = []
        for subject in (
            "[fix] Previously released",
            "[db] Correct prerequisites",
            "[db] Correct prerequisites",
            "[locale] Corrigé\n\nCo-authored-by: Translator <translator@example.invalid>\n"
            "Co-authored-by: private&#64;example.invalid <hidden@example.invalid>",
        ):
            git("-c", "core.hooksPath=", "commit", "--quiet", "--allow-empty", "-m", subject)
            commits.append(git("rev-parse", "HEAD"))
            if subject == "[fix] Previously released":
                git("tag", "v1.2.2")

        self.env["PATH"] = os.environ["PATH"]
        self.env["GITHUB_REPOSITORY"] = "Example/Database/"
        result = self.run_package("all")
        self.assertEqual(0, result.returncode, result.stdout + result.stderr)
        dist = self.root / ".out/dist"
        manifest = json.loads((dist / "release.json").read_text(encoding="utf-8"))["questiedb"]
        self.assertEqual("https://github.com/Example/Database", manifest["repository"])
        self.assertEqual(commits[-1], manifest["producerCommit"])
        verified = release_artifacts.verify(dist, git("rev-parse", "HEAD"))
        self.assertEqual(
            [dist / artifact["file"] for artifact in manifest["artifacts"]],
            [archive.path for archive in verified.archives],
        )
        self.assertEqual(
            [
                {
                    "category": "db",
                    "text": "Correct prerequisites",
                    "commit": commits[2],
                    "author": "Contributor",
                    "coAuthors": [],
                },
                {
                    "category": "locale",
                    "text": "Corrigé",
                    "commit": commits[3],
                    "author": "Contributor",
                    "coAuthors": ["Translator"],
                },
            ],
            manifest["changelog"],
        )
        self.assertEqual("changelog", list(manifest)[-1])
        notes = (dist / "RELEASE_NOTES.md").read_text(encoding="utf-8")

        self.assertIn(
            f"Producing commit: [`{commits[-1][:7]}`]({manifest['repository']}/commit/{commits[-1]})",
            notes,
        )

        # Every ZIP, the manifest, and the release page must carry the same changes.
        changelogs = []
        for artifact in manifest["artifacts"]:
            with zipfile.ZipFile(dist / artifact["file"]) as archive:
                changelogs.append(archive.read("QuestieDB/CHANGELOG.md").decode("utf-8"))
        self.assertEqual(7, len(changelogs))
        self.assertEqual([changelogs[0]] * 7, changelogs)
        changelog = changelogs[0]
        self.assertTrue(changelog.startswith("# QuestieDB 1.2.3-dev.abcdef0\n\n"))
        self.assertIn(changelog.split("\n\n", 1)[1].rstrip(), notes)
        for entry in manifest["changelog"]:
            self.assertEqual(1, changelog.count("- " + entry["text"] + " ("))
            for name in [entry["author"], *entry["coAuthors"]]:
                self.assertIn(
                    f"[{name}]({manifest['repository']}/commit/{entry['commit']})",
                    changelog,
                )
        self.assertNotIn("example.invalid", changelog + notes + json.dumps(manifest))
        self.assertNotIn("Previously released", changelog)
        self.assertNotIn("Build details", changelog)

        # Consume the real packager output, not another independently authored ZIP fixture.
        addons = self.root / "AddOns"
        addons.mkdir()
        with patch.object(
            bootstrap,
            "download",
            side_effect=lambda url, destination: shutil.copyfile(
                dist / url.rsplit("/", 1)[-1], destination
            ),
        ), contextlib.redirect_stdout(io.StringIO()):
            installed = bootstrap.install(addons)
        self.assertEqual(changelog, (installed / "CHANGELOG.md").read_text(encoding="utf-8"))
        self.assertEqual(
            (self.root / "icons/QuestieTDB_64x64.png").read_bytes(),
            (installed / "icons/QuestieTDB_64x64.png").read_bytes(),
        )
        self.assertEqual(bootstrap.TOCS, {path.name for path in installed.glob("QuestieDB_*.toc")})

    def test_manifest_wrapper_preserves_additional_metadata_and_changelog_order(self):
        metadata = {
            "repository": "https://github.com/Example/Database",
            "producerCommit": "b" * 40,
            "version": "1.2.3",
            "contractVersion": 2,
            "minSupportedContract": 1,
            "builtAt": "2023-11-14T22:13:20Z",
            "nolib": False,
            "artifacts": [
                {
                    "flavor": "Vanilla",
                    "file": "custom-download.zip",
                    "sha256": "c" * 64,
                    "bytes": 123,
                    "rawBytes": 456,
                    "additionalArtifactField": [1, None],
                }
            ],
            "additionalProviderField": {"nested": [True, "retained", None]},
            "changelog": [
                {"category": "db", "text": "Preserve this entry", "customCredit": "kept"}
            ],
        }
        original = json.loads(json.dumps(metadata))
        source = packager.read_source(self.root, "Vanilla")
        document = packager.release_manifest(metadata, [source])
        self.assertEqual(original, metadata)
        self.assertEqual(original, document["questiedb"])
        self.assertEqual("changelog", list(document["questiedb"])[-1])
        self.assertEqual("custom-download.zip", document["releases"][0]["filename"])

    def test_single_flavor_package(self):
        toc = self.root / "QuestieDB_Vanilla.toc"
        toc.write_text(toc.read_text().replace(TOC_INTERFACES["Vanilla"], "11599, 11600"))
        result = self.run_package("Vanilla")
        self.assertEqual(0, result.returncode, result.stderr)
        self.assertEqual(
            ["QuestieDB-1.2.3-dev.abcdef0-Vanilla.zip"], [p.name for p in (self.root / ".out/dist").glob("*.zip")]
        )
        document = json.loads((self.root / ".out/dist/release.json").read_text())
        self.assertEqual(
            [
                {
                    "filename": "QuestieDB-1.2.3-dev.abcdef0-Vanilla.zip",
                    "nolib": False,
                    "metadata": [
                        {"flavor": "classic", "interface": 11599},
                        {"flavor": "classic", "interface": 11600},
                    ],
                },
            ],
            document["releases"],
        )
        notes = (self.root / ".out/dist/RELEASE_NOTES.md").read_text()
        self.assertIn("[QuestieDB-1.2.3-dev.abcdef0-Vanilla.zip]", notes)
        self.assertNotIn("QuestieDB-1.2.3-dev.abcdef0-all.zip", notes)
        self.assertNotIn("QuestieDB-1.2.3-dev.abcdef0-Mists.zip", notes)
        self.assertNotIn("The all-flavors ZIP works", notes)
        self.assertIn("A single-flavor ZIP must match your game client", notes)

    def test_forever_packages_forever_toc(self):
        result = self.run_package("Forever")
        self.assertEqual(0, result.returncode, result.stderr)
        self.assertEqual(
            ["QuestieDB-1.2.3-dev.abcdef0-Forever.zip"], [p.name for p in (self.root / ".out/dist").glob("*.zip")]
        )
        with zipfile.ZipFile(self.root / ".out/dist/QuestieDB-1.2.3-dev.abcdef0-Forever.zip") as archive:
            self.assertIn("QuestieDB/QuestieDB_Forever.toc", archive.namelist())
        document = json.loads((self.root / ".out/dist/release.json").read_text())
        self.assertEqual(
            [
                {
                    "filename": "QuestieDB-1.2.3-dev.abcdef0-Forever.zip",
                    "nolib": False,
                    "metadata": [{"flavor": "forever", "interface": 16001}],
                },
            ],
            document["releases"],
        )
        notes = (self.root / ".out/dist/RELEASE_NOTES.md").read_text()
        self.assertIn("[QuestieDB-1.2.3-dev.abcdef0-Forever.zip]", notes)

    def test_missing_forever_preserves_previous_output(self):
        self.preserve_previous_output()
        (self.root / "QuestieDB_Forever.toc").unlink()
        result = self.run_package("all")
        self.assertNotEqual(0, result.returncode)
        self.assert_previous_output()

    def test_missing_lua_preserves_previous_output(self):
        self.preserve_previous_output()
        self.env["LUA"] = str(self.root / "missing-lua")
        result = self.run_package("all")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("Lua 5.1 is required", result.stderr)
        self.assert_previous_output()

    def test_missing_requested_flavor_preserves_previous_output(self):
        self.preserve_previous_output()
        (self.root / "QuestieDB_Mists.toc").unlink()
        result = self.run_package("all")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("QuestieDB_Mists.toc is not generated", result.stderr)
        self.assert_previous_output()

    def test_rejects_cross_flavor_payload_before_replacing_output(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Forever.toc"
        toc.write_text(toc.read_text().replace(r"src\baked\Forever.lua", r"src\baked\Vanilla.lua"))
        result = self.run_package("all")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("invalid Forever payload entry", result.stderr)
        self.assert_previous_output()

    def test_locale_condition_must_match_its_language_file(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Forever.toc"
        toc.write_text(toc.read_text().replace("[AllowLoadTextLocale deDE]", "[AllowLoadTextLocale frFR]"))
        result = self.run_package("Forever")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("invalid Forever payload entry", result.stderr)
        self.assert_previous_output()

    def test_omitted_locale_line_cannot_ship_an_incomplete_build(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Vanilla.toc"
        toc.write_text(toc.read_text().replace("src\\baked\\Vanilla\\frFR.lua [AllowLoadTextLocale frFR]\n", ""))
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("frFR", result.stderr)
        self.assert_previous_output()

    def test_missing_codec_entry_preserves_previous_output(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Forever.toc"
        toc.write_text(toc.read_text().replace("src\\meta\\codec.lua\n", ""))
        result = self.run_package("Forever")
        self.assertNotEqual(0, result.returncode, result.stdout)
        self.assertIn("codec.lua", result.stderr)
        self.assert_previous_output()

    def test_foreign_locale_contents_preserve_previous_output(self):
        self.preserve_previous_output()
        source = self.root / "src/baked/Vanilla/deDE.lua"
        target = self.root / "src/baked/Forever/deDE.lua"
        shutil.copyfile(source, target)
        result = self.run_package("Forever")
        self.assertNotEqual(0, result.returncode, result.stdout)
        self.assertIn("deDE", result.stderr)
        self.assert_previous_output()

    def test_truncated_lua_payload_preserves_previous_output(self):
        self.preserve_previous_output()
        self.write("src/baked/Vanilla.lua", "local _, db = ...\ndb.bakedData = {\n")
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("Vanilla.lua", result.stderr)
        self.assert_previous_output()

    def test_metadata_budget_is_checked_before_packaging(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Vanilla.toc"
        with toc.open("a") as out:
            for index in range(64):
                out.write(f"## X-Extra-{index}: a\n")
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("64 variables", result.stderr)
        self.assert_previous_output()

    def test_missing_runtime_file_preserves_previous_output(self):
        self.preserve_previous_output()
        (self.root / "src/runtime.lua").unlink()
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("missing runtime file", result.stderr)
        self.assert_previous_output()

    def test_missing_icon_preserves_previous_output(self):
        self.preserve_previous_output()
        (self.root / "icons/QuestieTDB_64x64.png").unlink()
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("QuestieTDB_64x64.png", result.stderr)
        self.assert_previous_output()

    def test_icon_path_cannot_escape_addon(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Vanilla.toc"
        toc.write_text(toc.read_text().replace("icons\\QuestieTDB_64x64.png", "..\\outside.png"))
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("unsafe runtime path", result.stderr)
        self.assert_previous_output()

    def test_full_release_uses_baked_version_not_source_version(self):
        toc = self.root / "QuestieDB_Vanilla.toc"
        toc.write_text(toc.read_text().replace("1.2.3-dev.abcdef0", "1.2.3"))
        self.write("QuestieDB.toc", "## Version: 9.9.9\n")
        result = self.run_package("Vanilla")
        self.assertEqual(0, result.returncode, result.stderr)
        manifest = json.loads((self.root / ".out/dist/release.json").read_text())["questiedb"]
        self.assertEqual("1.2.3", manifest["version"])
        self.assertEqual("https://github.com/Questie/QuestieDB", manifest["repository"])
        self.assertEqual("0" * 40, manifest["producerCommit"])
        notes = (self.root / ".out/dist/RELEASE_NOTES.md").read_text()
        self.assertTrue(notes.startswith("# QuestieDB 1.2.3\n"))
        self.assertIn("/releases/download/v1.2.3/QuestieDB-1.2.3-Vanilla.zip", notes)
        self.assertNotIn("[!WARNING]", notes)
        self.assertNotIn("Unstable", notes)
        self.assertNotIn("9.9.9", notes)

    def test_manifest_tracks_supported_floor_from_runtime_configuration(self):
        path = self.root / "src/config.lua"
        path.write_text(
            path.read_text()
            .replace("config.minSupportedContract = 1", "config.minSupportedContract = 2")
            .replace("config.plannedMinSupportedContract = 1", "config.plannedMinSupportedContract = 2")
        )
        result = self.run_package("Vanilla")
        self.assertEqual(0, result.returncode, result.stderr)
        manifest = json.loads((self.root / ".out/dist/release.json").read_text())["questiedb"]
        self.assertEqual(2, manifest["minSupportedContract"])
        self.assertEqual(2, manifest["plannedMinSupportedContract"])
        self.assertEqual(7, manifest["contractVersion"])
        self.assertNotIn("Deprecated API contracts", (self.root / ".out/dist/RELEASE_NOTES.md").read_text())

    def test_planned_floor_is_announced_in_manifest_and_notes(self):
        path = self.root / "src/config.lua"
        path.write_text(
            path.read_text().replace(
                "config.plannedMinSupportedContract = 1", "config.plannedMinSupportedContract = 4"
            )
        )
        result = self.run_package("Vanilla")
        self.assertEqual(0, result.returncode, result.stderr)
        manifest = json.loads((self.root / ".out/dist/release.json").read_text())["questiedb"]
        self.assertEqual(1, manifest["minSupportedContract"])
        self.assertEqual(4, manifest["plannedMinSupportedContract"])
        self.assertIn(
            "- Deprecated API contracts: below `4`; an upcoming release stops supporting them",
            (self.root / ".out/dist/RELEASE_NOTES.md").read_text(),
        )

    def test_mixed_versions_preserve_previous_output(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Mists.toc"
        toc.write_text(toc.read_text().replace("1.2.3-dev.abcdef0", "1.2.4"))
        result = self.run_package("all")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("different addon versions", result.stderr)
        self.assert_previous_output()

    def test_toc_contract_must_match_shipped_runtime(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Vanilla.toc"
        toc.write_text(toc.read_text().replace("X-Contract-Version: 7", "X-Contract-Version: 5"))
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("differs from the packaged runtime", result.stderr)
        self.assert_previous_output()

    def test_missing_runtime_config_preserves_previous_output(self):
        self.preserve_previous_output()
        toc = self.root / "QuestieDB_Vanilla.toc"
        toc.write_text(toc.read_text().replace("src\\config.lua\n", ""))
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("must load src/config.lua", result.stderr)
        self.assert_previous_output()

    def test_invalid_or_duplicate_toc_metadata_preserves_previous_output(self):
        toc = self.root / "QuestieDB_Vanilla.toc"
        original = toc.read_text()
        for header in (
            "## Version: 01.2.3",
            "## Version:",
            "## Version: 1.2.3-dev.preview",
            "## Version: 1.2.3\n## version: 1.2.3",
            "## X-Contract-Version: 0",
            "## X-Contract-Version: 1.5",
            "## X-Contract-Version: 2\n## x-contract-version: 2",
            "## Interface:",
            "## Interface: 0",
            "## Interface: 11508, bad",
            "## Interface: 11508,",
            "## Interface: 11508\n## interface: 11509",
        ):
            with self.subTest(header=header):
                self.preserve_previous_output()
                lines = original.splitlines()
                key = header.split(":", 1)[0]
                toc.write_text(
                    "\n".join(header if line.startswith(key + ":") else line for line in lines)
                    + "\n"
                )
                result = self.run_package("Vanilla")
                self.assertNotEqual(0, result.returncode, result.stdout)
                self.assert_previous_output()

    def test_invalid_runtime_config_preserves_previous_output(self):
        # test.lua's contract-config suite covers every rejected value; packaging only has to
        # prove that a configuration that fails to load aborts before output is cleared.
        self.preserve_previous_output()
        path = self.root / "src/config.lua"
        path.write_text(
            path.read_text().replace(
                "config.minSupportedContract = 1", "config.minSupportedContract = 7"
            )
        )
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertIn("minSupportedContract", result.stderr)
        self.assert_previous_output()

    def test_stripping_failure_cannot_produce_a_manifest(self):
        self.env["QUESTIEDB_TEST_FAIL_STRIP"] = "1"
        result = self.run_package("Vanilla")
        self.assertNotEqual(0, result.returncode)
        self.assertFalse((self.root / ".out/dist/release.json").exists())


if __name__ == "__main__":
    unittest.main()
