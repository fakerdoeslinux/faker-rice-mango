#!/usr/bin/env bash
# Super+Ctrl+Delete / Super+Ctrl+Alt+Delete — laptop panel on/off and mirror.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have wlr-randr || { mango_notify "Display" "wlr-randr is not installed"; exit 1; }

mapfile -t outputs < <(wlr-randr 2>/dev/null | awk '/^[^[:space:]]/ { print $1 }')
[ "${#outputs[@]}" -gt 0 ] || { mango_notify "Display" "No outputs found"; exit 1; }

laptop=""
for out in "${outputs[@]}"; do
    case "$out" in
        eDP*|LVDS*) laptop="$out" ;;
    esac
done
[ -n "$laptop" ] || { mango_notify "Display" "No laptop panel found"; exit 1; }

external=""
for out in "${outputs[@]}"; do
    [ "$out" = "$laptop" ] || external="$out"
done

case "${1:-toggle}" in
    mirror)
        [ -n "$external" ] || { mango_notify "Display" "No external output"; exit 1; }
        wlr-randr --output "$laptop" --on --pos 0,0 --scale 1
        wlr-randr --output "$external" --on --pos 0,0 --scale 1
        mango_notify "Display" "Mirroring $external and $laptop"
        ;;
    toggle|*)
        if wlr-randr 2>/dev/null | awk -v want="$laptop" '
            /^[^[:space:]]/ { out = $1 }
            out == want && /Enabled: yes/ { found = 1 }
            END { exit !found }
        '; then
            wlr-randr --output "$laptop" --off
            mango_notify "Display" "$laptop off"
        else
            wlr-randr --output "$laptop" --on
            mango_notify "Display" "$laptop on"
        fi
        ;;
esac
