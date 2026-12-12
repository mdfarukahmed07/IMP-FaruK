#!/bin/bash
# Video ko vertical 9:16 (1080x1920, Instagram Reels) me badlo
# Use: bash scripts/make-vertical.sh input.mp4 output.mp4
set -e
INPUT=${1:-input.mp4}
OUTPUT=${2:-output.mp4}
ffmpeg -i "$INPUT" -vf scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2 -c:a copy "$OUTPUT"
echo "Done: $OUTPUT"
