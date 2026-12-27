# aurora
A minimalist collection of dark, glass-inspired themes and developer tools, inspired by Japanese aesthetics and the northern lights.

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

The theme and extension share the same Aurora Sakura background. Use either on its own or install both for a matching browser and new tab page.

- **[Aurora Night Glass](chrome/themes/aurora-night-glass/)** gives the window frame, tabs, and toolbar a frosted blue finish. Static textures create the glass effect.
- **[Aurora Tab](chrome/aurora-tab/)** replaces the new tab page with a 24-hour clock, Google search, five editable shortcuts, and a daily Japanese phrase. Open settings in the bottom-right corner to switch between English and Russian or pin 平常心 (Heijōshin).

### Installation

1. Clone this repository or download and extract the ZIP. Keep the files where you plan to use them.
2. Open `chrome://extensions/` and enable **Developer mode**.
3. Click **Load unpacked** and select the folder for the component you want.
   - Theme — `chrome/themes/aurora-night-glass/`
   - Extension — `chrome/aurora-tab/`
4. To install both, repeat step 3 with the other folder. Open a new tab to see the result.

Aurora Tab stores shortcuts and preferences locally. Loading it from a different folder can change its extension ID, so make a note of your settings before moving it. Search queries go to Google when you submit the form.
