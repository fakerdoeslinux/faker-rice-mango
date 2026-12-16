#!/usr/bin/env bash
# Start a Monochrome Mango session.
#
#   start-mango.sh upstream   # upstream C MangoWM (production path)
#   start-mango.sh rust       # headless Rust WM + native IPC (mango-rs)
#   start-mango.sh nested     # experimental Smithay nested backend, if built
#
set -uo pipefail

# In the repository the script sits next to lib.sh. The installer puts a copy
# in ~/.local/bin, so fall back to the installed script directory there.
here="$(dirname "$(readlink -f "$0")")"
if [ -f "$here/lib.sh" ]; then
    . "$here/lib.sh"
else
    . "${MANGO_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/mango}/scripts/lib.sh"
fi

mode="${1:-upstream}"
config="${MANGO_CONFIG:-$MANGO_CONFIG_DIR/config.toml}"

# Display managers do not always include ~/.local/bin in the session PATH, but
# the compositor's exec_once lines and the helper scripts live there.
export PATH="$HOME/.local/bin:$PATH"

# Let the compositor know where IPC/mango-bar should look.
export MANGO_CONFIG_DIR

case "$mode" in
    upstream)
        have mango || { mango_notify "Session" "MangoWM (mango) is not installed"; exit 1; }
        exec mango -c "$config"
        ;;
    rust|headless)
        have mango-rs || { mango_notify "Session" "mango-rs is not installed"; exit 1; }
        exec mango-rs run --config "$config" --output 2560x1080
        ;;
    nested)
        printf '%s\n' "The experimental Smithay nested backend is not part of the default build." >&2
        printf '%s\n' "See docs/architecture.md; use the upstream compositor for a real session." >&2
        exit 1
        ;;
    *)
        printf 'usage: %s [upstream|rust|nested]\n' "$0" >&2
        exit 2
        ;;
esac
