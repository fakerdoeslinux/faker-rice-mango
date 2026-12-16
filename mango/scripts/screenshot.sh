#!/usr/bin/env bash
# Screenshot helper. Modes: region (default) | full | window | save | color | ocr
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

mode="${1:-region}"
dir="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$dir"

have grim || { mango_notify "Screenshot" "grim is not installed"; exit 1; }
have slurp || { mango_notify "Screenshot" "slurp is not installed"; exit 1; }

timestamp() { date '+%Y-%m-%d-%H%M%S'; }

region() {
    slurp -b 00000000 -c ffffffff -w 1
}

save_png() {
    local file="$1"
    if have wl-copy; then
        wl-copy < "$file" || true
    fi
    mango_notify "Screenshot" "$file (copied)"
}

case "$mode" in
    region)
        geom=$(region) || exit 0
        [ -n "$geom" ] || exit 0
        file="$dir/region-$(timestamp).png"
        grim -g "$geom" "$file" && save_png "$file"
        ;;
    full)
        file="$dir/full-$(timestamp).png"
        grim "$file" && save_png "$file"
        ;;
    window)
        geom=""
        if have mmsg && have jq; then
            geom=$(mmsg get focusing-client 2>/dev/null |
                jq -r 'if . then "\(.width // .geom.width)x\(.height // .geom.height)+\(.x // .geom.x)+\(.y // .geom.y)" else empty end' 2>/dev/null)
        fi
        if [ -z "$geom" ] || [ "$geom" = "null" ]; then
            geom=$(region) || exit 0
        fi
        file="$dir/window-$(timestamp).png"
        grim -g "$geom" "$file" && save_png "$file"
        ;;
    save)
        geom=$(region) || exit 0
        [ -n "$geom" ] || exit 0
        file="$dir/region-$(timestamp).png"
        grim -g "$geom" "$file" && mango_notify "Screenshot" "Saved $file"
        ;;
    color)
        geom=$(slurp -p -b 00000000 -c ffffffff -w 1) || exit 0
        tmp=$(mktemp --suffix=.ppm)
        grim -g "$geom" -t ppm "$tmp" || { rm -f "$tmp"; exit 1; }
        if have magick; then
            hex=$(magick "$tmp" -format '%[hex:p{0,0}]' info:)
        elif have convert; then
            hex=$(convert "$tmp" -format '%[hex:p{0,0}]' info:)
        else
            rm -f "$tmp"
            mango_notify "Colour" "Install ImageMagick"
            exit 1
        fi
        rm -f "$tmp"
        color="#${hex:0:6}"
        printf '%s\n' "$color" | wl-copy 2>/dev/null || true
        mango_notify "Colour" "$color copied"
        ;;
    ocr)
        geom=$(region) || exit 0
        [ -n "$geom" ] || exit 0
        have tesseract || { mango_notify "OCR" "tesseract is not installed"; exit 1; }
        tmp=$(mktemp --suffix=.png)
        grim -g "$geom" "$tmp" || { rm -f "$tmp"; exit 1; }
        text=$(tesseract "$tmp" stdout 2>/dev/null)
        rm -f "$tmp"
        printf '%s' "$text" | wl-copy 2>/dev/null || true
        mango_message "${text:-No text found}"$'\n\n'"Copied to clipboard."
        ;;
    *)
        mango_notify "Screenshot" "Unknown mode: $mode"
        exit 1
        ;;
esac
