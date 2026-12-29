#!/usr/bin/env fish

function append_github_line_numbers -a line_num
    set -l clipboard (wl-paste)
    string match -qe 'https://github.com' "$clipboard" || return 1
    if string match -qe '#L' "$clipboard"
        echo "$clipboard-L$line_num"
    else
        echo "$clipboard#L$line_num"
    end
end
funcsave append_github_line_numbers >/dev/null

function clipboard_clean_url
    set -l url "$(wl-paste -n | urlcleaner)"
    wl-copy -nt text/plain -- $url
    notify-send $url
end
funcsave clipboard_clean_url >/dev/null

function clipboard_image_save
    set -l now (date +%Y.%m.%d-%H:%M:%S)
    set -l path_trunk ~/iwm/sco/$now
    notify-send -t 0 processing
    wl-paste -t image/png >$path_trunk.png
    set -l is_large (echo $path_trunk.png | na --stdin -c 'str trim | ls $in | get size.0 | $in >= 20mb')
    if $is_large
        echo 'too large, attempting lossless' >&2
        magick -define webp:lossless=true $path_trunk.png $path_trunk.webp &
        magick $path_trunk.png $path_trunk!.webp &
        wait %1
        sl.fish $path_trunk.webp
        set -l is_large (echo $path_trunk.webp | na --stdin -c 'str trim | ls $in | get size.0 | $in >= 20mb')
        if $is_large
            echo 'lossless too large, attempting lossy' >&2
            wait %2
            sl.fish $path_trunk!.webp
        else
            kill %2
        end
    end
    ntf_dismiss_old
end
funcsave clipboard_image_save >/dev/null

