"""Build Aurora Night themes from the shared palette using only Python's standard library."""

import argparse
import json
import re
from pathlib import Path
from string import Template
from xml.etree import ElementTree

PALETTE = Path(__file__).resolve().parent
ROOT = PALETTE.parent
TEMPLATES = PALETTE / "templates"


def unique_keys(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"Duplicate key: {key}")
        result[key] = value
    return result


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique_keys)


def rgb(color):
    return list(bytes.fromhex(color[1:]))


def load_colors():
    base = read_json(PALETTE / "aurora-night.json")
    shades = read_json(PALETTE / "shades.json")
    if not isinstance(base, dict) or not isinstance(shades, dict):
        raise ValueError("Both palette files must contain JSON objects")
    colors = {}
    for name, value in base.items():
        if not isinstance(value, str) or not re.fullmatch(r"#[a-fA-F0-9]{6}", value):
            raise ValueError(f"Expected #RRGGBB for {name}, got {value!r}")
        colors[name] = value.upper()

    for name, recipe in shades.items():
        if (name in base or not isinstance(recipe, list) or len(recipe) != 4
                or not isinstance(recipe[0], str) or recipe[0] not in base
                or any(type(n) is not int for n in recipe[1:])):
            raise ValueError(f"Invalid shade {name}: {recipe!r}")
        source, *offsets = recipe
        channels = [max(0, min(255, c + delta)) for c, delta in zip(rgb(base[source]), offsets)]
        colors[name] = "#" + bytes(channels).hex().upper()
    return colors


def render(name, colors):
    template = (TEMPLATES / name).read_text(encoding="utf-8")
    return Template(template).substitute(colors)


def build():
    colors = load_colors()
    lower = {key: value.lower() for key, value in colors.items()}
    chrome = read_json(TEMPLATES / "chrome.json")
    chrome["theme"]["colors"] = {
        key: rgb(colors[name]) for key, name in chrome["theme"]["colors"].items()
    }
    codex = json.loads(render("codex.json.in", lower), object_pairs_hook=unique_keys)
    vscode = render("vscode.json.in", colors)
    json.loads(vscode, object_pairs_hook=unique_keys)
    ansi = {key: ";".join(map(str, rgb(value))) for key, value in colors.items()}
    fastfetch = render("fastfetch.jsonc.in", ansi)
    json.loads(fastfetch, object_pairs_hook=unique_keys)
    preview = render("preview.svg.in", colors)
    terminal = render("ghostty.svg.in", colors)
    ElementTree.fromstring(preview)
    ElementTree.fromstring(terminal)
    return {
        "chrome/themes/aurora-night-glass/manifest.json": json.dumps(chrome, indent=2, ensure_ascii=False),
        "chrome/aurora-tab/style.css": render("tab.css.in", lower),
        "codex/themes/aurora-night.txt": "codex-theme-v1:" + json.dumps(codex, separators=(",", ":")) + "\n",
        "vscode/themes/aurora-night-color-theme.json": vscode,
        "ghostty/fastfetch/config.jsonc": fastfetch,
        "ghostty/preview.svg": terminal,
        "ghostty/themes/Aurora Night": render("ghostty.in", colors),
        "telegram/themes/aurora-night/aurora-night.palette": render("telegram.palette.in", colors),
        "palette/preview.svg": preview,
        "palette/README.md": render("guide.md.in", colors),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Report stale files without writing")
    args = parser.parse_args()
    try:
        outputs = build()
    except (ValueError, KeyError, OSError, ElementTree.ParseError) as error:
        parser.error(f"Cannot build themes: {error}")

    changed = False
    for filename, content in outputs.items():
        path = ROOT / filename
        data = content.encode("utf-8")
        if path.exists() and path.read_bytes() == data:
            continue
        changed = True
        if args.check:
            print(f"Out of date: {filename}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
            print(f"Updated: {filename}")
    if not changed:
        print("All Aurora Night files are up to date.")
    return int(changed and args.check)


if __name__ == "__main__":
    raise SystemExit(main())
