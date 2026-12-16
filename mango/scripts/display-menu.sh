#!/usr/bin/env bash
# Super+Ctrl+D — display configuration.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if have nwg-displays; then
    exec nwg-displays
elif have wdisplays; then
    exec wdisplays
elif have wlr-randr; then
    mango_message "$(wlr-randr 2>&1)"
else
    mango_notify "Display" "Install nwg-displays, wdisplays or wlr-randr"
fi
