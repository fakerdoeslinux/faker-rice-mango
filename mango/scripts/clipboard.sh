#!/usr/bin/env bash
# Super+Ctrl+V — cliphist-backed clipboard history.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have cliphist || { mango_notify "Clipboard" "cliphist is not installed"; exit 1; }
have wl-copy || { mango_notify "Clipboard" "wl-clipboard is not installed"; exit 1; }

entry=$(cliphist list 2>/dev/null | mango_menu "clipboard") || exit 0
[ -n "$entry" ] || exit 0
printf '%s' "$entry" | cliphist decode | wl-copy
mango_notify "Clipboard" "Pasted selection into clipboard"
