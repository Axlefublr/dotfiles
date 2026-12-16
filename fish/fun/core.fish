#!/usr/bin/env fish

function ..d
    set -l prev_dir $PWD
    cd ..
    trash-put $prev_dir
end
funcsave ..d >/dev/null

function arebesties -a fileone filetwo
    test (stat -c %i $fileone) -eq (stat -c %i $filetwo)
end
funcsave arebesties >/dev/null

function argi
    if test -n "$argv"
        printf %s\n $argv
    else
        read -aLl lines
        test -n "$lines" && printf %s\n $lines
    end
end
funcsave argi >/dev/null

alias --save bell 'printf \a' >/dev/null

function blammo
    # this runs at interactive startup, shaving a millisecond or two
    test -f /tmp/mine/blammo && read -z </tmp/mine/blammo
    return 0
end
funcsave blammo >/dev/null

function catait
    inotifywait -e close_write -e close_nowrite $argv &>/dev/null
    cat $argv
end
funcsave catait >/dev/null

function commit_file
    not test -f $argv[1] && return
    not test -n "$argv[2..]" && return 1
    set -l resolved (path resolve $argv[1])
    # TODO: resolve git directory and relative path to it, so that the base path in the %% is proper
    set -l parent_path (path dirname $resolved)
    set -l base (path basename $resolved)
    set -l message (string replace -- %% "$base" "$argv[2..]")
    # this logic is somewhat repeated in autocommit.fish for speed
    if contains -- $resolved (path_resolve_batch (cat ~/.local/share/magazine/R 2>/dev/null))
        sort.py -u $resolved
    else if contains -- $resolved (path_resolve_batch (cat ~/.local/share/magazine/Q 2>/dev/null))
        cat $resolved | dedup | sponge $resolved
    end
    git -C $parent_path add -- $base >/dev/null
    and git -C $parent_path commit -m $message >/dev/null
end
funcsave commit_file >/dev/null

function color_edit_blue -a hex_color crement
    set -l new_blue (math -b 16 max 0, (math -b 16 min 0xFF, (math -b 16 0x(string sub -s 6 $hex_color) + $crement)) | string sub -s 3 | string pad -w 2 -c 0 | string upper)
    echo "#$(string sub -s 2 -e 5 $hex_color)$new_blue"
end
funcsave color_edit_blue >/dev/null

function color_edit_green -a hex_color crement
    set -l new_green (math -b 16 max 0, (math -b 16 min 0xFF, (math -b 16 0x(string sub -s 4 -e 5 $hex_color) + $crement)) | string sub -s 3 | string pad -w 2 -c 0 | string upper)
    echo "#$(string sub -s 2 -e 3 $hex_color)$new_green$(string sub -s 6 $hex_color)"
end
funcsave color_edit_green >/dev/null

function color_edit_red -a hex_color crement
    set -l new_red (math -b 16 max 0, (math -b 16 min 0xFF, (math -b 16 0x(string sub -s 2 -e 3 $hex_color) + $crement)) | string sub -s 3 | string pad -w 2 -c 0 | string upper)
    echo "#$new_red$(string sub -s 4 $hex_color)"
end
funcsave color_edit_red >/dev/null

alias --save dedup 'awk \'!seen[$0]++\'' >/dev/null

function dof
    diff -u $argv | diff-so-fancy
end
funcsave dof >/dev/null

function dot
    echo dot >~/fes/zufi/waybar-red-dot
end
funcsave dot >/dev/null

function flour
    argparse pager disown sleek man T= -- $argv
    or return 121

    set -l title flour
    test "$_flag_T"
    and set title "$_flag_T"

    if test "$_flag_pager"
        set -f selected_config -c ~/fes/dot/helix/pager.toml
    else if test "$_flag_man"
        set -f selected_config -c ~/fes/dot/helix/man.toml
    else if test "$_flag_sleek"
        set -f selected_config -c ~/fes/dot/helix/sleek.toml
    else
        set -f selected_config -c ~/fes/dot/helix/starve.toml
    end

    if test "$_flag_disown"
        niri msg action spawn -- foottitled.sh $title -- helix $selected_config $execute_flag $argv
    else
        foottitled.sh $title -- helix $selected_config $execute_flag $argv
    end
end
funcsave flour >/dev/null

function focus_care
    printf '\x1b[?1004h'
end
funcsave focus_care >/dev/null

function focus_ignore
    printf '\x1b[?1004l'
end
funcsave focus_ignore >/dev/null

