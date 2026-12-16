#!/usr/bin/env bash
# Shift+Play — pick the active player when several are running.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have playerctl || { mango_notify "Media" "playerctl is not installed"; exit 1; }

mapfile -t players < <(playerctl -l 2>/dev/null)
if [ "${#players[@]}" -eq 0 ]; then
    mango_notify "Media" "No media player is running"
    exit 0
fi
if [ "${#players[@]}" -eq 1 ]; then
    playerctl --player="${players[0]}" play-pause
    exit 0
fi
choice=$(printf '%s\n' "${players[@]}" | mango_menu "media source") || exit 0
[ -n "$choice" ] && playerctl --player="$choice" play-pause
