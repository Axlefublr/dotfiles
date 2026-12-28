#!/usr/bin/env fish

alias --save ffmpeg 'ffmpeg -y -hide_banner -stats -loglevel error' >/dev/null
alias --save ffprobe 'ffprobe -hide_banner' >/dev/null
alias --save ffcalm 'systemd-run --user --scope -p CPUQuota=200% -- ffmpeg -y -hide_banner -stats -loglevel error' >/dev/null

# x264 aac
# fakes audio stream if lacking
function ffmpeg_video_telegram
    argparse no-cut -- $argv
    for input in $argv[-1..1]
        set -l input_display (path_expand $input)
        set -l input (path resolve $input)
        if not test -f "$input"
            warn "not a real file, skipping ($input_display)"
            continue
        end
        warn "processing $input_display"

        set -l default_cut
        if string match -q -- 'pornhub.com — *' (putb %t $input)
            set default_cut -ss 3.233333s
        end

        set -l suffix
        set -l cutting
        if not set -ql _flag_no_cut
            set -l cutlery (ffmpeg_timestamp)
            set suffix $cutlery[1]
            set cutting $cutlery[2..]
        end

        set -l output "$(lwkc_titler $input)$suffix.mp4"

        set -l fake_audio
        if test -z "$(ffprobe_audio_streams $input)"
            warn 'no audio stream. faking it.'
            set fake_audio -f lavfi -i anullsrc=channel_layout=stereo:sample_rate=44100 -shortest
        end

        queue ffcalm -y -i $input $default_cut $cutting \
            -fpsmax 60 \
            -vf 'scale=1920:1080:force_original_aspect_ratio=decrease,pad=ceil(iw/2)*2:ceil(ih/2)*2' \
            -c:v libx264 \
            -preset medium \
            -crf 22 \
            -movflags +faststart \
            $fake_audio \
            -c:a aac \
            -b:a 128K \
            -map_metadata -1 \
            $output
    end
end
funcsave ffmpeg_video_telegram >/dev/null

function ffmpeg_video_anime
    argparse no-cut -- $argv
    for input in $argv[-1..1]
        set -l input_display (path_expand $input)
        set -l input (path resolve $input)
        if not test -f "$input"
            warn "not a real file, skipping ($input_display)"
            continue
        end
        warn "processing $input_display"

        if not set -ql _flag_no_cut
            set -l cutlery (ffmpeg_timestamp)
            set -f suffix $cutlery[1]
            set -f cutting $cutlery[2..]
        end

        set -l output "$(ffmpeg_default_output $input)$suffix.mkv"

        set -l english_subtitle (ffprobe_primary_english_subtitle $input)

        # we don't need to clear disposition because we're only including a singular subtitle track
        # still do need to *set* default on it, as players don't opt into subtitles automatically
        # i'm not 100% that i can use the same stream index for disposition setting, as that's an *output* stream and since i'm not including them all, the index may (will?) change
        # so i set default on all subtitle tracks because there is only a single one
        queue ffcalm -y -i $input \
            $cutting \
            -map 0:v -map 0:a:m:language:jpn -map 0:t -map 0:$english_subtitle \
            -disposition:s default \
            -c:v libx265 -preset fast -crf 24 \
            -pix_fmt yuv420p10le -tune animation -x265-params aq-mode=3 \
            -c:a libopus -b:a 128K \
            -c:s copy \
            -c:t copy \
            $output
    end
end
funcsave ffmpeg_video_anime >/dev/null

function ffmpeg_audio_telegram
    argparse no-cut -- $argv
    for input in $argv[-1..1]
        set -l input_display (path_expand $input)
        set -l input (path resolve $input)
        if not test -f "$input"
            warn "not a real file, skipping ($input_display)"
            continue
        end
        warn "processing $input_display"

        if not set -ql _flag_no_cut
            set -l cutlery (ffmpeg_timestamp)
            set -f suffix $cutlery[1]
            set -f cutting $cutlery[2..]
        end

        set -l output "$(lwkc_titler $input)$suffix.mp3"

        queue ffcalm -y -i "$input" \
            $cutting \
            -c:a libmp3lame -q:a 2 \
            -vn \
            -map_metadata -1 \
            $output
    end
