#!/usr/bin/env bash
# Arch Linux installer: dependencies first, then the shared installer.
set -euo pipefail
ROOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"

if ! command -v pacman >/dev/null 2>&1; then
    echo "pacman not found; this is not Arch." >&2
    exit 1
fi

sudo pacman -S --needed --noconfirm \
    base-devel rust cargo pkgconf wayland wayland-protocols \
    rofi foot swaybg swaylock swayidle grim slurp wl-clipboard \
    wtype cliphist tesseract imagemagick wf-recorder playerctl \
    pamixer brightnessctl networkmanager bluez bluez-utils blueman \
    pavucontrol pipewire wireplumber jq ttf-iosevka-nerd noto-fonts

exec "$ROOT/install.sh" --no-deps "$@"
