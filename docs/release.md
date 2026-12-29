# Building Aurora v0.1.0

Run `python3 scripts/release.py` from the root of a Git checkout with Git and Python 3.9+. The builder checks generated files, runs tests and builds seven component ZIPs, the VSIX and SHA-256 checksums in `dist/v0.1.0/`. It reads working copies of tracked component files. Add new component files to Git before building. Only distribute files listed in `SHA256SUMS` and the checksum file itself.

Verify with `(cd dist/v0.1.0 && shasum -a 256 -c SHA256SUMS)`. Rebuild after changing any component. Compare the filenames with the [release notes](releases/v0.1.0.md).

## GitHub metadata

- **Description** — Dark themes for macOS, Ghostty, VS Code, Chrome, Telegram and Codex, built from one palette inspired by the northern lights.
- **Social preview** — [Sakura Mist · 1280 × 640 JPEG](../assets/brand/social-preview-sakura-mist.jpg), generated with AI.
- **Logo** — [Mount Fuji and the moon](../assets/brand/aurora.svg)
- **Topics** — `macos dark-theme colorscheme ghostty vscode-theme chrome-theme telegram-theme dotfiles fastfetch ascii-art wallpapers japanese codex`

## Before publication

- Check redistribution terms for any new artwork, including AI-generated assets.
- Review the [desktop screenshot](../assets/screenshots/aurora-desktop.png) for personal details, including the Fastfetch weather location. Check the package list and release notes.
- Check that the release tag matches the reviewed commit and verify each download URL once assets are available.

The local build leaves GitHub settings, tags and releases untouched.
