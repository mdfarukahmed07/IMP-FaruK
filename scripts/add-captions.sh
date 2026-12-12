#!/bin/bash
# Video me neeche chhoti captions jalao (burn-in)
# Use: bash scripts/add-captions.sh video.mp4 captions.srt final.mp4
# Captions nahi chahiye to ye script mat chalao - Musa reel me aapne captions hatane ko kaha tha, isliye uska no-captions version bana tha
set -e
VIDEO=${1:-video.mp4}
SUBS=${2:-captions.srt}
OUTPUT=${3:-final.mp4}
ffmpeg -i "$VIDEO" -vf subtitles="$SUBS" -c:a copy "$OUTPUT"
echo "Done: $OUTPUT"
