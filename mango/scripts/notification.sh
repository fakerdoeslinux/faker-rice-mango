#!/usr/bin/env bash
# Super+comma — act on the latest notification.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

action="${1:-act}"
if have swaync-client; then
    case "$action" in
        act) swaync-client -t ;;
        close) swaync-client -c ;;
        close-all) swaync-client -C ;;
        history) swaync-client -H ;;
        dnd) swaync-client -dnd ;;
        *) swaync-client -t ;;
    esac
elif have makoctl; then
    case "$action" in
        act|close) makoctl dismiss ;;
        close-all) makoctl dismiss --all ;;
        *) makoctl restore ;;
    esac
else
    mango_notify "Notifications" "Install swaync or mako"
fi