function fontl
    argparse s/styles c/characters=+ -- $argv
    set -l format -f '%-25{family[0]}\n'
    if set -q _flag_styles
        set format -f '%-25{family[0]} — %{style}\n'
    end
    set -l char_indexes :charset=(for char in $_flag_characters
        printf %x\n \'$char
    end)
    set -l args "$argv$char_indexes"
    fc-list $format $args | sort -u | helix
end
funcsave fontl >/dev/null

function fontw
    argparse v/variable -- $argv
    set -l grouper (if set -q _flag_variable
        echo sans-serif
    else
        echo monospace
    end)
    for char in $argv
        set -l char_index (printf %x \'$char)
        echo $char'  '(fc-match "$grouper:charset=$char_index" -f '%{family[0]}\n')
    end
end
funcsave fontw >/dev/null

function get_input
    set -l input (fuzzel -dl 0 2>/dev/null </dev/null)
    test $status -ne 0 && return 1
    if test (string sub -s -2 -- $input) = '%%'
        string sub -e -2 -- $input >/tmp/mine/get-input.gee
        flour --sleek /tmp/mine/get-input.gee
        set input "$(cat /tmp/mine/get-input.gee)"
    end
    echo $input
end
funcsave get_input >/dev/null

function get_input_max
    truncate -s 0 /tmp/mine/get-input.gee
    flour --sleek /tmp/mine/get-input.gee
    if test -s /tmp/mine/get-input.gee
        cat /tmp/mine/get-input.gee
    else
        return 1
    end
end
funcsave get_input_max >/dev/null

# fish loudly complains about “no files matched!!” from a glob normally, and it's on the level of the *shell* rather than command where you're blammoing the glob in, so you can't even `2>/dev/null` it
# but if you add a fish layer, now you can shut it up yet get the output as you wish 😌
function glob
    fish -Nc "printf %s\n $argv" 2>/dev/null
end
funcsave glob >/dev/null

function gq
    set -l repo_root (git rev-parse --show-toplevel)
    if test $status -ne 0
        echo "you're not in a repo" >&2
        return 1
    end
    if test "$PWD" != "$repo_root"
        z $repo_root
    end
end
funcsave gq >/dev/null

function imgs
    wl-paste >$argv[1].png
end
funcsave imgs >/dev/null

function imgsw
    imgs $argv[1]
    magick $argv[1].png -define webp:lossless=true $argv[1].webp
    rm -f $argv[1].png
end
funcsave imgsw >/dev/null

function lnkj
    argparse c/confirm -- $argv
    or return 121
    set -l fileone $argv[1]
    set -l filetwo $argv[2]
    if not set -q fileone
        or not set -q filetwo
        echo 'missing arguments' >&2
        return 1
    end
    if not test -f $filetwo
        ln $fileone $filetwo
    else if not arebesties $fileone $filetwo
        confirm.rs "$filetwo is not a hardlink. make it be one?" '[j]es' '[k]o' '[c]opy over' | read -l response
        if test "$response" = j
            ln -f $fileone $filetwo
        else if test "$response" = c
            rm -f $filetwo
            cp -f $fileone $filetwo
        end
    else if not test "$_flag_confirm"
        confirm.rs "$fileone and $filetwo are besties." 'alrigh[j] then' '[c]opy over' | read -l response
        if test "$response" = c
            rm -f $filetwo
            cp -f $fileone $filetwo
        end
    end
end
funcsave lnkj >/dev/null

function log
    set -l log_color (switch $argv[1]
        case 1
            echo ea6962
        case 2
            echo e49641
        case 3
            echo d3ad5c
        case 4
            echo a9b665
        case 5
            echo 7daea3
        case 6
            echo e491b2
    end)
    set_color -o $log_color
    warn $argv[2..]
    set_color normal
end
funcsave log >/dev/null

function loop
    while true
        $argv
    end
end
funcsave loop >/dev/null

function mkcd
    mkdir -p $argv && z $argv
end
funcsave mkcd >/dev/null

function ocr
    tesseract $argv - 2>/dev/null
end
funcsave ocr >/dev/null

function path_expand
    set -l the (argi $argv)
    test -n "$the" && string replace -r '^~' $HOME $the
    true
end
funcsave path_expand >/dev/null

function path_resolve_batch
    for path in $argv
        path resolve (path_expand $path)
    end
end
funcsave path_resolve_batch >/dev/null

function path_shrink
    set -l the (argi $argv)
    test -n "$the" && string replace -r "^$HOME" '~' $the
    true
end
funcsave path_shrink >/dev/null

function putb
    not test -n "$argv[1..2]" && return 1
    for path in $argv[2..]
        set -l pattern $argv[1]
        set -l path (path normalize $path)
        set -l full_path $path
        set -l parent (path dirname $path)
        set -l parent_name (path dirname $path | path basename)
        set -l name (path basename $path)
        set -l stem (path basename -E $path)
        set -l extension (path extension $path)
        if string match -qe -- %P³ $pattern
            set pattern (string replace -a -- %P³ (path dirname $path | path dirname | path dirname | path basename) $pattern)
        end
        if string match -qe -- %P² $pattern
            set pattern (string replace -a -- %P² (path dirname $path | path dirname | path basename) $pattern)
        end
        if string match -qe -- %p³ $pattern
            set pattern (string replace -a -- %p³ (path dirname $path | path dirname | path dirname) $pattern)
        end
        if string match -qe -- %p² $pattern
            set pattern (string replace -a -- %p² (path dirname $path | path dirname) $pattern)
        end
        string replace -a -- %t $stem $pattern |
            string replace -a -- %n $name |
            string replace -a -- %P $parent_name |
            string replace -a -- %p $parent |
            string replace -a -- %f $full_path |
            string replace -a -- %d $PWD
    end
end
funcsave putb >/dev/null

alias --save pwdb 'path basename (pwds)' >/dev/null
alias --save pwds 'path_shrink $PWD' >/dev/null

function rainbow
    set -l colors ea6962 e49641 d3ad5c a9b665 78bf84 7daea3 b58cc6 e491b2
    set -l index 1
    while read -l line
        set_color $colors[$index]
        echo $line
        set index (math $index + 1)
        if test $index -gt (count $colors)
            set index 1
        end
    end
    set_color normal
end
funcsave rainbow >/dev/null

function rename
    mv $argv[1] _$argv[1]
    mv _$argv[1] $argv[2]
end
funcsave rename >/dev/null

function sj
    for path in $argv
        path resolve $path
    end | wl-copy -nt text/plain
end
funcsave sj >/dev/null

function task
    set mag a
    argparse 'm/mag=' -- $argv
    and test "$_flag_mag"
    and set mag $_flag_mag
    indeed.rs -u ~/.local/share/magazine/$mag -- $argv
    _magazine_commit ~/.local/share/magazine/$mag task
end
funcsave task >/dev/null

function toggle_value
    argparse 'n/namespace=' -- $argv
    and test "$_flag_namespace"
    and set namespace $_flag_namespace
    or return 1
    set -l current (clorange $namespace increment)
    set -l index (math $current % (count $argv) + 1)
    echo $argv[$index]
end
funcsave toggle_value >/dev/null

function torn
    if status is-interactive
        warn $argv
    else
        notify-send -- $argv
    end
    return 1
end
funcsave torn >/dev/null

function trail
    set -f modified_basename
    if set -q argv[3]
        set modified_basename (string replace -a '█' ($argv[3..] (path basename -E $argv[1])) $argv[2])
    else
        set modified_basename (string replace -a '█' (path basename -E $argv[1]) $argv[2])
    end
    echo (path dirname $argv[1])/$modified_basename(path extension $argv[1])
end
funcsave trail >/dev/null

function vids
    rsync (recent-modified.nu ~/iwm/sco/\*-original.mp4) $argv[1].mp4
end
funcsave vids >/dev/null

function vidsc
    rsync (recent-modified.nu ~/iwm/sco/\*-compressed.mp4) $argv[1].mp4
end
funcsave vidsc >/dev/null

function wait_for_internet
    set -l counter 0
    while not curl -fsS https://www.google.com/ &>/dev/null
        set counter (math $counter + 1)
        if test $counter -ge 500
            warn no internet today
            return 1
        end
    end
end
funcsave wait_for_internet >/dev/null

function warn
    echo $argv >&2
end
funcsave warn >/dev/null

function webify
    for file in $argv
        not test -f $file && continue
        set -l webp_file (path change-extension '..webp' $file)
        magick -define webp:lossless=true $file $webp_file
        # not test -f $webp_file && continue
        # if test (stat -c %s $webp_file) -gt (stat -c %s $file)
        #     mv $webp_file (path change-extension '.heavier'(path extension $webp_file) $webp_file)
        # else
        #     mv $file (path change-extension '.heavier'(path extension $file) $file)
        # end
    end
end
funcsave webify >/dev/null
