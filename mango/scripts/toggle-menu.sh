#!/usr/bin/env bash
# Super+Ctrl+O — a short menu of session toggles.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"
here="$(dirname "$(readlink -f "$0")")"

choice=$(printf '%s\n' \
    "Toggle bar" \
    "Toggle gaps" \
    "Toggle idle lock" \
    "Toggle full desktop" \
    "Toggle laptop display" \
    "Mirror displays" \
    "Cancel" | mango_menu "toggle") || exit 0

case "$choice" in
    "Toggle bar") "$here/bar-toggle.sh" ;;
    "Toggle gaps") mango_dispatch togglegaps ;;
    "Toggle idle lock") "$here/idle.sh" toggle ;;
    "Toggle full desktop") "$here/full-desktop.sh" ;;
    "Toggle laptop display") "$here/laptop-display.sh" toggle ;;
    "Mirror displays") "$here/laptop-display.sh" mirror ;;
esac
