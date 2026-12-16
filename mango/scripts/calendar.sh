#!/usr/bin/env bash
# Super+Shift+C / Super+Ctrl+Alt+D — a three-month calendar in rofi.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if have cal; then
    mango_message "$(cal -3 2>/dev/null || cal)"
elif have gcalcli; then
    mango_message "$(gcalcli agenda 2>/dev/null)"
else
    mango_notify "Calendar" "Install util-linux (cal) or gcalcli"
fi
