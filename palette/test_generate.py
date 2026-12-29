"""Exercise the build in a temporary checkout without touching live themes."""

import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from zipfile import ZipFile
from xml.etree import ElementTree


class ThemeBuild(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        shutil.copytree(Path(__file__).resolve().parent, self.root / "palette")
        self.source = self.root / "palette/aurora-night.json"
        self.build()

    def build(self, *args, expected=0):
        result = subprocess.run(
            [sys.executable, "palette/generate.py", *args],
            cwd=self.root, capture_output=True, text=True,
        )
        self.assertEqual(result.returncode, expected, result.stderr + result.stdout)
        return result.stdout

    def change_accent(self, value):
        colors = json.loads(self.source.read_text())
        colors["aurora"] = value
        self.source.write_text(json.dumps(colors))

    def test_accent_changes_every_format(self):
        self.change_accent("#abcdef")
        self.build()
        self.build("--check")
        chrome = json.loads((self.root / "chrome/themes/aurora-night-glass/manifest.json").read_text())
        self.assertEqual(chrome["theme"]["colors"]["ntp_link"], [171, 205, 239])
        codex = (self.root / "codex/themes/aurora-night.txt").read_text()
        self.assertTrue(codex.startswith("codex-theme-v1:"))
        self.assertEqual(json.loads(codex.split(":", 1)[1])["theme"]["accent"], "#abcdef")
        self.assertIn("#abcdef22", (self.root / "chrome/aurora-tab/style.css").read_text())
        vscode = json.loads((self.root / "vscode/themes/aurora-night-color-theme.json").read_text())
        self.assertEqual(vscode["colors"]["editorCursor.foreground"], "#ABCDEF")
        self.assertEqual(vscode["semanticTokenColors"]["function"], "#ABC4FF")
        ghostty = (self.root / "ghostty/themes/Aurora Night").read_text()
        self.assertIn("cursor-color = #ABCDEF", ghostty)
        fastfetch = json.loads((self.root / "ghostty/fastfetch/config.jsonc").read_text())
        self.assertEqual(fastfetch["display"]["color"]["keys"], "38;2;171;205;239")
        self.assertIn("$1", fastfetch["logo"]["source"])
        telegram = (self.root / "telegram/themes/aurora-night/aurora-night.palette").read_text()
        self.assertIn("vibrant = #ABCDEF:0.12", telegram)
        self.assertIn("basicAccent = #84ACD8", telegram)
        for file in ("palette/README.md", "palette/preview.svg"):
            self.assertIn("#ABCDEF", (self.root / file).read_text())

    def test_ghostty_ansi_preview(self):
        theme = (self.root / "ghostty/themes/Aurora Night").read_text()
        entries = [line.split("=")[1:] for line in theme.splitlines() if line.startswith("palette =")]
        self.assertEqual([int(slot) for slot, color in entries], list(range(16)))
        preview = ElementTree.parse(self.root / "ghostty/preview.svg")
        swatches = preview.findall(".//{*}rect[@rx='4']")
        self.assertEqual([rect.get("fill") for rect in swatches], [color for slot, color in entries])

    def test_vscode_python_syntax(self):
        theme = json.loads((self.root / "vscode/themes/aurora-night-color-theme.json").read_text())
        scopes = {scope: rule["settings"] for rule in theme["tokenColors"] for scope in rule["scope"]}
        semantic = theme["semanticTokenColors"]
        roles = {
            "keyword": "keyword",
            "source.python": "variable",
            "meta.function-call.generic.python": "method",
            "meta.attribute.python": "property",
            "variable.parameter.function-call.python": "parameter",
            "string": "string",
        }
        colors = set()
        for scope, token in roles.items():
            value = semantic[token]
            color = value if isinstance(value, str) else value["foreground"]
            self.assertEqual(scopes[scope]["foreground"], color)
            colors.add(color)
        self.assertEqual(len(colors), len(roles))
        self.assertEqual(scopes["variable.language.special.self.python"]["fontStyle"], "italic")

    def test_vscode_terminal_matches_ghostty(self):
        manifest = json.loads((Path(__file__).resolve().parents[1] / "vscode/package.json").read_text())
        path = manifest["contributes"]["themes"][0]["path"]
        theme = json.loads((self.root / "vscode" / path).read_text())
        ghostty = (self.root / "ghostty/themes/Aurora Night").read_text()
        expected = [line.split("=")[-1] for line in ghostty.splitlines() if line.startswith("palette =")]
        names = "Black Red Green Yellow Blue Magenta Cyan White".split()
        actual = [theme["colors"]["terminal.ansi" + prefix + name]
                  for prefix in ("", "Bright") for name in names]
        self.assertEqual(actual, expected)

    def test_vscode_package(self):
        repo = Path(__file__).resolve().parents[1]
        extension = self.root / "vscode"
        for name in ("package.json", "README.md", "package.py"):
            shutil.copyfile(repo / "vscode" / name, extension / name)
        shutil.copyfile(repo / "LICENSE", self.root / "LICENSE")
        subprocess.run([sys.executable, "vscode/package.py"], cwd=self.root, check=True,
                       capture_output=True)
        with ZipFile(extension / "aurora-night.vsix") as archive:
            self.assertIsNone(archive.testzip())
            ElementTree.fromstring(archive.read("[Content_Types].xml"))
            manifest = ElementTree.fromstring(archive.read("extension.vsixmanifest"))
            identity = manifest.find(".//{*}Identity")
            package = json.loads(archive.read("extension/package.json"))
            for key, field in (("Id", "name"), ("Publisher", "publisher"), ("Version", "version")):
                self.assertEqual(identity.get(key), package[field])
            defaults = package["contributes"]["configurationDefaults"]
            self.assertEqual(set(defaults), {"editor.fontFamily"})
            fonts = defaults["editor.fontFamily"].split(", ")
            self.assertEqual(fonts[:2], ["'JetBrainsMono Nerd Font'", "'JetBrains Mono'"])
            self.assertEqual(fonts[-1], "monospace")
            entry, = package["contributes"]["themes"]
            theme = Path(entry["path"])
            data = archive.read("extension/" + theme.as_posix())
            self.assertEqual(data, (extension / theme).read_bytes())
            self.assertEqual(json.loads(data)["name"], entry["label"])
            self.assertEqual(archive.read("extension/LICENSE.txt"), (repo / "LICENSE").read_bytes())

    def test_check_does_not_repair_files(self):
        preview = self.root / "palette/preview.svg"
        preview.unlink()
        css = self.root / "chrome/aurora-tab/style.css"
        css.write_text("stale")
        report = self.build("--check", expected=1)
        self.assertIn("preview.svg", report)
        self.assertIn("style.css", report)
        self.assertFalse(preview.exists())
        self.assertEqual(css.read_text(), "stale")
        self.build()
        self.build("--check")

    def test_invalid_color_stops_before_writing(self):
        self.change_accent("#123")
        preview = self.root / "palette/preview.svg"
        preview.write_text("unchanged")
        self.build(expected=2)
        self.assertEqual(preview.read_text(), "unchanged")


if __name__ == "__main__":
    unittest.main()
