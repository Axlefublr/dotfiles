#!/usr/bin/env fish

fc-cache -f &
fcf.nu fix &
cat ~/fes/jiro/sudo | sudo -S modprobe uinput
wait
fottitled.sh kanatad kanata-executor.fish & disown

niri msg action focus-workspace main
fottitled.sh toggleterm & disown
fottitled.sh finances ov --status-line=false --follow-name ~/fes/nak/job-stats.txt & disown
fottitled.sh receiver receiver.fish & disown

wm_wait_if_or_until_exists 'app_id starts-with foot' 'title == toggleterm'
niri msg action consume-or-expel-window-left

fottitled.sh dotfiles -D ~/fes/dot helix & disown

wm_wait_if_or_until_exists 'app_id starts-with foot' 'title == finances'

fottitled.sh earnings earnings.fish & disown

wm_wait_if_or_until_exists 'app_id starts-with foot' 'title == earnings'

fottitled.sh loago-tracker fish -c loago_tracker & disown

gtk-launch anki
niri msg action spawn -- firefox

wm_wait_if_or_until_exists 'app_id == anki' # 'title starts-with User'

niri msg action spawn -- Todoist.AppImage

wm_wait_if_or_until_exists 'app_id == todoist'

fottitled.sh voe -o environment.YAZI_SORT_NAME=true -D ~/iwm/voe yazi & disown

playerctld daemon
systemctl --user start foot-server.socket
dot
queue daily.fish
make-em-shut-up.nu