end
funcsave ffmpeg_audio_telegram >/dev/null

function ffsj
    ffprobe -v quiet -of json -show_streams $argv
end
funcsave ffsj >/dev/null

function ffsjl
    ffsj $argv | jq '{ streams: [.streams.[] | pick(.index, .codec_name, .codec_long_name?, .codec_type, .disposition.default, .tags.language, .tags.title)] }' | helix --lang json
end
funcsave ffsjl >/dev/null

function ffprobe_framerate
    math -s max (ffsj -select_streams v $argv | jq -r '.streams.[] | select(.codec_type == "video") | .r_frame_rate')
end
funcsave ffprobe_framerate >/dev/null

function ffprobe_audio_streams
    ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 $argv
end
funcsave ffprobe_audio_streams >/dev/null

function ffprobe_english_subtitles
    ffsj -select_streams s $argv |
        jq '[.streams.[] | select(.tags.language == "eng")] | sort_by(.codec_name, .tags.title) | map(pick(.index, .codec_name, .codec_long_name, .tags.language, .tags.title))'
end
funcsave ffprobe_english_subtitles >/dev/null

function ffprobe_primary_english_subtitle
    ffprobe_english_subtitles $argv | jq 'first | .index'
end
funcsave ffprobe_primary_english_subtitle >/dev/null

function ffmpeg_timestamp
    set -l response (confirm.rs 'cut?' '[f]rom' '[t]o' 'b[o]th' 'n[e]ither')
    echo >&2
    set -l suffix
    set -l flags
    if string match -qr -- '[fo]' "$response"
        set -l from (cat /tmp/mine/mpv-loop-a)
        set -a suffix (math -s 0 -m round $from)
        set -a flags -ss "$from"s
    end
    if string match -qr -- '[to]' "$response"
        set -l to (cat /tmp/mine/mpv-loop-b)
        set -a suffix -(math -s 0 -m round $to)
        set -a flags -to "$to"s
    end
    string join -- '' $suffix
    for the in $flags
        printf %s\n $the
    end
end
funcsave ffmpeg_timestamp >/dev/null

function ffmpeg_default_output -a input
    putb %p/%t! $input
end
funcsave ffmpeg_default_output >/dev/null

function lwkc_titler -a path
    if string match -qe -- ~'/fes/nak/lwkc/*/*' $path
        echo ~/fes/nak/lwkc/ere/(putb %P $path | string trim -rc =)/(putb %t $path)
    else
        ffmpeg_default_output $path
    end
end
funcsave lwkc_titler >/dev/null

# function ffmpeg_combine_two_videos_into_one
#     # TODO: take arbitrary amount of input files
#     echo 'combine two videos into one' >&2
#     read -P 'input: ' -l input || return 121
#     not test -f "$input" && return 121
#     set -l input_basename (path basename $input | path change-extension '')
#     set -l extension (path extension $input)

#     read -P 'input 2: ' -l input2 || return 121
#     not test -f "$input2" && return 121

#     echo 'if extension is not specified, extension of *first* input is assumed' >&2
#     echo 'if comletely blank, title is autogenerated as well' >&2
#     echo '!! in name is replaced with basename of *first* input file'
#     read -P 'output: ' -f output || return 121
#     if not test "$output"
#         set -f output (uclanr 3 -j -)$extension
#     else if test -z "$(string extension $output)"
#         set output $output$extension
#     end
#     set output (string replace -a '!!' $input_basename $output)

#     ffmpeg -i "$input" -c copy -bsf:v h264_mp4toannexb -f mpegts input1.ts
#     ffmpeg -i "$input2" -c copy -bsf:v h264_mp4toannexb -f mpegts input2.ts
#     echo "file 'input1.ts'
#     file 'input2.ts'" >inputs.txt
#     ffmpeg -f concat -safe 0 -i inputs.txt -c copy "$output"
#     rm inputs.txt input1.ts input2.ts
# end
# funcsave ffmpeg_combine_two_videos_into_one >/dev/null
