#!/usr/bin/env bash
# Super+Escape / power key: a sharp rofi system menu.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

choice=$(printf '%s\n' \
    "Lock" \
    "Log out" \
    "Suspend" \
    "Reboot" \
    "Shut down" \
    "Cancel" | mango_menu "system") || exit 0

case "$choice" in
    Lock)
        if have swaylock; then swaylock -f -c 000000; else mango_notify "Lock" "swaylock is not installed"; fi
        ;;
    "Log out")
        mango_dispatch quit || mango_notify "Session" "No running Mango instance found"
        ;;
    Suspend)
        systemctl suspend
        ;;
    Reboot)
        systemctl reboot
        ;;
    "Shut down")
        systemctl poweroff
        ;;
esac
