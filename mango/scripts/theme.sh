#!/usr/bin/env bash
# Super+Ctrl+T — the only theme is monochrome; this menu keeps it honest.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"
here="$(dirname "$(readlink -f "$0")")"

choice=$(printf '%s\n' \
    "Monochrome Mango (current)" \
    "Regenerate wallpaper (mono)" \
    "Regenerate wallpaper (rings)" \
    "Regenerate wallpaper (horizon)" \
    "Reload compositor config" \
    "Restart the bar" \
    "Cancel" | mango_menu "theme") || exit 0

case "$choice" in
    "Regenerate wallpaper (mono)") "$here/wallpaper.sh" generate mono ;;
    "Regenerate wallpaper (rings)") "$here/wallpaper.sh" generate rings ;;
    "Regenerate wallpaper (horizon)") "$here/wallpaper.sh" generate horizon ;;
    "Reload compositor config") mango_dispatch reload_config || mango_notify "Theme" "No running Mango instance" ;;
    "Restart the bar")
        pkill -x mango-bar 2>/dev/null || true
        sleep 0.2
        nohup mango-bar >/dev/null 2>&1 &
        mango_notify "Theme" "Bar restarted"
        ;;
    "Monochrome Mango (current)") mango_notify "Theme" "Already monochrome." ;;
esac
