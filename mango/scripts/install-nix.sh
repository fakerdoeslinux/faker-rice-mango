#!/usr/bin/env bash
# Nix installer: install the flake package, then place configs and wallpapers.
set -euo pipefail
ROOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"

if ! command -v nix >/dev/null 2>&1; then
    echo "nix not found; install Nix first: https://nixos.org/download" >&2
    exit 1
fi

echo ":: Installing the Monochrome Mango binaries from the flake"
nix profile install "$ROOT#default"

echo ":: Installing configs, scripts and wallpapers"
exec "$ROOT/install.sh" --no-deps --no-build --skip-binaries "$@"
