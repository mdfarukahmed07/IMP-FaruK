# Video Tools

## ffmpeg-skill
- Source: https://github.com/kajisho5/ffmpeg-skill
- Local video editor for coding agents: 41 FFmpeg tools
- Cut, captions, reframe, loudness, platform exports. No cloud, no API keys.

## LosslessCut
- Source: https://github.com/mifi/lossless-cut
- The swiss army knife of lossless video/audio editing
- Video ko bina quality kharab kiye kaatna / jodna, bahut fast hai
- 46,000+ stars, free and open-source
- Best for: jaldi se video trim karna, audio nikalna, bina re-encode kiye cut karna

## Editly (extra, optional)
- Source: https://github.com/mifi/editly
- Slick, declarative command line video editing, clips, transitions, subtitles

## How Muse uses ffmpeg for Instagram reels
- Merge clips into a vertical 1080x1920 reel
- Add Hindi narration audio over the video
- Add soft ambient wind sound under narration
- Burn in captions, or remove captions completely on request
- Landscape clips ko vertical me blurred background ke saath centre me rakhna

## Useful ffmpeg commands
- Merge clips: ffmpeg -f concat -safe 0 -i clips.txt -c copy merged.mp4
- Add narration: ffmpeg -i video.mp4 -i narration.mp3 -c:v copy -c:a aac -shortest final.mp4
- Vertical 9:16: ffmpeg -i input.mp4 -vf scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2 -c:a copy output.mp4
- Add soft wind under narration: ffmpeg -i video.mp4 -i narration.mp3 -i wind.mp3 -filter_complex "[1:a][2:a]amix=inputs=2:duration=first:dropout_transition=0[a]" -map 0:v -map "[a]" -c:v copy -c:a aac -shortest final-ambient.mp4
