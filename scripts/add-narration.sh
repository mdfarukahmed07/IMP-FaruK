#!/bin/bash
# Video ke upar Hindi narration lagao
# Use: bash scripts/add-narration.sh video.mp4 narration.mp3 final.mp4
set -e
VIDEO=${1:-video.mp4}
AUDIO=${2:-narration.mp3}
OUTPUT=${3:-final.mp4}
ffmpeg -i "$VIDEO" -i "$AUDIO" -c:v copy -c:a aac -shortest "$OUTPUT"
echo "Done: $OUTPUT"
