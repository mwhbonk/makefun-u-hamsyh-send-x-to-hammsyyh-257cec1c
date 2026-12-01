#!/usr/bin/env bash
# Builds video.mp4 for the @hammsyyh_ bounty: an 8-second 720x720 kinetic-type
# clip made only with ffmpeg (no stock footage, no downloads, no AI video tool).
# Three beats, hard cuts, dark navy background with a moving cyan accent bar:
#   0.0-2.7s  "AI agents. Web3. Crypto."
#   2.7-5.3s  "All in one timeline."
#   5.3-8.0s  "Follow" + "@hammsyyh_" + "AI agents - Web3 - crypto"
# Run from this directory: ./build-video.sh
set -euo pipefail
cd "$(dirname "$0")"

FONT=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf

ffmpeg -y -f lavfi -i "color=c=0x0b1020:s=720x720:r=30:d=8" -vf "
drawbox=x='mod(t*160\,720)-40':y=690:w=120:h=6:color=0x22d3ee:t=fill,
drawtext=fontfile=$FONT:text='AI agents. Web3. Crypto.':fontsize=54:fontcolor=white:x=(w-text_w)/2:y=300:enable='between(t,0,2.7)',
drawtext=fontfile=$FONT:text='All in one timeline.':fontsize=54:fontcolor=white:x=(w-text_w)/2:y=300:enable='between(t,2.7,5.3)',
drawtext=fontfile=$FONT:text='Follow':fontsize=44:fontcolor=0x94a3b8:x=(w-text_w)/2:y=210:enable='between(t,5.3,8)',
drawtext=fontfile=$FONT:text='@hammsyyh_':fontsize=88:fontcolor=0x22d3ee:x=(w-text_w)/2:y=280:enable='between(t,5.3,8)',
drawtext=fontfile=$FONT:text='AI agents - Web3 - crypto':fontsize=34:fontcolor=white:x=(w-text_w)/2:y=420:enable='between(t,5.3,8)'
" -c:v libx264 -pix_fmt yuv420p -crf 23 -preset medium -movflags +faststart -an video.mp4

# Poster frame from the final beat, for the repo and for a quick visual check.
ffmpeg -y -ss 6.5 -i video.mp4 -frames:v 1 poster.png
echo "built video.mp4 + poster.png"
