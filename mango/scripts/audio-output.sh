#!/usr/bin/env bash
# Shift+Mute — choose the default audio sink.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have pactl || { mango_notify "Audio" "pactl (pipewire-pulse or pulseaudio) is not installed"; exit 1; }

mapfile -t sinks < <(pactl list short sinks 2>/dev/null | awk '{ print $2 }')
[ "${#sinks[@]}" -gt 0 ] || { mango_notify "Audio" "No audio sinks"; exit 1; }

choice=$(printf '%s\n' "${sinks[@]}" | mango_menu "audio output") || exit 0
[ -n "$choice" ] || exit 0
pactl set-default-sink "$choice" && pactl list short sink-inputs 2>/dev/null |
    awk '{ print $1 }' | while read -r input; do
        pactl move-sink-input "$input" "$choice" 2>/dev/null || true
    done
mango_notify "Audio" "Default sink: $choice"
