# Aurora Night for Ghostty

[![Terminal mockup with selected text, a block cursor and all 16 ANSI colors](preview.svg)](themes/Aurora%20Night)

The [theme](themes/Aurora%20Night) sets the foreground, background, selection, cursor colors and ANSI slots 0–15. The preview shows the colors on an opaque background. The top row shows normal colors and the bottom row shows their bright variants.

## Install

1. From the repository root, copy the theme into Ghostty’s themes directory.

   ```sh
   mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/themes"
   cp "ghostty/themes/Aurora Night" "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/themes/"
   ```

2. Back up your active config. In Ghostty, press **⌘,** on macOS to open settings. If you already maintain `~/.config/ghostty/config`, edit that file directly. Replace any previous `theme` setting with this line.

   ```ini
   theme = Aurora Night
   ```

3. Comment out any explicit `background`, `foreground`, `selection-background`, `selection-foreground`, `cursor-color`, `cursor-text` and `palette` entries you want the theme to control. Keep your other settings.
4. Save and press **⌘⇧,** on macOS to reload. Open a new window to check the result.

To restore your previous setup, restore the backed-up config and reload.

## Match the macOS setup

After installing the theme, copy the sections you want from [config.example](config.example) into your config. The example uses JetBrainsMono Nerd Font at 13 pt with thicker strokes, 16 px padding, a blinking block cursor, a transparent title bar, 78% background opacity and blur. You can also keep your existing font.

To install JetBrainsMono Nerd Font on macOS, run `brew install --cask font-jetbrains-mono-nerd-font` and reopen Ghostty. If `ghostty +list-fonts | grep -i jetbrains` still returns no matches, restart your Mac and check again.

The last section also maps left Option to Alt and copies selections to the system clipboard. Skip it to keep your current keyboard and clipboard behavior.

Validated with Ghostty 1.4.0 on macOS. To customize the generated colors, see the [palette build guide](../palette/#build-all-themes).

## Fastfetch

The optional [Fastfetch preset](fastfetch/config.jsonc) draws Mount Fuji beside your Mac’s system stats and the motto 平常心 — Heijōshin. It runs from your shell and works independently of the Ghostty theme.

### Try it on macOS

Install Fastfetch with `brew install fastfetch` if needed. The uptime and weather commands use Python 3. From the repository root, preview the preset and install it alongside your existing Fastfetch config.

```sh
fastfetch --config "$PWD/ghostty/fastfetch/config.jsonc"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch/aurora"
mkdir -p "$dest"
cp ghostty/fastfetch/{config.jsonc,weather.py} "$dest/"
```

To show it in new Ghostty sessions, add this block to `~/.zshrc`. If you already run `fastfetch` there, replace that invocation to avoid printing two greetings.

```zsh
if [[ $TERM_PROGRAM == ghostty ]] && command -v fastfetch >/dev/null; then
  fastfetch --config "${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch/aurora/config.jsonc"
fi
```

Remove the block or restore the original invocation to roll back. Tested with Fastfetch 2.73.1.

### Optional weather

Weather is off by default. To enable it, insert the following line inside the block immediately before the Fastfetch command. Replace the example coordinates for Tokyo with your latitude and longitude.

```zsh
export AURORA_COORDS="35.68,139.69"
```

The [weather helper](fastfetch/weather.py) sends those coordinates to [Open-Meteo](https://open-meteo.com/) and caches the result in `~/Library/Caches/aurora-fastfetch/`. The first run shows “Updating…” while the request runs in the background. Run the preset again to see the temperature in Celsius. After 15 minutes, the next launch refreshes the data. Readings up to two hours old appear with a “cached” label during refresh.
