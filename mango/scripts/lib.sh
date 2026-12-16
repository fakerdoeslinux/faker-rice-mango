#!/usr/bin/env bash
# Shared helpers for the Monochrome Mango companion scripts.
# Everything here is deliberately small and dependency-tolerant: a missing
# optional tool produces a notification, not a broken keybinding.

set -uo pipefail

MANGO_CONFIG_DIR="${MANGO_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/mango}"
MANGO_DATA_DIR="${MANGO_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mango}"
MANGO_CACHE_DIR="${MANGO_CACHE_DIR:-${XDG_CACHE_HOME:-$HOME/.cache}/mango}"
MANGO_RASI="${MANGO_RASI:-$MANGO_CONFIG_DIR/rofi/mono.rasi}"
MANGO_STATE_DIR="$MANGO_CACHE_DIR/state"

mkdir -p "$MANGO_STATE_DIR" 2>/dev/null || true

have() { command -v "$1" >/dev/null 2>&1; }

mango_rofi() {
    if have rofi; then
        if [ -f "$MANGO_RASI" ]; then
            rofi -config "$MANGO_RASI" "$@"
        else
            rofi "$@"
        fi
    else
        return 127
    fi
}

mango_menu() {
    local prompt="${1:-mango}"
    shift || true
    mango_rofi -dmenu -i -no-custom -p "$prompt" "$@"
}

mango_message() {
    local text="$1"
    if have rofi; then
        mango_rofi -e "$text"
    else
        printf '%s\n' "$text"
    fi
}

mango_notify() {
    local title="${1:-mango}"
    local body="${2:-}"
    if have notify-send; then
        notify-send -a "Monochrome Mango" "$title" "$body"
    else
        printf '%s: %s\n' "$title" "$body" >&2
    fi
}

mango_dispatch() {
    local action="$1"
    if have mmsg; then
        mmsg dispatch "$action" >/dev/null 2>&1 && return 0
    fi
    if have mango-dispatch; then
        mango-dispatch "$action" >/dev/null 2>&1 && return 0
    fi
    return 1
}

mango_state() {
    if have mmsg; then
        mmsg get all-tags 2>/dev/null || true
    elif have mango-rs; then
        mango-rs state 2>/dev/null || true
    fi
}

first_output() {
    if have wlr-randr; then
        wlr-randr 2>/dev/null | awk '/^[^[:space:]]/ { print $1; exit }'
    fi
}

current_scale() {
    local output="$1"
    if have wlr-randr; then
        wlr-randr 2>/dev/null | awk -v want="$output" '
            /^[^[:space:]]/ { out = $1 }
            out == want && /Scale:/ { print $2; exit }
        '
    fi
}

scale_next() {
    local direction="$1"
    local output scale i n
    output="$(first_output)"
    [ -n "$output" ] || { mango_notify "Display" "wlr-randr not found"; return 1; }
    scale="$(current_scale "$output")"
    [ -n "$scale" ] || scale=1
    local scales=(1 1.25 1.5 1.75 2)
    local idx=0
    for i in "${!scales[@]}"; do
        if awk -v a="${scales[$i]}" -v b="$scale" 'BEGIN { exit !(a == b) }'; then
            idx=$i
            break
        fi
    done
    if [ "$direction" = next ]; then
        idx=$(( (idx + 1) % ${#scales[@]} ))
    elif [ "$direction" = prev ]; then
        idx=$(( (idx + ${#scales[@]} - 1) % ${#scales[@]} ))
    else
        idx=0
    fi
    wlr-randr --output "$output" --scale "${scales[$idx]}" >/dev/null 2>&1 || {
        mango_notify "Display" "Could not set scale on $output"
        return 1
    }
    mango_notify "Display" "$output scale ${scales[$idx]}"
}
