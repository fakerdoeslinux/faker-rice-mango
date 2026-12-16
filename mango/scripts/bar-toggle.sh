#!/usr/bin/env bash
# Super+Shift+Space — hide or show the status bar (waybar preferred).
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if pgrep -x waybar >/dev/null 2>&1; then
    pkill -x waybar
    mango_notify "Bar" "Hidden (waybar)"
    exit 0
fi
if pgrep -x mangobar >/dev/null 2>&1; then
    pkill -x mangobar
    mango_notify "Bar" "Hidden (mangobar)"
    exit 0
fi
if pgrep -x mango-bar >/dev/null 2>&1; then
    pkill -x mango-bar
    mango_notify "Bar" "Hidden (mango-bar)"
    exit 0
fi

if have waybar; then
    nohup waybar >/tmp/opencode/waybar.log 2>&1 &
    mango_notify "Bar" "Shown (waybar)"
elif have mangobar; then
    nohup mangobar >/tmp/opencode/mangobar.log 2>&1 &
    mango_notify "Bar" "Shown (mangobar)"
elif have mango-bar; then
    nohup mango-bar >/tmp/opencode/mango-bar.log 2>&1 &
    mango_notify "Bar" "Shown (mango-bar)"
else
    mango_notify "Bar" "No bar installed"
fi
