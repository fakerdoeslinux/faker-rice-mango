#!/usr/bin/env bash
# Super+Ctrl+H — hardware summary.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

text="CPU"$'\n'
text+="$(lscpu 2>/dev/null | grep -E 'Model name|^CPU\(s\)' | sed 's/^ *//')"$'\n\n'
text+="Memory"$'\n'
text+="$(free -h 2>/dev/null)"$'\n\n'
if have sensors; then
    text+="Sensors"$'\n'
    text+="$(sensors 2>/dev/null | head -n 20)"
fi
mango_message "$text"
