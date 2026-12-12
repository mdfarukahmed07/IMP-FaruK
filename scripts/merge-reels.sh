#!/bin/bash
# Kai video clips ko ek reel me jodo
# Use: bash scripts/merge-reels.sh clips.txt final.mp4
# clips.txt me har line aisi ho: file 'clip1.mp4'
set -e
LIST_FILE=${1:-clips.txt}
OUTPUT=${2:-final.mp4}
ffmpeg -f concat -safe 0 -i "$LIST_FILE" -c copy "$OUTPUT"
echo "Done: $OUTPUT"
