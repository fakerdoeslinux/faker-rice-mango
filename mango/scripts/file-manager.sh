#!/usr/bin/env bash
# Super+Shift+F / Super+Shift+Alt+F — file manager.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if [ "${1:-}" = "--cwd" ]; then
    dir="${PWD:-$HOME}"
else
    dir="$HOME"
fi

if have yazi; then
    exec foot -d "$dir" -e yazi
elif have nautilus; then
    exec nautilus --new-window "$dir"
elif have thunar; then
    exec thunar "$dir"
elif have dolphin; then
    exec dolphin "$dir"
elif have nnn; then
    exec foot -d "$dir" -e nnn
else
    mango_notify "Files" "Install yazi, nautilus, thunar, dolphin or nnn"
fi
