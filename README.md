# faker-rice-mango

My personal **MangoWM** Linux rice (configs + scripts + wallpapers).

> Inspired by the MangoWM/Wayland ricing community.

## What's included

- `mango/` — MangoWM config (`config.toml`, `bar.toml`), helper scripts, and a Mango-specific Rofi theme
- `waybar/` — Waybar config, style, and scripts
- `kitty/` — Kitty terminal config
- `rofi/` — Rofi themes/config
- `fastfetch/` — Fastfetch config
- `foot/` — Foot terminal colors
- `gtk-3.0/`, `gtk-4.0/` — GTK theme/settings
- `mangobar/` — Mangobar config (if you use it)
- `hypr/` — Hyprland-related configs (present on my system; optional)
- `wallpaper/` — Wallpapers I use

## Screenshots

<!-- Add screenshots here -->
<!-- ![desktop](screenshots/desktop.png) -->

## Programs / dependencies

These are the main pieces my setup uses (install what you need):

- **WM:** MangoWM (Wayland)
- **Terminal:** `kitty` (also includes `foot` config)
- **Launcher/menu:** `rofi` (config uses `~/.config/mango/rofi/mono.rasi`)
- **Bar:** `waybar` (and/or `mangobar` config included)
- **Wallpaper:** `swaybg` / `swww` (depending on your setup)
- **Fetch:** `fastfetch`
- **Audio:** `pamixer` (volume binds), PipeWire
- **Screenshots/clipboard etc.:** used by the Mango scripts (e.g. `grim`, `slurp`, `wl-copy`; check scripts for extras)
- **Shell (optional):** `fish` (my Kitty config expects it)

### Fonts

- **Iosevka Nerd Font** (recommended)

## Install / apply

> **Backup your current configs first.**

1. Clone the repo:
   ```sh
   git clone https://github.com/fakerdoeslinux/faker-rice-mango.git
   cd faker-rice-mango
   ```

2. Copy the configs you want into `~/.config/`:
   ```sh
   mkdir -p ~/.config
   cp -r mango waybar kitty rofi fastfetch foot gtk-3.0 gtk-4.0 ~/.config/
   ```

3. Copy wallpapers (optional):
   ```sh
   mkdir -p ~/.local/share/mango/wallpapers
   cp -r wallpaper/* ~/.local/share/mango/wallpapers/
   ```

4. Make scripts executable (if needed):
   ```sh
   chmod +x ~/.config/mango/scripts/*.sh
   chmod +x ~/.config/waybar/scripts/*.sh 2>/dev/null || true
   ```

## Notes

- **Monitor settings:** edit `mango/config.toml` to match your monitor name/resolution/refresh rate before using.
- **Paths/user-specific bits:** some scripts/configs may assume my setup; tweak as needed.
- **Waybar cat script (if used):** copy the font from `waybar/scripts/Waycat.ttf` to `~/.local/share/fonts`, run `fc-cache -f -v`, then restart Waybar.

## Keybind highlights (Mango)

A few from my Mango config (see `mango/config.toml` for the full list):

- `Super + Space` — app launcher (Rofi)
- `Super + Shift + Z` / `Super + Ctrl + Alt + C` — screenshot (region)
- `Super + Shift + /` — password manager menu (script)
- `Alt + [` / `Alt + ]` — volume down/up (pamixer)

## Credits

- MangoWM and the Linux ricing community for inspiration.
