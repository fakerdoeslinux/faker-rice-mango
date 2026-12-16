#!/usr/bin/env bash
# Super+Ctrl+C — one capture menu for screenshots, recording, colour and OCR.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"
here="$(dirname "$(readlink -f "$0")")"

choice=$(printf '%s\n' \
    "Region to clipboard" \
    "Window to clipboard" \
    "Full screen to clipboard" \
    "Save region" \
    "Pick colour" \
    "Extract text (OCR)" \
    "Start / stop recording" \
    "Cancel" | mango_menu "capture") || exit 0

case "$choice" in
    "Region to clipboard") "$here/screenshot.sh" region ;;
    "Window to clipboard") "$here/screenshot.sh" window ;;
    "Full screen to clipboard") "$here/screenshot.sh" full ;;
    "Save region") "$here/screenshot.sh" save ;;
    "Pick colour") "$here/screenshot.sh" color ;;
    "Extract text (OCR)") "$here/screenshot.sh" ocr ;;
    "Start / stop recording") "$here/record.sh" toggle ;;
esac
