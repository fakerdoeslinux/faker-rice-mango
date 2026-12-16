#!/usr/bin/env bash
# Super+Ctrl+N — Wi-Fi / network picker built on nmcli.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have nmcli || { mango_notify "Network" "NetworkManager (nmcli) is not installed"; exit 1; }

state=$(nmcli -t -f WIFI,STATE general 2>/dev/null | head -n1)
wifi_line=$(nmcli -t -f WIFI general 2>/dev/null | head -n1)
if [ "$wifi_line" != "enabled" ]; then
    choice=$(printf '%s\n' "Enable Wi-Fi" "Disconnect" "Cancel" | mango_menu "network") || exit 0
    case "$choice" in
        "Enable Wi-Fi") nmcli radio wifi on; mango_notify "Network" "Wi-Fi enabled" ;;
        Disconnect) nmcli networking off ;;
    esac
    exit 0
fi

mapfile -t rows < <(nmcli -t -f SSID,SIGNAL,SECURITY device wifi list --rescan no 2>/dev/null |
    awk -F: 'NF && $1 != "" { printf "%s  %s%%  %s\n", $1, $2, $3 }' |
    sort -u)

choice=$(printf '%s\n' "Rescan" "Disconnect" "Enable Wi-Fi" "${rows[@]}" "Cancel" |
    mango_menu "wifi") || exit 0

case "$choice" in
    Rescan)
        # Rescan, give the radio a moment, then reopen the (now cached) list
        # so the picker still feels immediate.
        nmcli device wifi rescan >/dev/null 2>&1
        sleep 2
        exec "$0"
        ;;
    Disconnect)
        nmcli networking off
        ;;
    "Enable Wi-Fi")
        nmcli radio wifi on
        ;;
    Cancel|"")
        ;;
    *)
        ssid="${choice%%  *}"
        if ! nmcli device wifi connect "$ssid" >/dev/null 2>&1; then
            pass=$(mango_rofi -dmenu -password -p "password: $ssid") || exit 0
            nmcli device wifi connect "$ssid" password "$pass" >/dev/null 2>&1 || {
                mango_notify "Network" "Could not connect to $ssid"
                exit 1
            }
        fi
        mango_notify "Network" "Connected to $ssid"
        ;;
esac
