#!/usr/bin/env bash
# Super+Alt+Home saves the focused window width; Super+Home restores it.
# Uses the upstream IPC when available and silently degrades otherwise.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

file="$MANGO_STATE_DIR/saved-width"
mode="${1:-save}"

have jq || { mango_notify "Window" "jq is required for save-width"; exit 1; }

client_json=$(mmsg get focusing-client 2>/dev/null || true)
[ -n "$client_json" ] || { mango_notify "Window" "No focused client"; exit 1; }

current=$(printf '%s' "$client_json" | jq -r '.width // .geom.width // .geometry.width // empty')
[ -n "$current" ] || { mango_notify "Window" "Could not read window width"; exit 1; }

if [ "$mode" = restore ]; then
    [ -f "$file" ] || { mango_notify "Window" "No saved width"; exit 1; }
    target=$(cat "$file")
    delta=$((target - current))
    mmsg dispatch "resizewin,$delta,0" >/dev/null 2>&1 || {
        mango_notify "Window" "Compositor refused resizewin"
        exit 1
    }
    mango_notify "Window" "Width $target px"
else
    printf '%s\n' "$current" > "$file"
    mango_notify "Window" "Saved width $current px"
fi
