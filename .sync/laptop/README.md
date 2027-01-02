# Laptop snapshot (katya)

Reference copies for merging into the desktop (cachybtw) by hand. Nothing here is read by any program.

- `settings.toml`: copy of `~/.local/state/noctalia/settings.toml`
- `packages.txt`: all explicitly installed packages (`pacman -Qqe`)
- `aur.txt`: the foreign/AUR ones among them (`pacman -Qqem`)
- `fn-keys.md`: keysyms the laptop's F1-F12 send with and without Fn

`REDACTED` replaces the home folder in paths: swap it for the desktop home folder.
The weather location was removed. Keep whatever the desktop has.
Wallpaper images are not in this repo; they travel through Google Drive.

## Laptop-only parts of settings.toml (don't copy as they are)

- `[accessibility] ui_scale`, `[bar.default] scale` / `thickness` / `padding`: sized for the laptop screen
- `[lockscreen_widgets]`: everything with `output = "eDP-1"` (1920x1200), including the clock and sticker widgets. Use the `DP-3` entries on the desktop
- `[wallpaper.monitors.eDP-1]`, and wallpaper / sticker paths if those images aren't on the desktop
- `battery` in `[bar.default] end`: no battery on the desktop
- `[calendar.account.personal_google]`: needs its own sign-in on the desktop
- `widget_3` (`profidev/hypr-screen-mirror`): for laptop presentations, currently disabled

## Bar and plugins

- Bar layout: `[bar.default]` plus the `[widget.*]` sections (names in the bar map to those)
- Plugins: `[plugins] enabled` and `[plugin_settings.*]`. Only the list is here; Noctalia has to download the plugins on the desktop

## Fine to share

Bar widget order, clock and date formats, night light, plugin list and plugin settings,
keyboard labels, launcher, panel glass, theme and templates.
