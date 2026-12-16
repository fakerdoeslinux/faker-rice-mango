#!/usr/bin/env bash
# Ctrl+Alt+Del — close every managed window (with confirmation).
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

choice=$(printf '%s\n' "Close all windows" "Cancel" | mango_menu "close all") || exit 0
[ "$choice" = "Close all windows" ] || exit 0

if have mmsg && have jq; then
    mmsg get all-clients 2>/dev/null | jq -r '.[].id' | while read -r id; do
        mmsg dispatch "killclient" "client,$id" >/dev/null 2>&1 || true
    done
elif have mango-dispatch; then
    mango_notify "Close all" "Native close-all is not implemented; close windows individually"
else
    mango_notify "Close all" "No Mango IPC found"
fi
