#!/usr/bin/env bash
# Usage: optimize-media.sh SOURCE OUTPUT.mp4 copy|CRF
# Inspect with ffprobe first. Choose CRF individually; 18-20 is a useful quality-first trial.
# copy retains encoded video/audio; CRF preserves dimensions/timing and copies audio.
# MEDIA_PRESET defaults to fast; veryfast, medium and slow are also supported.
set -euo pipefail
[[ $# == 3 ]] || { echo "Usage: $0 SOURCE OUTPUT.mp4 copy|CRF" >&2; exit 2; }
command -v ffmpeg >/dev/null
command -v ffprobe >/dev/null
command -v python3 >/dev/null
src=$1; dst=$2; mode=$3
preset=${MEDIA_PRESET:-fast}
case "$preset" in veryfast|fast|medium|slow) ;; *) echo "Unsupported preset" >&2; exit 2;; esac
[[ -f "$src" && ! -e "$dst" && "$dst" == *.mp4 ]] || { echo "Source missing, output exists, or output is not MP4" >&2; exit 2; }
[[ "$mode" == copy || "$mode" =~ ^([0-9]|[1-4][0-9]|5[01])$ ]] || exit 2
# Refuse implicit HDR/high-bit-depth conversion or incompatible copied audio.
python3 - "$src" "$mode" <<'CHECK'
import json,subprocess,sys
p=json.loads(subprocess.check_output(['ffprobe','-v','error','-show_streams','-of','json',sys.argv[1]]))
v=next(s for s in p['streams'] if s['codec_type']=='video')
assert all(s['codec_name']=='aac' for s in p['streams'] if s['codec_type']=='audio'), 'Convert non-AAC audio explicitly first'
assert v.get('color_transfer') not in ('smpte2084','arib-std-b67'), 'HDR needs an explicit color-managed workflow'
assert v['pix_fmt'] in ('yuv420p','yuvj420p'), 'Review bit depth/chroma conversion first'
if sys.argv[2]=='copy': assert v['codec_name']=='h264', 'Copy requires H.264 input'
CHECK
mkdir -p -- "$(dirname -- "$dst")"
tmp=$(mktemp --suffix=.mp4 "$(dirname -- "$dst")/.encode-XXXXXXXX")
trap 'rm -f -- "$tmp"' EXIT
args=(-c:v copy)
if [[ "$mode" != copy ]]; then
 args=(-c:v libx264 -preset "$preset" -crf "$mode" -pix_fmt yuv420p -threads 4 -fps_mode passthrough)
fi
ffmpeg -hide_banner -loglevel error -nostdin -i "$src" -map 0:v:0 -map '0:a?' "${args[@]}" -c:a copy -map_metadata 0 -movflags +faststart -y "$tmp"
ffmpeg -v error -xerror -nostdin -i "$tmp" -f null -
# Conservative deployment ceiling: 90 MiB. Never silently reduce quality to meet it.
[[ $(stat -c %s "$tmp") -lt 94371840 ]] || { echo "Over 90 MiB; review a new CRF trial" >&2; exit 1; }
ffprobe -v error -show_entries format=duration,size -of json "$tmp"
chmod 644 "$tmp"
mv -n -- "$tmp" "$dst"
