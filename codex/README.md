# Aurora Night for Codex

Aurora Night uses a softer blue-gray background than the midnight surfaces in [Aurora Night for Telegram](../telegram/). Frost text and ice-blue accents carry over from the [Chrome theme](../chrome/themes/aurora-night-glass/).

![Aurora Night with a haiku about the northern lights beside Python code in the editor](../assets/screenshots/aurora-codex-theme.png)

## Installation

1. Open **Settings → Appearance** in the Codex desktop app. Select **Dark** to see the theme right away.
2. Under **Dark theme**, click **Copy theme** and paste the result into a text file. Save it before copying anything else.
3. Open [aurora-night.txt](themes/aurora-night.txt) and copy the entire line, including `codex-theme-v1:`.
4. Return to **Dark theme**, click **Import**, paste the line and click **Import theme**.

## Color palette

| Setting | Color | Used for |
| --- | --- | --- |
| `surface` | `#101820` | Chat background |
| `ink` | `#C5D8E5` | Primary text |
| `accent` | `#8FBBD4` | Active controls |
| `diffAdded` | `#82B5A5` | Additions in code review |
| `diffRemoved` | `#D47777` | Deletions in code review |
| `skill` | `#A69BC4` | Skills |

## Typography

The interface uses the system font. Code uses JetBrainsMono Nerd Font when available, with system monospace fallbacks. Installing the font is optional.

Font sizes are separate [Appearance settings](https://learn.chatgpt.com/docs/reference/settings#appearance). Try 14 px for the interface and 13–14 px for code.

## Customization

- For a deeper background, change **Background** to `#080F16`. Set it back to `#101820` for the softer look. The theme sets **Contrast** to 60.
- Turn off **Translucent sidebar** for a solid panel. The effect can be subtle on dark wallpapers. The theme format has no controls for opacity or blur strength.
- The theme selects **Nord** for syntax highlighting. A diff inside a chat code block can use different colors from the review pane.

After making changes, use **Copy theme** to save your version in a separate file.

## Restore your previous theme

Under **Settings → Appearance → Dark theme**, choose **Import**, paste the line from your backup and click **Import theme**. If you changed font sizes, restore them separately.

## Compatibility

Designed for Codex on macOS with `codex-theme-v1` import support. The file contains a single theme string and requires no build step or extensions. Codex CLI uses a separate theme system.
