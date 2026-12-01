#!/usr/bin/env fish
# based on https://gist.github.com/ericmurphyxyz/37baa4c9da9d3b057a522f20a9ad6eba (cool youtuber btw)

function aur_cache_dirs_fmt
    fd . ~/.cache/paru/clone ~/.cache/yay -d 1 -t d | awk '{ print "-c" $1 }'
end
set uninstalled_target (aur_cache_dirs_fmt)
# echo $uninstalled_target
cat ~/fes/jiro/sudo | sudo -Sv
echo
paccache -ruvk0 $uninstalled_target
set installed_target (aur_cache_dirs_fmt) # we do this twice because uninstalled package directories got removed
paccache -qruk0
paccache -qrk0 -c /var/cache/pacman/pkg $installed_target