function fragmentize_url
    set -l selection (wl-paste --primary | string escape --style=url)
    not test "$selection"
    and begin
        notify-send 'nothing selected'
        return 1
    end
    wtype -M ctrl -k l -s 5 -k c -s 5 -m ctrl
    set -l clean_url (wl-paste -n | cut -d \# -f 1)
    not test "$clean_url"
    and begin
        notify-send 'fucked up url'
        return 1
    end
    wl-copy -nt text/plain "$clean_url#:~:text=$selection"
    wtype -s 10 -M ctrl -k v -m ctrl -s 10 -k Return
end
funcsave fragmentize_url >/dev/null

function frizz_picker
    cd ~/.local/share/frizz
    set -l picked (fd -tf . | fuzzel -d --cache ~/fes/zufi/frizz-picker)
    not test "$picked" && return
    foottitled.sh frizz -ND ~/.local/share/frizz helix $picked
end
funcsave frizz_picker >/dev/null

function fn_clear
    set list (cat ~/fes/dot/fish/fun/**.fish | string match -gr '^(?:funcsave|alias --save) (\S+)')
    for file in ~/.config/fish/functions/*.fish
        set function_name (basename $file '.fish')
        if not contains $function_name $list
            # and not string match -qr '^_?fifc' $function_name
            rm $file
            echo 'cleared: '$function_name
        end
    end
end
funcsave fn_clear >/dev/null

function extract_youtube_link
    for arg in $argv
        set -l core (path basename -E $arg | string match -gr ';([-\w]+);')
        echo "https://youtube.com/watch?v=$core"
    end | wl-copy -nt text/plain
end
funcsave extract_youtube_link >/dev/null

# CheckedOutBranch.Name
function git_smart_push -a current_branch
    set -l upstream (git rev-parse '@{upstream}' 2>/dev/null)
    if not test "$upstream" || test "$upstream" != "$(git rev-parse HEAD)"
        git push -f origin $current_branch:bkp/$current_branch/(date +%y.%m.%d-%H.%M.%S) :(gk.nu clean-backup-branches)
    end
    git push -fu origin $current_branch
end
funcsave git_smart_push >/dev/null

function github_read_notifs
    # -H 'X-GitHub-Api-Version: 2022-11-28' \
    gh api \
        --method PUT \
        -H 'Accept: application/vnd.github+json' \
        /notifications \
        -F 'read=true'
end
funcsave github_read_notifs >/dev/null

function is_focused_xwayland
    set -l pid (na -c 'niri msg -j windows | from json | where is_focused == true | get pid | first')
    set -l executable (readlink /proc/$pid/exe)
    if test (path basename $executable) = xwayland-satellite
        notify-send '❌ x11'
    else
        notify-send '✅ wayland'
    end
end
funcsave is_focused_xwayland >/dev/null

function kitty_update_unicode
    for line in (curl https://raw.githubusercontent.com/kovidgoyal/kitty/refs/heads/master/tools/unicode_names/names.txt 2>/dev/null \
                # to start at `!`
                | tail -n +35 \
                | string replace -a -- \t ' ')
        set -l bits (string split -m 1 -- ' ' $line)
        # (~+1)..¡, skipping nonprintables because they fuck up helix
        if test $bits[1] -gt 126 -a $bits[1] -lt 161
            continue
        end
        set -l hex_code (printf %x $bits[1])
        echo -n $hex_code
        echo -n ' '
        printf \\U$hex_code 2>/dev/null
        echo -n ' '
        echo $bits[2]
    end >~/.local/share/magazine/c-e
    _magazine_commit ~/.local/share/magazine/c-e 'unicode refresh'
end
funcsave kitty_update_unicode >/dev/null

function lh
    for the in (argi $argv)
        # https://github.com/jesseduffield/lazygit/blob/master/docs/Custom_Command_Keybindings.md
        # ⇊
        # https://raw.githubusercontent.com/jesseduffield/lazygit/refs/heads/master/docs/Custom_Command_Keybindings.md
        string replace -- github.com raw.githubusercontent.com $the | string replace -- blob refs/heads
    end
end
funcsave lh >/dev/null

function loago_tracker
    while true
        set -l tasks (cat ~/fes/nak/↑loago.txt ~/iwm/kss/loago-input.txt)
        if test -n "$tasks"
            loago do $tasks 2>/dev/null
            truncate -s 0 ~/fes/nak/↑loago.txt ~/iwm/kss/loago-input.txt
        end
        loagoe.nu due
        ansi_cursor_hide
        inotifytheusual -t 1800 ~/fes/nak/↑loago.txt ~/iwm/kss/loago-input.txt ~/.local/share/loago/loago.json ~/fes/dot/lai/loagoe.nu
        clear
    end
end
funcsave loago_tracker >/dev/null

function multiple_dot
    echo (string repeat -n (math (string length -- $argv[1]) - 1) ../ | string trim -r -c /)
end
funcsave multiple_dot >/dev/null

function niri_toggle_tab_correctly
    niri msg action toggle-column-tabbed-display
    niri msg action reset-window-height
end
funcsave niri_toggle_tab_correctly >/dev/null

function normhub
    for line in (argi $argv)
        string replace -- shorties/ view_video.php?viewkey= $line
    end
end
funcsave normhub >/dev/null

function path_clear_suffix
    for path in $argv
        echo (path dirname $path)/(path basename -E $path | string trim -rc !+=)(path extension $path)
    end
end
funcsave path_clear_suffix >/dev/null

function sts_boss
    set input (
        begin
            echo NoAwakenedOne
            echo NoDonuDeca
            echo NoTimeEater
            echo YesAwakenedOne
            echo YesDonuDeca
            echo YesTimeEater
        end | fuzzel -d 2>/dev/null
    )
    if test $status -ne 0
        return 1
    end
    mkdir -p ~/.local/share/Steam/steamapps/common/SlayTheSpire/mods
    cp -f ~/fes/eva/DefinitelyNot/$input.jar ~/.local/share/Steam/steamapps/common/SlayTheSpire/mods/DefinitelyNot.jar
end
funcsave sts_boss >/dev/null

function piped_output_editor
    set -l file /tmp/mine/command-output
    read -z >$file
    flour --disown $file
end
funcsave piped_output_editor >/dev/null

function piped_screen_editor
    set -l file /tmp/mine/helix-overlay
    read -z | sd -f=m '[ \\t▐]+$' '' >$file
    flour --disown --pager $file
end
funcsave piped_screen_editor >/dev/null

function piped_scrollback_editor
    set -l file /tmp/mine/helix-overlay
    read -z | sd -f=m '[ \\t▐]+$' '' >$file
    flour --disown --pager $file
end
funcsave piped_scrollback_editor >/dev/null

function print_nerd_icons
    uv run --no-project --with nerdfont python -c "
    import nerdfont
    for name, icon in nerdfont.icons.items():
        print(icon, name)
    " 2>/dev/null
end
funcsave print_nerd_icons >/dev/null

function allow_logout
    not test -e ~/fes/zufi/tms/receiver-ongoing
    or begin
        torn 'refusing: ongoing receiver tasks'
        return
    end
    na -c 'niri msg -j windows | from json | where app_id starts-with foot | where title =~ "^(⏰ )?(timer|stopwatch|alarm)" | if ($in | is-not-empty) { exit 1 }'
    or begin
        torn 'refusing: ongoing time counters'
        return
    end
    na -c 'niri msg -j windows | from json | where is_urgent == true | if ($in | is-not-empty) { exit 1 }'
    or begin
        torn 'refusing: urgent windows present'
        return
    end
end
funcsave allow_logout >/dev/null

function pvz_plant -a x_pos
    set -l prev_position (niri msg pointer)
    ydotool mousemove -a $x_pos 37
    ydotool click C0
    ydotool mousemove -a $prev_position[1] $prev_position[2]
    ydotool click C0
end
funcsave pvz_plant >/dev/null

function randomize_file_names
    for file in $argv
        mv $file (uclanr 3 -j '-')(path extension $file)
    end
end
funcsave randomize_file_names >/dev/null

function resolve_fish_function
    rg "^(function|alias --save) $argv" -n ~/fes/dot/fish/fun/ | head -n 1 | string match -gr '(.*?:\d+):'
end
funcsave resolve_fish_function >/dev/null

function resolve_time_counter_genre -a timestamp
    if string match -qe ':' -- $timestamp
        echo alarm
    else if not test $timestamp
        echo stopwatch
    else
        echo timer
    end
end
funcsave resolve_time_counter_genre >/dev/null

function toggle_screen_record
    if test -f /tmp/mine/recordilock
        echo killing >~/fes/zufi/waybar-screen-record
        kill -s INT wf-recorder
    else
        echo starting >~/fes/zufi/waybar-screen-record
        screen-record.fish
    end
end
funcsave toggle_screen_record >/dev/null

function yazinput
    catait ~/fes/zufi/yazi-input
end
funcsave yazinput >/dev/null
