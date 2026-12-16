#!/usr/bin/env bash
# Super+Ctrl+period — transcode a media file with ffmpeg.
set -uo pipefail
. "$(dirname "$(readlink -f "$0")")/lib.sh"

have ffmpeg || { mango_notify "Transcode" "ffmpeg is not installed"; exit 1; }

input=$(mango_rofi -dmenu -p "input file" -l 0) || exit 0
[ -f "$input" ] || { mango_notify "Transcode" "File not found: $input"; exit 1; }

format=$(printf '%s\n' "webm (VP9/Opus)" "mp4 (H.264/AAC)" "gif" "mp3" "opus" "Cancel" |
    mango_menu "format") || exit 0

base="${input%.*}"
case "$format" in
    "webm (VP9/Opus)")
        out="${base}.webm"
        ffmpeg -i "$input" -c:v libvpx-vp9 -crf 32 -b:v 0 -c:a libopus -b:a 128k "$out"
        ;;
    "mp4 (H.264/AAC)")
        out="${base}.mp4"
        ffmpeg -i "$input" -c:v libx264 -crf 22 -preset medium -c:a aac -b:a 160k "$out"
        ;;
    gif)
        out="${base}.gif"
        ffmpeg -i "$input" -vf "fps=15,scale=960:-1:flags=lanczos" "$out"
        ;;
    mp3)
        out="${base}.mp3"
        ffmpeg -i "$input" -vn -c:a libmp3lame -q:a 2 "$out"
        ;;
    opus)
        out="${base}.opus"
        ffmpeg -i "$input" -vn -c:a libopus -b:a 128k "$out"
        ;;
    *)
        exit 0
        ;;
esac
mango_notify "Transcode" "Wrote $out"
