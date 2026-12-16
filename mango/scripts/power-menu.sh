#!/usr/bin/env bash
# Super+Ctrl+P — the power menu is the system menu, kept as an alias because
# Omarchy exposes both chords in different planes.
exec "$(dirname "$(readlink -f "$0")")/system-menu.sh"
