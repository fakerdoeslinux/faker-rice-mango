#!/usr/bin/env bash
# Super+Ctrl+W — pick a wallpaper, or generate one with mango-wall.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

wall_dir="$MANGO_DATA_DIR/wallpapers"
mkdir -p "$wall_dir"

generate() {
    local variant="${1:-mono}"
    local out="$wall_dir/${variant}-grid-2560x1080.png"
    if have mango-wall; then
        mango-wall --variant "$variant" --output "$out" >/dev/null 2>&1 || {
            mango_notify "Wallpaper" "mango-wall failed"
            return 1
        }
    else
        mango_notify "Wallpaper" "mango-wall is not installed"
        return 1
    fi
    printf '%s' "$out"
}

apply() {
    local file="$1"
    [ -f "$file" ] || { mango_notify "Wallpaper" "Missing $file"; return 1; }
    if have swaybg; then
        pkill -x swaybg 2>/dev/null || true
        nohup swaybg -i "$file" -m fill >/dev/null 2>&1 &
        mango_notify "Wallpaper" "$(basename "$file")"
    elif have swww; then
        swww img "$file" --transition-type none
        mango_notify "Wallpaper" "$(basename "$file")"
    else
        mango_notify "Wallpaper" "Install swaybg or swww"
        return 1
    fi
}

cmd="${1:-pick}"
case "$cmd" in
    generate)
        out=$(generate "${2:-mono}") && [ -n "$out" ] && apply "$out"
        ;;
    set)
        [ -n "${2:-}" ] && apply "$2"
        ;;
    pick|*)
        mapfile -t files < <(find "$wall_dir" -maxdepth 1 -name '*.png' -printf '%f\n' 2>/dev/null | sort)
        choices=("Generate: mono" "Generate: rings" "Generate: horizon")
        if [ "${#files[@]}" -gt 0 ]; then
            choices+=("${files[@]}")
        fi
        choice=$(printf '%s\n' "${choices[@]}" "Cancel" | mango_menu "wallpaper") || exit 0
        case "$choice" in
            "Generate: mono") out=$(generate mono) && [ -n "$out" ] && apply "$out" ;;
            "Generate: rings") out=$(generate rings) && [ -n "$out" ] && apply "$out" ;;
            "Generate: horizon") out=$(generate horizon) && [ -n "$out" ] && apply "$out" ;;
            Cancel|"") ;;
            *) apply "$wall_dir/$choice" ;;
        esac
        ;;
esac
