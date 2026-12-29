# Aurora Night for Visual Studio Code

A dark editor with blue function calls, lavender keywords, green strings and peach numbers. Python highlights `self` and named arguments in italic rose. TextMate rules cover syntax highlighting and semantic tokens refine it when a language server is available.

## Install

1. From the repository root, run `python3 vscode/package.py` to build the VSIX.
2. Open the Command Palette with **Cmd+Shift+P** on macOS or **Ctrl+Shift+P** on Windows and Linux.
3. Run **Extensions: Install from VSIX…** and select `vscode/aurora-night.vsix`.
4. Run **Preferences: Color Theme** and select **Aurora Night**.

To switch back, choose your previous color theme. To restore the previous font default too, disable or uninstall the extension.

## Typography

While enabled, the extension sets the default editor font for all color themes. It prefers JetBrainsMono Nerd Font, matching the [Ghostty preset](../ghostty/config.example), then JetBrains Mono, Menlo, Consolas and the system monospace font. Install either JetBrains family separately if needed.

On macOS with Homebrew, run `brew install --cask font-jetbrains-mono-nerd-font` and restart VS Code. If the editor still uses a fallback font, restart your Mac.

An explicit `editor.fontFamily` in your user or workspace settings takes precedence. The extension leaves font size and ligatures unchanged.

## Customize

Edit the [shared palette](../palette/aurora-night.json) or [VS Code template](../palette/templates/vscode.json.in) and run `python3 palette/generate.py`. Rebuild and reinstall the VSIX, then run **Developer: Reload Window**.
