# Aurora Night for Telegram

![Aurora Night Glass mockup showing incoming messages, a reply and the chat list](assets/preview.png)

This preview uses a fictional conversation. The native Telegram for macOS app controls the layout and glass effects.

## Compatibility

Tested with Telegram for macOS 13.3.0 (build 283611) on macOS 27. The native Mac app uses `.palette` files. Telegram Desktop, iOS and Android use different theme formats.

## Installation

Download the [Aurora Night palette](themes/aurora-night/aurora-night.palette) using **Download raw file** on GitHub, or use the file from a local checkout. No extra software is required.

Telegram saves custom themes to its cloud. Changes to a shared theme also reach people who installed it. Create a separate theme for Aurora to keep your existing themes intact.

1. Open **Settings → Appearance** and enable **Bubble Mode**.
2. To keep a copy of your current palette, choose **⋯ → Export Theme**.
3. Choose **⋯ → New Theme**, name it **Aurora Night** and create it.
4. Right-click the new thumbnail in **Color Theme** and choose **Edit Theme**.
5. Choose **Update from File…** and select `aurora-night.palette`. If the editor offers **Create from File…** instead, use that option.
6. Check the preview and click **Save**.

## Wallpaper

**Aurora Night** uses a solid [Abyss](../palette/) background. For **Aurora Night Glass**, download [aurora-sakura-glass.png](assets/aurora-sakura-glass.png). Open **Settings → Appearance → Chat Wallpaper**, choose the PNG from disk and apply it with **Blur** off.

The portrait is already blurred. The extra space above and below it helps keep the face in view when Telegram crops the image to fill a wide window. The visible area changes with the window size.

## Customization

Edit a copy of the palette in a plain text editor. Keep the `.palette` extension and use six-digit hex colors. Repeat steps 4–6 to preview and save your changes.

| Setting | Controls |
| --- | --- |
| `accentSelect` | Selected chat background |
| `border` | Chat separators and other interface borders |
| `bubbleBackground_incoming` | Incoming message fill |
| `bubbleBackground_outgoing` | Outgoing message fill or a comma-separated gradient |
| `chatBackground` and `wallpaper` | Chat background and the default wallpaper in Bubble Mode |

Telegram keeps message bubbles opaque. With an image wallpaper, date labels can appear white even when the palette specifies a different date color.

## Restore the default theme

Open **Settings → Appearance** and select a built-in theme such as **Night Accent**. If the portrait remains, choose a default background under **Chat Wallpaper**. To reset all appearance settings, use **⋯ → Reset to Defaults**.
