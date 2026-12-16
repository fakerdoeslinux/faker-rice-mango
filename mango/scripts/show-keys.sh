#!/usr/bin/env bash
# Super+K — the full Omarchy hotkey reference in rofi.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have mango-keys || { mango_notify "Hotkeys" "mango-keys is not installed"; exit 1; }
mango-keys --rofi | mango_rofi -dmenu -i -no-custom -p "keys" >/dev/null || true
