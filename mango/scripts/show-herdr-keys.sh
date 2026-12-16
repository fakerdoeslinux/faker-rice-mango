#!/usr/bin/env bash
# Super+Ctrl+K — show herdr keys if herdr is installed.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if have herdr; then
    out=$(herdr keys 2>/dev/null || herdr --help 2>&1 | head -n 80)
    mango_message "$out"
else
    mango_notify "herdr" "herdr is not installed; Super+Ctrl+Return launches it when present"
fi
