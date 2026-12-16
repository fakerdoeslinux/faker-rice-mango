#!/usr/bin/env bash
# Super+Ctrl+Alt+F — focus mode: no bar, no gaps. Run again to restore.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"
here="$(dirname "$(readlink -f "$0")")"

state="$MANGO_STATE_DIR/full-desktop"
if [ -f "$state" ]; then
    rm -f "$state"
    if ! pgrep -x mango-bar >/dev/null 2>&1; then
        nohup mango-bar >/dev/null 2>&1 &
    fi
    mango_dispatch togglegaps >/dev/null 2>&1 || true
    mango_notify "Desktop" "Normal"
else
    : > "$state"
    pkill -x mango-bar 2>/dev/null || true
    mango_dispatch togglegaps >/dev/null 2>&1 || true
    mango_notify "Desktop" "Full desktop"
fi
