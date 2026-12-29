# ![Aurora — Dark themes for macOS](assets/brand/social-preview-sakura-mist.jpg)

One dark palette for your Mac, terminal, editor and browser. Pick the apps you use or [customize all the themes](palette/#build-all-themes) from a single JSON file.

**[Download individual themes](https://github.com/MikitaPetukhou/aurora/releases/latest)** · [Source ZIP](https://github.com/MikitaPetukhou/aurora/archive/refs/heads/main.zip) · [Gallery](#gallery) · [MIT license](LICENSE)

## Quick start

Each component works independently. Extract the ZIP and open its top-level folder, or install the VSIX directly in VS Code.

| Component | First step |
| --- | --- |
| [Ghostty & Fastfetch](ghostty/#install) | Copy the theme and set `theme = Aurora Night`. |
| [VS Code](vscode/#install) | Install the VSIX, then select **Aurora Night**. |
| [Codex](codex/#installation) | Import [the theme string](codex/themes/aurora-night.txt) in Appearance. |
| [Telegram for macOS](telegram/#installation) | Import [the palette](telegram/themes/aurora-night/aurora-night.palette) into a new theme. |
| [Chrome](#installation) | Load the theme, new tab extension or both in developer mode. |
| [macOS](macos/#install) | Preview the changes with `./macos/install.sh --dry-run`. |
| [Wallpapers](#aurora-sakura-wallpapers) | Choose a PNG and set it as your desktop background. |

## Gallery

![macOS desktop with Ghostty showing Mount Fuji in Fastfetch, VS Code, Aurora folder icons and the Sakura wallpaper](assets/screenshots/aurora-desktop.png)

<table>
  <tr>
    <td width="50%" align="center">
      <a href="assets/wallpapers/aurora-sakura-446.png"><img src="assets/wallpapers/aurora-sakura-446.png" alt="Aurora Sakura in Medium density, a blue ASCII portrait beside a cherry blossom branch" width="100%"></a><br>
      <a href="#aurora-sakura-wallpapers">Aurora Sakura · Wallpapers</a>
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/aurora-chrome-theme.png"><img src="assets/screenshots/aurora-chrome-theme.png" alt="Aurora Night Glass theme and Aurora Tab showing the clock, search bar, and shortcuts over the frosted Sakura background" width="100%"></a><br>
      <a href="#google-chrome">Night Glass &amp; Aurora Tab · Chrome</a>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <a href="telegram/assets/preview.png"><img src="telegram/assets/preview.png" alt="Aurora Night Glass mockup with a sample conversation over the softly blurred Sakura portrait" width="100%"></a><br>
      <a href="#telegram-for-macos">Aurora Night · Telegram for macOS</a>
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/aurora-codex-theme.png"><img src="assets/screenshots/aurora-codex-theme.png" alt="Aurora Night with a haiku about the northern lights beside Python code in the editor" width="100%"></a><br>
      <a href="#codex-for-macos">Aurora Night · Codex for macOS</a>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <a href="assets/screenshots/aurora-vscode-theme.png"><img src="assets/screenshots/aurora-vscode-theme.png" alt="Aurora Night in Visual Studio Code with the Explorer and Python syntax highlighting in generate.py" width="100%"></a><br>
      <a href="#visual-studio-code">Aurora Night · Visual Studio Code</a>
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/aurora-ghostty.png"><img src="assets/screenshots/aurora-ghostty.png" alt="Aurora Night in Ghostty with Fastfetch showing Mount Fuji, system stats, weather and the Heijōshin motto" width="100%"></a><br>
      <a href="#ghostty">Aurora Night · Ghostty &amp; Fastfetch</a>
    </td>
  </tr>
</table>

## Aurora Night palette

[![Aurora Night palette with 13 named colors and hex values](palette/preview.svg)](palette/)

[Color guide](palette/) · [JSON](palette/aurora-night.json) · [Build all themes](palette/#build-all-themes)

## Aurora Sakura wallpapers

The portrait comes in three ASCII densities. The preview shows Medium. Each PNG is 4910 × 3062 pixels.

| Wallpaper | Character grid | Look |
| --- | --- | --- |
| [Dense](assets/wallpapers/aurora-sakura-613.png) | 613 × 218 | Fine characters preserve individual strands of hair and subtle shading. |
| [Medium](assets/wallpapers/aurora-sakura-446.png) | 446 × 161 | Distinct characters balance the ASCII texture with facial detail. |
| [Coarse](assets/wallpapers/aurora-sakura-327.png) | 327 × 117 | Large characters give the portrait a bold terminal look. |

## macOS appearance

[![Ten Aurora Night folder icons](macos/preview.png)](macos/)

[Install or restore Aurora Night](macos/) for the current macOS account. The preset combines Dark Mode, a blue accent, Aurora text selection, 13 Color Picker swatches and ten optional Finder icons.

## Google Chrome

Use the theme and extension together or install either one on its own.

### [Aurora Night Glass](chrome/themes/aurora-night-glass/) · Chrome theme

The theme pairs midnight blue tabs and ice-blue icons with a softly blurred Aurora Sakura portrait on the new tab page. Fine, static textures give the window frame and toolbar a frosted glass finish.

### [Aurora Tab](chrome/aurora-tab/) · New tab extension

A 24-hour clock and the local date sit above Google Search and up to five custom shortcuts. Each day brings a Japanese phrase with an English or Russian translation.

Open settings in the bottom-right corner to edit or hide shortcuts, switch languages, or pin Aurora’s motto in place of the daily phrase.

> 平常心 · Heijōshin<br>
> Stay calm, whatever the circumstances.

### Installation

1. Clone this repository or download and extract the ZIP. Keep the files where you plan to use them.
2. Open `chrome://extensions/` and enable **Developer mode**.
3. Click **Load unpacked** and select the folder for the component you want.
   - Theme — `chrome/themes/aurora-night-glass/`
   - Extension — `chrome/aurora-tab/`
4. To install both, repeat step 3 with the other folder. Open a new tab to see the result.

Aurora Tab stores shortcuts and preferences locally. Loading it from a different folder can change its extension ID, so make a note of your settings before moving it. Search queries go to Google when you submit the form.

## Telegram for macOS

### [Aurora Night](telegram/) · Telegram theme

Aurora Night pairs a midnight background with muted blue message bubbles and ice-blue icons. Keep the solid background or add the [Sakura Glass wallpaper](telegram/assets/aurora-sakura-glass.png) for the look shown above. Both use the same [color palette](telegram/themes/aurora-night/aurora-night.palette).

Tested in the native Telegram for macOS app, version 13.3.0. [Installation and customization guide](telegram/README.md)

## Codex for macOS

### [Aurora Night](codex/) · Codex desktop theme

Aurora Night pairs a blue-gray background with frosted text, ice-blue accents and muted green and red diff markers.

In **Settings → Appearance → Dark theme**, use **Copy theme** to save your current theme somewhere safe. Copy the full line from [aurora-night.txt](codex/themes/aurora-night.txt), choose **Import**, paste the line and click **Import theme**.

[Typography, customization and restore instructions](codex/README.md)

## Visual Studio Code

[Aurora Night](vscode/) pairs a blue-black editor with lavender keywords, ice-blue functions and pine-green strings. The integrated terminal shares all 16 ANSI colors with Ghostty.

The theme keeps your font settings. [JetBrainsMono Nerd Font](vscode/#typography) is optional.

[Install the extension](vscode/#install)

## Ghostty

### [Aurora Night](ghostty/) · Terminal theme

Snow text, an ice-blue block cursor and 16 ANSI colors on a deep blue-black background. The optional [macOS example](ghostty/config.example) adds JetBrainsMono Nerd Font, 78% opacity and background blur.

[Install the theme or migrate an existing config](ghostty/README.md)

### [Fastfetch](ghostty/#fastfetch) · Shell greeting

Mount Fuji appears beside uptime, memory, free disk space, battery status and Aurora’s motto in Japanese and English. Optional weather comes from Open-Meteo.

## Artwork

The project author generated the original Sakura portrait with AI. The ASCII wallpapers and frosted backgrounds are based on that portrait.
