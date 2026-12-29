# Aurora Night for Visual Studio Code

A dark editor with blue function calls, lavender keywords, green strings and peach numbers. Python highlights `self` and named arguments in italic rose. TextMate rules cover syntax highlighting and semantic tokens refine it when a language server is available.

## Install

1. Use the VSIX from the [release assets](https://github.com/MikitaPetukhou/aurora/releases) or build it from the repository root with `python3 vscode/package.py`.
2. Open the Command Palette with **Cmd+Shift+P** on macOS or **Ctrl+Shift+P** on Windows and Linux.
3. Run **Extensions: Install from VSIX…** and select the downloaded VSIX or `vscode/aurora-night.vsix`.
4. Run **Preferences: Color Theme** and select **Aurora Night**.

To switch back, choose your previous color theme.

## Typography

Aurora Night keeps your editor font, size and ligatures unchanged. To match the preview, install JetBrainsMono Nerd Font and set **Editor: Font Family** to `'JetBrainsMono Nerd Font', 'JetBrains Mono', Menlo, Consolas, monospace` in VS Code settings.

On macOS with Homebrew, run `brew install --cask font-jetbrains-mono-nerd-font` and restart VS Code. If the editor still uses a fallback font, restart your Mac.

## Customize

Edit the [shared palette](https://github.com/MikitaPetukhou/aurora/blob/main/palette/aurora-night.json) or [VS Code template](https://github.com/MikitaPetukhou/aurora/blob/main/palette/templates/vscode.json.in) and run `python3 palette/generate.py`. Rebuild and reinstall the VSIX, then run **Developer: Reload Window**.
