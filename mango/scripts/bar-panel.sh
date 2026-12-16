#!/usr/bin/env bash
# Super+Ctrl+1..4 — compact status panels in rofi.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

panel="${1:-1}"
case "$panel" in
    1)
        text="$(date '+%A %d %B %Y')"$'\n'"$(TZ=America/Chicago date '+%H:%M:%S %Z')"$'\n\n'
        text+="$(mango_state | head -c 1200)"
        ;;
    2)
        text="Network"$'\n'
        if have nmcli; then
            text+="$(nmcli -t -f DEVICE,TYPE,STATE,CONNECTION device status 2>/dev/null)"
        else
            text+="nmcli not installed"
        fi
        ;;
    3)
        text="Audio"$'\n'
        if have pamixer; then
            text+="volume: $(pamixer --get-volume)%  muted: $(pamixer --get-mute)"$'\n'
        fi
        if have pactl; then
            text+="$(pactl list short sinks 2>/dev/null)"
        fi
        ;;
    4)
        text="Battery"$'\n'
        if [ -d /sys/class/power_supply ]; then
            for bat in /sys/class/power_supply/BAT*; do
                [ -e "$bat" ] || continue
                text+="$(basename "$bat"): $(cat "$bat/capacity" 2>/dev/null)% $(cat "$bat/status" 2>/dev/null)"$'\n'
            done
        else
            text+="No battery"
        fi
        if have upower; then
            text+=$'\n'"$(upower -i "$(upower -e | grep -m1 battery)" 2>/dev/null | grep -E 'state|percentage|time to empty' || true)"
        fi
        ;;
esac
mango_message "$text"
