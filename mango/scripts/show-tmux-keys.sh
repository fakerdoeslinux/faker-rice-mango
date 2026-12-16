#!/usr/bin/env bash
# Super+Alt+K — show tmux keys inside rofi (or a terminal).
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if have tmux; then
    mango_message "$(tmux list-keys 2>/dev/null | head -n 120)"
else
    mango_notify "tmux" "tmux is not installed"
fi
