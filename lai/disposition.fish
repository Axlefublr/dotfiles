#!/usr/bin/env fish

not test -n "$argv" && return
clear
set -l directory (begin
    glaza wl
    fd -td -d1 | string trim -rc /
end | fzf)
not test -n "$directory" && return
set -l directory (string replace -a -- / '∕' $directory)
mkdir -p ~/iwm/voe/$directory
for file in $argv
    set -l basename (path basename $file | tee /dev/stderr)
    set -l target ~"/iwm/voe/$directory/$basename"

    # echo $the | jq '.streams as $the
    # | [$the.[] | select(.codec_type == "audio")]
    # | any(.tags.language == "jpn" and .disposition.default == 0) as $japanese_disabled
    # | [$the.[] | select(.tags.language == "eng")] | sort_by(.codec_name, .tags.title) | first as $preferred_subtitle
    # | if $preferred_subtitle | .disposition.default == 1 | . or $japanese_disabled then $preferred_subtitle | .index end'

    set -l ffprobe "$(ffsj $file)"
    set -l english_subtitle (ffprobe_primary_english_subtitle $file)
    set -l incorrect_subtitling (echo $ffprobe | jq ".streams | any(.codec_type == \"subtitle\" and (.index == $english_subtitle and .disposition.default == 0 or .index != $english_subtitle and .disposition.default == 1))")
    set -l incorrect_audioing (echo $ffprobe | jq '.streams | any(.codec_type == "audio" and (.tags.language == "jpn" and .disposition.default == 0 or .tags.language != "jpn" and .disposition.default == 1))')

    if $incorrect_subtitling
        or $incorrect_audioing
        ffmpeg -i $file \
            -map 0 -c copy \
            -disposition:a 0 -disposition:a:m:language:jpn default \
            -disposition:s 0 -disposition:$english_subtitle default \
            $target
    else
        ln -sf $file $target
    end
end
