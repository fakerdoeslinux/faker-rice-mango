#!/usr/bin/env bash
# Super+Ctrl+I — toggle swayidle (lock after 5 min, suspend after 15).
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

action="${1:-toggle}"
if pgrep -x swayidle >/dev/null 2>&1; then
    if [ "$action" = "toggle" ] || [ "$action" = "stop" ]; then
        pkill -x swayidle
        mango_notify "Idle" "Disabled"
        exit 0
    fi
fi
if [ "$action" = "stop" ]; then
    exit 0
fi

have swayidle || { mango_notify "Idle" "swayidle is not installed"; exit 1; }
lock='swaylock -f -c 000000'
swayidle -w \
    timeout 300 "$lock" \
    timeout 900 'systemctl suspend' \
    before-sleep "$lock" \
    >/dev/null 2>&1 &
mango_notify "Idle" "Enabled (lock 5m, suspend 15m)"
