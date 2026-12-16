#!/usr/bin/env bash
set -uo pipefail
if ! command -v bluetoothctl >/dev/null 2>&1; then
  echo "off"
  exit 0
fi
powered=$(bluetoothctl show 2>/dev/null | awk -F': ' '/Powered:/{print $2; exit}')
if [ "$powered" != "yes" ]; then
  echo "off"
  exit 0
fi
device=$(bluetoothctl devices Connected 2>/dev/null | head -n1 | cut -d' ' -f3-)
if [ -n "$device" ]; then
  echo "$device"
else
  echo "on"
fi
