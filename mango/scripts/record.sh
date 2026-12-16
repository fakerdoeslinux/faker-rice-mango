#!/usr/bin/env bash
# Alt+Print — start/stop a wf-recorder capture (full screen or a region).
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

mode="${1:-toggle}"
dir="${XDG_VIDEOS_DIR:-$HOME/Videos}"
mkdir -p "$dir"

have wf-recorder || { mango_notify "Recording" "wf-recorder is not installed"; exit 1; }

if pgrep -x wf-recorder >/dev/null 2>&1; then
    pkill -INT -x wf-recorder
    mango_notify "Recording" "Stopped"
    exit 0
fi

out="$dir/recording-$(date '+%Y-%m-%d-%H%M%S').mp4"
if [ "$mode" = "region" ] && have slurp; then
    geom=$(slurp -b 00000000 -c ffffffff -w 1) || exit 0
    [ -n "$geom" ] || exit 0
    wf-recorder -g "$geom" -f "$out" >/dev/null 2>&1 &
else
    wf-recorder -f "$out" >/dev/null 2>&1 &
fi
sleep 0.4
if pgrep -x wf-recorder >/dev/null 2>&1; then
    mango_notify "Recording" "$out"
else
    mango_notify "Recording" "Failed to start"
fi
