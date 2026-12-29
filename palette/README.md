# Aurora Night palette

[![Aurora Night color swatches with names and hex values](preview.svg)](aurora-night.json)

[aurora-night.json](aurora-night.json) maps lowercase color names to six-digit sRGB hex values. Themes use these colors as a shared reference and can add shades or transparency for their own controls.

| Color | Hex | Suggested use |
| --- | --- | --- |
| Abyss | `#050A0F` | Deepest background and window frame |
| Night | `#080F16` | Main background |
| Midnight | `#101820` | Editor and content surfaces |
| Slate | `#142431` | Panels and toolbars |
| Storm | `#203747` | Borders and selection highlights |
| Mist | `#7B97A9` | Secondary text |
| Aurora | `#8FBBD4` | Primary accent |
| Ice | `#A4CFE6` | Icons |
| Snow | `#C5D8E5` | Body text |
| Frost | `#E0F2FC` | High-emphasis text |
| Pine | `#82B5A5` | Success and additions |
| Sakura | `#D47777` | Errors and deletions |
| Lavender | `#A69BC4` | Special accents such as Codex skills |

## Build all themes

Edit a color in [aurora-night.json](aurora-night.json), then run these commands from the repository root with Python 3.9 or later. No packages are required.

```sh
python3 palette/generate.py
python3 palette/generate.py --check
```

The first command writes changed files. The second reports missing or outdated files without writing and exits with status 1 if anything needs rebuilding. Commit the generated files together with the source changes.

| Source in [templates](templates/) | Generated file |
| --- | --- |
| `chrome.json` | [Chrome theme](../chrome/themes/aurora-night-glass/manifest.json) |
| `tab.css.in` | [Aurora Tab](../chrome/aurora-tab/style.css) |
| `codex.json.in` | [Codex import string](../codex/themes/aurora-night.txt) |
| `vscode.json.in` | [Visual Studio Code](../vscode/themes/aurora-night-color-theme.json) |
| `ghostty.svg.in` | [Ghostty preview](../ghostty/preview.svg) |
| `fastfetch.jsonc.in` | [Fastfetch for Ghostty](../ghostty/fastfetch/config.jsonc) |
| `ghostty.in` | [Ghostty theme](../ghostty/themes/Aurora%20Night) |
| `telegram.palette.in` | [Telegram for macOS](../telegram/themes/aurora-night/aurora-night.palette) |
| `preview.svg.in` | [Palette preview](preview.svg) |
| `guide.md.in` | This guide |

Edit the templates for app-specific changes. The Chrome template uses color names that become RGB arrays. Fastfetch uses semicolon-separated RGB channels for terminal colors. Other templates use placeholders such as `${aurora}` to insert hex values. CSS and Telegram opacity values stay in the templates.

[shades.json](shades.json) defines variants as `[base, red offset, green offset, blue offset]`. For example, Telegram's accent starts with Aurora and subtracts 39, 33 and 23 from its channels. Each channel stays within 0–255. Check contrast after large palette changes.

The generator leaves PNG artwork, screenshots and installed settings untouched. Reinstall the [VS Code](../vscode/) and [Ghostty](../ghostty/) themes after rebuilding it. Reload the unpacked Chrome items and reimport the [Codex](../codex/) and [Telegram](../telegram/) files to see changes.
