#!/usr/bin/env bash
# Usage: optimize-media.sh SOURCE OUTPUT.mp4 copy|CRF
# Inspect with ffprobe first. Choose CRF individually; 18-20 is a useful quality-first trial.
# copy retains encoded video/audio; CRF uses slow H.264, original dimensions/timing and copied audio.
set -euo pipefail
[[ $# == 3 ]] || { echo "Usage: $0 SOURCE OUTPUT.mp4 copy|CRF" >&2; exit 2; }
command -v ffmpeg >/dev/null
command -v ffprobe >/dev/null
src=$1; dst=$2; mode=$3
[[ -f "$src" && ! -e "$dst" && "$dst" == *.mp4 ]] || { echo "Source missing, output exists, or output is not MP4" >&2; exit 2; }
[[ "$mode" == copy || "$mode" =~ ^([0-9]|[1-4][0-9]|5[01])$ ]] || exit 2
mkdir -p -- "$(dirname -- "$dst")"
tmp=$(mktemp --suffix=.mp4 "$(dirname -- "$dst")/.encode-XXXXXXXX")
trap 'rm -f -- "$tmp"' EXIT
args=(-c:v copy)
if [[ "$mode" != copy ]]; then
 args=(-c:v libx264 -preset slow -crf "$mode" -pix_fmt yuv420p -threads 2 -fps_mode passthrough)
fi
ffmpeg -hide_banner -loglevel error -nostdin -i "$src" -map 0:v:0 -map '0:a?' "${args[@]}" -c:a copy -map_metadata 0 -movflags +faststart -y "$tmp"
ffmpeg -v error -xerror -nostdin -i "$tmp" -f null -
# Conservative deployment ceiling: 90 MiB. Never silently reduce quality to meet it.
[[ $(stat -c %s "$tmp") -lt 94371840 ]] || { echo "Over 90 MiB; review a new CRF trial" >&2; exit 1; }
ffprobe -v error -show_entries format=duration,size -of json "$tmp"
mv -n -- "$tmp" "$dst"
