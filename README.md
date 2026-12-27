# aurora
A minimalist collection of dark, glass-inspired themes and developer tools, inspired by Japanese aesthetics and the northern lights.

## Supported platforms and components

- [Desktop wallpapers](#aurora-sakura-wallpapers) — Aurora Sakura in three ASCII densities
- [Google Chrome](#google-chrome) — Aurora Night Glass theme and Aurora Tab extension
- [Telegram for macOS](#telegram-for-macos) — Aurora Night theme with optional Sakura Glass wallpaper

## Aurora Sakura wallpapers

![Aurora Sakura in Medium density, a blue ASCII portrait beside a cherry blossom branch](assets/wallpapers/aurora-sakura-446.png)

The portrait comes in three ASCII densities. The preview shows Medium. Each PNG is 4910 × 3062 pixels.

| Wallpaper | Character grid | Look |
| --- | --- | --- |
| [Dense](assets/wallpapers/aurora-sakura-613.png) | 613 × 218 | Fine characters preserve individual strands of hair and subtle shading. |
| [Medium](assets/wallpapers/aurora-sakura-446.png) | 446 × 161 | Distinct characters balance the ASCII texture with facial detail. |
| [Coarse](assets/wallpapers/aurora-sakura-327.png) | 327 × 117 | Large characters give the portrait a bold terminal look. |

## Google Chrome

![Aurora Night Glass theme and Aurora Tab showing the clock, search bar, and shortcuts over the frosted Sakura background](assets/screenshots/aurora-chrome-theme.png)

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

![Aurora Night Glass mockup with a sample conversation over the softly blurred Sakura portrait](telegram/assets/preview.png)

### [Aurora Night](telegram/) · Telegram theme

Aurora Night pairs a midnight background with muted blue message bubbles and ice-blue icons. Keep the solid background or add the [Sakura Glass wallpaper](telegram/assets/aurora-sakura-glass.png) for the look shown above. Both use the same [color palette](telegram/themes/aurora-night/aurora-night.palette).

Tested in the native Telegram for macOS app, version 13.3.0. [Installation and customization guide](telegram/README.md)
