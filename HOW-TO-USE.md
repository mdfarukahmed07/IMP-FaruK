# Kaise Use Karein — Simple Steps

## 1. Pehle plan decide karo
`instagram-video-plan.md` kholo, theme / page / style choose karo.

## 2. Story likho
`stories/story-template.md` ko copy karo, apni story ka naam, narration aur caption bharo.

## 3. Video banao
Muse se video clips aur Hindi narration banwao. Ek clip ~10 sec, max 6 clips ~60 sec.

## 4. Video jodo
```bash
bash scripts/merge-reels.sh clips.txt final.mp4
```
`clips.txt` me har line: file 'clip1.mp4'

## 5. Narration lagao
```bash
bash scripts/add-narration.sh final.mp4 narration.mp3 final-with-audio.mp4
```

## 6. Vertical banao
```bash
bash scripts/make-vertical.sh final-with-audio.mp4 reel-9x16.mp4
```

## 7. Instagram pe post karo
Final video ko phone me le jao, Instagram Reels me upload karo, caption `instagram-video-plan.md` se copy karo.

## Note
Video / audio files repo me upload mat karo — `.gitignore` me wo pehle se blocked hain. Sirf script, caption aur plan repo me rakho.
