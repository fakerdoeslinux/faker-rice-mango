#!/usr/bin/env bash
# Super+Shift+slash — password manager.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

if have rbw; then
    entry=$(rbw list 2>/dev/null | mango_menu "password") || exit 0
    [ -n "$entry" ] || exit 0
    if have wl-copy; then
        rbw get "$entry" 2>/dev/null | wl-copy
        mango_notify "Passwords" "Copied $entry"
    else
        rbw get --clipboard "$entry"
    fi
elif have pass; then
    entry=$(find "${PASSWORD_STORE_DIR:-$HOME/.password-store}" -name '*.gpg' 2>/dev/null |
        sed "s|^${PASSWORD_STORE_DIR:-$HOME/.password-store}/||; s|\.gpg$||" |
        mango_menu "password") || exit 0
    [ -n "$entry" ] || exit 0
    pass show "$entry" | head -n1 | wl-copy 2>/dev/null || pass show -c "$entry"
    mango_notify "Passwords" "Copied $entry"
elif have keepassxc; then
    exec keepassxc
else
    mango_notify "Passwords" "Install rbw, pass or KeePassXC"
fi
