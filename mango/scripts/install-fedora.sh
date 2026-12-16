#!/usr/bin/env bash
# Fedora installer: dependencies first, then the shared installer.
set -euo pipefail
ROOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"

if ! command -v dnf >/dev/null 2>&1; then
    echo "dnf not found; this is not Fedora." >&2
    exit 1
fi

# Some font packages have different names across Fedora releases. The
# installer warns rather than aborting if one is unavailable.
sudo dnf install -y \
    cargo rust pkgconf-pkg-config wayland-devel wayland-protocols-devel \
    rofi foot swaybg swaylock swayidle grim slurp wl-clipboard \
    wtype cliphist tesseract ImageMagick wf-recorder playerctl \
    pamixer brightnessctl NetworkManager bluez bluez-tools blueman \
    pavucontrol pipewire wireplumber jq rsms-inter-fonts || true

exec "$ROOT/install.sh" --no-deps "$@"
