#!/usr/bin/env fish

function runner_oob
    set -l links (wl-paste -n | sttr extract-url)
    if not test "$links"
        notify-send -t 2000 'no copied links'
        return 1
    end
    for link in $links
        queue ytoob $link
        notify-send "start $link"
    end
end
funcsave runner_oob >/dev/null

function runner_lwkc
    set -l picked (begin
        echo ad
        echo bd
        echo cd
        echo ad=
        echo bd=
        echo cd=
        echo arv
        echo arv=
    end | fuzzel -dl 6)
    test "$picked" || return 1
    set -l links (wl-paste -n | sttr extract-url)
    if not test "$links"
        notify-send -t 2000 'no copied links'
        return 1
    end
    for link in $links
        queue ytlwkc $link $picked
        notify-send "start $link"
    end
end
funcsave runner_lwkc >/dev/null

function ytlwkc -a link picked
    not test -n "$link" && return 1
    not test -n "$picked" && return 1
    if string match -qe -- pornhub. (trurl $link -g '{host}')
        set -f cookie pornhub
        set -f uploader pornhub.com
        set link (normhub $link)
    else
        set -f cookie purple
        set -f uploader '%(channel)s'
    end
    ytroxy -o ~/fes/nak/lwkc/$picked/"$uploader — %(title)s — ;%(id)s;.%(ext)s" --cookies ~/fes/zufi/cookies.$cookie.txt $link
end
funcsave ytlwkc >/dev/null

function ytoob
    not test "$argv" && return 1
    yt ~/iwm/voe/youtube $argv
end
funcsave ytoob >/dev/null

function yt
    ytroxy \
        -o "$argv[1]/%(channel)s — %(title)s — ;%(id)s;.%(ext)s" \
        $argv[2..]
end
funcsave yt >/dev/null

alias --save ytroxy 'yt-dlp --proxy socks5://(zat.rs ~/.local/share/magazine/p 4):(zat.rs ~/.local/share/magazine/p 5)@(zat.rs ~/.local/share/magazine/p 1):(zat.rs ~/.local/share/magazine/p 3)' >/dev/null

# you are meant to paste the output of Copy cURL from the networking tab
# note that that copy sometimes fails: make sure your clipboard isn't old
# you have a specialcased ^g hotkey in fish that prepends `d` to the commandline and then clear your clipboard — use it to avoid accidentally downloading the same thing again
function dcurl
    set -l ext (string match -r -- 'mp4|webm' "$argv")
    curl --proxy http://127.0.0.1:8118 $argv -o (uclanr -j - 3).$ext
end
funcsave dcurl >/dev/null
