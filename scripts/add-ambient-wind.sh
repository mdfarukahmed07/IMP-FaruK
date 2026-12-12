#!/bin/bash
# Video ke narration ke neeche halki si wind / ambient awaaz milao
# Yehi script Musa aur Jungle reels ke ambient version ke liye use hui thi
# Use: bash scripts/add-ambient-wind.sh video.mp4 narration.mp3 wind.mp3 final-ambient.mp4
# wind.mp3 na ho to sirf narration wali file se bhi chalega — pehle wind file banao ya soft brown-noise use karo
set -e
VIDEO=${1:-video.mp4}
NARRATION=${2:-narration.mp3}
WIND=${3:-wind.mp3}
OUTPUT=${4:-final-ambient.mp4}
ffmpeg -i "$VIDEO" -i "$NARRATION" -i "$WIND" -filter_complex "[1:a][2:a]amix=inputs=2:duration=first:dropout_transition=0,volume=1.0[a]" -map 0:v -map "[a]" -c:v copy -c:a aac -shortest "$OUTPUT"
echo "Done: $OUTPUT"
