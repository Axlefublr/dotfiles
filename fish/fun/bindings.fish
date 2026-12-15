#!/usr/bin/env fish

function _kb_blammo_pwd
    commandline -i (pwds)
end
funcsave _kb_blammo_pwd >/dev/null

function _kb_reexec
    history search -n 1 | source
end
funcsave _kb_reexec >/dev/null

function _kb_follow_by
    set -l cmd "$(commandline)"
    if not test "$(string trim $cmd)"
        commandline " $argv"
        commandline -f execute
        return
    end
    history append -- $cmd
    commandline " $cmd && $argv"
    commandline -f execute
end
funcsave _kb_follow_by >/dev/null

function _kb_and_exit
    commandline -f expand-abbr
    set -l cmd "$(commandline)"
    not test "$(string trim $cmd)" && return
    history append -- $cmd
    commandline " $cmd"\n'and exit'
    commandline -f execute
end
funcsave _kb_and_exit >/dev/null

function banana
    set -l target "$(banana.rs)"
    if test -n $target
        cd $target
        commandline -f repaint
    end
end
funcsave banana >/dev/null

function fish_user_key_bindings
    # [[sort on]]
    # bind f12 _kb_schedule_commandline
    bind / expand-abbr self-insert
    bind alt-i edit_command_buffer
    bind ctrl-. kill-whole-line end-of-line
    bind ctrl-e _kb_reexec
    bind ctrl-end end-of-buffer
    bind ctrl-f _kb_blammo_pwd
    bind ctrl-g 'queue "d$(commandline)" ; commandline "" ; wl-copy -c'
    bind ctrl-home beginning-of-buffer
    bind ctrl-i expand-abbr insert-line-over
    bind ctrl-j undo
    bind ctrl-l clear-screen
    bind ctrl-o expand-abbr insert-line-under
    bind ctrl-s repaint
    bind ctrl-space banana
    bind ctrl-z fg
    bind f1 '_kb_follow_by nu ; commandline -f repaint'
    bind f12 'queue "$(commandline)" ; commandline ""'
    bind f2 '_kb_follow_by lazygit'
    bind f3 'z (cat /tmp/mine/blammo | path dirname) ; commandline -f repaint'
    bind f4 '_kb_follow_by finder'
    bind f5 '_kb_follow_by helix'
    bind f6 '_kb_follow_by yazi'
    bind insert 'commandline -i " "'
    bind shift-f5 '_kb_follow_by "helix (git diff --name-only HEAD)"'
    # [[sort off]]
end
funcsave fish_user_key_bindings >/dev/null
