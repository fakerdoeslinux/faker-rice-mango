#!/usr/bin/env bash
# Toggle the touchpad on/off (for laptops with a stray palm).
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if have hyprctl; then
    # Works when running inside Hyprland only; kept as a friendly fallback.
    mango_notify "Touchpad" "Use your compositor's input settings"
    exit 0
fi

if ! have libinput; then
    mango_notify "Touchpad" "libinput is not installed"
    exit 1
fi

state="$MANGO_STATE_DIR/touchpad"
mapfile -t devices < <(libinput list-devices 2>/dev/null |
    awk '/^Device:/ { name = substr($0, index($0, ":") + 2) } /Capabilities:.*pointer/ && /Touchpad|touchpad/ { print name }')
if [ "${#devices[@]}" -eq 0 ]; then
    # Fall back to an X input toggle for XWayland apps.
    if have xinput; then
        mapfile -t xdevices < <(xinput list --name-only 2>/dev/null | grep -i touchpad)
        if [ "${#xdevices[@]}" -gt 0 ]; then
            for dev in "${xdevices[@]}"; do
                if [ -f "$state" ]; then
                    xinput enable "$dev" 2>/dev/null || true
                else
                    xinput disable "$dev" 2>/dev/null || true
                fi
            done
            if [ -f "$state" ]; then rm -f "$state"; mango_notify "Touchpad" "Enabled"; else : > "$state"; mango_notify "Touchpad" "Disabled"; fi
            exit 0
        fi
    fi
    mango_notify "Touchpad" "No touchpad found"
    exit 1
fi

mango_notify "Touchpad" "Managed by the compositor on Wayland; use your input config"
