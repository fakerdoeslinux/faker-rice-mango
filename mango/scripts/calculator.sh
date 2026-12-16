#!/usr/bin/env bash
# Super+Shift+Q — a one-line calculator that copies its result.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

expr=$(mango_rofi -dmenu -p "calc" -l 0) || exit 0
[ -n "$expr" ] || exit 0

if have qalc; then
    result=$(qalc -t -- "$expr" 2>/dev/null | tail -n1)
elif have bc; then
    result=$(printf 'scale=6; %s\n' "$expr" | bc -l 2>/dev/null)
elif have python3; then
    result=$(python3 -c 'import math,sys; print(eval(sys.argv[1], {"__builtins__": {}}, vars(math)))' "$expr" 2>/dev/null)
else
    mango_notify "Calculator" "Install qalc, bc or python"
    exit 1
fi

[ -n "$result" ] || { mango_notify "Calculator" "Could not evaluate: $expr"; exit 1; }
printf '%s\n' "$result" | wl-copy 2>/dev/null || true
mango_message "$expr = $result"$'\n\n'"Copied to clipboard."
