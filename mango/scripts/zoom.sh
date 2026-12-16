#!/usr/bin/env bash
# Super+Ctrl+Z / Super+Ctrl+Alt+Z — zoom all displays in or reset.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

case "${1:-in}" in
    reset) scale_next reset ;;
    in|next) scale_next next ;;
    out|prev) scale_next prev ;;
    *) scale_next next ;;
esac
