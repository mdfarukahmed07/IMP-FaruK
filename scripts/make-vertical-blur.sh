#!/bin/bash
# Landscape video ko vertical 9:16 me badlo, blurred background ke saath
# Yehi tareeka Pratap aur Jungle reels ke final version me use hua tha
# Full frame centre me rehta hai, upar-neeche blurred background aata hai, kuch cut nahi hota
# Use: bash scripts/make-vertical-blur.sh input.mp4 output.mp4
set -e
INPUT=${1:-input.mp4}
OUTPUT=${2:-output.mp4}
ffmpeg -i "$INPUT" -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,gblur=sigma=40[bg];[0:v]scale=1080:-2[fg];[bg][fg]overlay=(W-w)/2:(H-h)/2" -c:a copy "$OUTPUT"
echo "Done: $OUTPUT"
