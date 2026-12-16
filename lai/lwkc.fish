#!/usr/bin/env fish

cd ~/fes/nak/lwkc
for file in {ahg,bhg,chg,ahv,bhv,chv,arv,arg}/*
    ffmpeg_video_telegram --skip-prompts $file -o $PWD/ere/(path dirname $file | path basename)
    queue gomi $file
end
for file in ~/fes/nak/lwkc/{ad,bd,cd}/*
    ffmpeg_audio_telegram --skip-prompts $file -o $PWD/ere/(path dirname $file | path basename)
    queue gomi $file
end
