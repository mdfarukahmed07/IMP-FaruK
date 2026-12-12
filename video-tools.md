# Video Tools

## ffmpeg-skill
- Source: https://github.com/kajisho5/ffmpeg-skill
- Local video editor for coding agents: 41 FFmpeg tools
- Cut, captions, reframe, loudness, platform exports. No cloud, no API keys.

## How Muse uses ffmpeg for Instagram reels
- Merge clips into a vertical 1080x1920 reel
- Add Hindi narration audio over the video
- Add soft ambient wind sound under narration
- Burn in captions, or remove captions completely on request

## Useful ffmpeg commands
- Merge clips: ffmpeg -f concat -safe 0 -i clips.txt -c copy merged.mp4
- Add narration: ffmpeg -i video.mp4 -i narration.mp3 -c:v copy -c:a aac -shortest final.mp4
- Vertical 9:16: ffmpeg -i input.mp4 -vf scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2 -c:a copy output.mp4
