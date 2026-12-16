#!/usr/bin/env bash
# Super+slash / Super+Alt+slash — cycle output scale.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

case "${1:-next}" in
    next|in) scale_next next ;;
    prev|out) scale_next prev ;;
    reset) scale_next reset ;;
    *) scale_next next ;;
esac
