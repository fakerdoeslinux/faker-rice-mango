#!/usr/bin/env bash
# Super+Ctrl+Alt+T/B/W — small rofi notices.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

what="${1:-time}"
case "$what" in
    time)
        mango_message "$(date '+%A %d %B %Y')"$'\n'"$(TZ=America/Chicago date '+%H:%M:%S %Z')"
        ;;
    battery)
        text=""
        for bat in /sys/class/power_supply/BAT*; do
            [ -e "$bat" ] || continue
            text+="$(basename "$bat"): $(cat "$bat/capacity" 2>/dev/null)% $(cat "$bat/status" 2>/dev/null)"$'\n'
        done
        mango_message "${text:-No battery found}"
        ;;
    weather)
        if have curl; then
            out=$(curl -fsS --max-time 8 'https://wttr.in/?format=3' 2>/dev/null || true)
            mango_message "${out:-Weather unavailable}"
        else
            mango_notify "Weather" "curl is not installed"
        fi
        ;;
    *)
        mango_message "$what"
        ;;
esac
