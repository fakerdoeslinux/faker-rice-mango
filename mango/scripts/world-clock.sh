#!/usr/bin/env bash
# Super+Ctrl+Alt+E — world clock for a few fixed cities.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

cities=(
    "America/Chicago|Chicago"
    "America/New_York|New York"
    "America/Los_Angeles|Los Angeles"
    "Europe/London|London"
    "Europe/Berlin|Berlin"
    "Asia/Tokyo|Tokyo"
    "Australia/Sydney|Sydney"
    "UTC|UTC"
)

out=""
for row in "${cities[@]}"; do
    zone="${row%%|*}"
    name="${row##*|}"
    printf -v line '%-12s %s' "$name" "$(TZ="$zone" date '+%a %d %b  %H:%M')"
    out+="$line"$'\n'
done
mango_message "$out"
