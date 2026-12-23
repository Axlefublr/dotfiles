#!/usr/bin/env fish

cd ~/fes/nak/lwkc
for file in {ahg,bhg,chg,ahv,bhv,chv,arv,arg}/*
    ffmpeg_video_telegram --no-cut $file
    queue gomi (string escape $file)
end
for file in ~/fes/nak/lwkc/{ad,bd,cd}/*
    ffmpeg_audio_telegram --no-cut $file
    queue gomi (string escape $file)
end
