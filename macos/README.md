# Aurora Night for macOS

![Aurora, Code, Documents, Downloads, Archive, Sakura, Desktop, Movies, Applications and Public folder icons](preview.png)

The preset uses fixed Dark Mode, the system blue accent and Aurora blue (`#8FBBD4`) for text selection. It installs the [13-color palette](colors/Aurora%20Night.clr) and [ten Finder icons](folders/) for the current account.

## Install

Use Terminal from the repository root with Xcode Command Line Tools installed. Run as your own user without sudo. Close System Settings first.

```sh
./macos/install.sh --dry-run
./macos/install.sh
```

The first command previews the changes. The second saves a backup and applies them. Sign out and back in to refresh the appearance. The four global preference keys are implementation details of macOS and may behave differently across releases. Preview and isolated tests were run on macOS 27.0.1.

If Aurora reports an existing backup, the preset is already installed. Keep the backup for restoration. Skip installation unless you intend to restore and reapply the preset.

## Use the assets

For an existing six-icon installation, run `./macos/install.sh --add-icons` to add Desktop, Movies, Applications and Public. This preserves the saved preferences and adds the four new files to the restore list. The icons are optional and can also be used directly from [folders](folders/).

- In an app with the standard Colors panel, choose Color Palettes and select **Aurora Night**. Reopen the app if necessary. The file lives in `~/Library/Colors/`.
- In Finder, press Shift-Command-G and enter `~/Library/Application Support/Aurora Night/Folders/`. Drag an ICNS file onto the small icon at the top of a folder’s Get Info window. Use a folder with the default icon to avoid replacing custom artwork. To clear it, select the small icon and press Delete.

## Aurora Ice pointer

Run `./macos/install.sh --cursor-only` to open Accessibility → Display and print the colors. This guided step works independently of the theme. Record any custom colors before changing them.

Under Pointer, open each color well and choose Color Sliders → RGB Sliders in sRGB. Enter **A4CFE6** for Pointer fill color (Ice) and **080F16** for Pointer outline color (Night). Leave size unchanged. If the palette is installed, you can select the named swatches instead.

Use Reset Colors for the standard black and white pointer, or reselect your previous colors. The installer and restore script leave pointer preferences alone.

## Optional finishing touches

These choices are manual and independent of the scripts.

- Set [Sakura Medium](../assets/wallpapers/aurora-sakura-446.png) as your wallpaper.
- In System Settings → Appearance, try a moderate Liquid Glass tint and a cool blue tint for icons and widgets. For the original colors of the custom artwork, use the default icon style.

## Restore

```sh
./macos/restore.sh
```

Sign out and back in. Restore returns settings that still match the preset to their previous values, including unset keys. It removes unchanged installed files and keeps edited files. Manually applied folder icons and other manual changes stay in place.

Keep `~/Library/Application Support/Aurora Night/restore.plist` until restoration succeeds. Installation stops if a backup or destination file exists. Restore before reinstalling.

## Development

On macOS, regenerate the palette, icons and preview from the repository root. The Swift generator reads [the shared palette](../palette/aurora-night.json) and checks the saved colors and icon decoding. Run it separately from the cross-platform theme generator.

```sh
swift macos/build.swift
swift macos/theme.swift test
```

Tests use temporary files and in-memory preferences. They cover preview, installation, collisions, restoration and subsequent edits.
