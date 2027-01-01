#!/usr/bin/env fish

return # so that I don't command harp myself into pain

# -------------------------8bitdo--------------------------
echo 'ACTION=="add", ATTRS{idVendor}=="2dc8", ATTRS{idProduct}=="81HD", RUN+="/sbin/modprobe xpad", RUN+="/bin/sh -c \'echo 2dc8 81HD > /sys/bus/usb/drivers/xpad/new_id\'"' | sudo tee /etc/udev/rules.d/99-8bitdo-xinput.rules
sudo udevadm control --reload

# -------------------------aichat--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout aichat

# -------------------------aichat!-------------------------
yay -Rns aichat
rm -fr ~/.config/aichat

# ------------------------alacritty------------------------
sudo pacman -S alacritty
mkdir -p ~/.config/alacritty
ln -sf ~/fes/dot/alacritty.toml ~/.config/alacritty.toml

# --------------------------anki---------------------------
yay -Sa --needed --disable-download-timeout anki
# yay -Sa --needed --disable-download-timeout anki-bin
set -Ux QT_SCALE_FACTOR 1.25
# IF DOESN'T LOAD (not needed usually) ↓
# env http_proxy="http://127.0.0.1:8118" https_proxy="http://127.0.0.1:8118"
# you're using your privoxy here

# -----------------------antimicrox------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout antimicrox

# ------------------------appimage-------------------------
ln -sf ~/fes/dot/appimg.cfg ~/.config/appimagelauncher.cfg

# ------------------ascii-image-converter------------------
yay -Sa --needed --disable-download-timeout ascii-image-converter-bin

# ------------------------asciinema------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout asciinema

# -------------assassin's creed IV black flag--------------
# everything in the tiq entry

# ---------------------------awm---------------------------
sudo pacman -S awesome
mkdir -p ~/.config/awesome
rm -fr ~/.config/awesome
ln -sf ~/fes/dot/awesome ~/.config/
ln -sf ~/fes/dot/awesome/awesome.lua ~/.config/awesome/rc.lua

# --------------------------bacon--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout bacon
bacon --prefs
ln -sf ~/fes/dot/bacon.toml ~/.config/bacon/prefs.toml

# ---------------------------bat---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout bat
set -Ux BAT_THEME ansi
set -Ux BAT_STYLE plain

# -------------------------bluetui-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout bluetui
mkdir -p ~/.config/bluetui
ln -sf ~/fes/dot/bluetui.toml ~/.config/bluetui/config.toml

# -------------------------brillo--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout brillo
begin
    echo 'ACTION=="add", SUBSYSTEM=="backlight", KERNEL=="amdgpu_bl1", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness"'
    echo 'ACTION=="add", SUBSYSTEM=="backlight", KERNEL=="amdgpu_bl1", RUN+="/bin/chmod g+w /sys/class/backlight/%k/brightness"'
end | sudo tee /etc/udev/rules.d/backlight.rules

# -------------------------boomer--------------------------
cd ~/fes/ork
git clone https://github.com/Axlefublr/boomer
cd boomer
nimble build
ln -sf ~/fes/dot/boomer.conf ~/.config/boomer/config

# -------------------------bottles-------------------------
flatpak install com.usebottles.bottles
flatpak run com.usebottles.bottles

# -------------------------bottom--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout bottom
mkdir -p ~/.config/bottom
ln -sf ~/fes/dot/bottom.toml ~/.config/bottom/bottom.toml

# -------------------------bubbly--------------------------
curl https://raw.githubusercontent.com/siduck/bubbly/buttons/install.sh | sh

# -------------------------bubbly!-------------------------
rm -fr ~/.local/share/bubbly
rm -fr ~/.config/bubbly
rm -fr ~/.local/share/applications/bubbly.desktop

# -------------------------calcure-------------------------
uv tool install calcure
mkdir -p ~/.config/calcure
ln -sf ~/fes/dot/calcure.ini ~/.config/calcure/config.ini
rsync ~/fes/jiro/calcure.csv ~/.config/calcure/events.csv

# -----------------------cairo-clock-----------------------
paru -Sa --needed --disable-download-timeout cairo-clock

# ------------------------cargo-gc-------------------------
cargo binstall -y cargo-gc-bin

# ----------------------cargo-script-----------------------
cargo binstall -y cargo-script

# ----------------------cargo-script!----------------------
rm -fr ~/.cargo/binary_cache
rm -fr ~/.cargo/script_cache

# -----------------------cargo-seek------------------------
cargo binstall -y cargo-seek

# --------------------------cava---------------------------
yay -Sa --needed --disable-download-timeout cava

# --------------------------cava!--------------------------
yay -Rns cava
rm -fr ~/.config/cava

# -------------------------cbonsai-------------------------
yay -Sa --needed --disable-download-timeout cbonsai

# -------------------------vellum--------------------------
gk ork https://github.com/greyxp1/vellum
d i
mkdir -p ~/.config/vellum
ln -sf ~/fes/dot/vellum.toml ~/.config/vellum/config.toml
systemctl --user enable --now ~/fes/dot/systemd/vellum.service

# ----------------------countryfetch-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout countryfetch

# -------------------------cowsay--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout cowsay

# -------------------------cursors-------------------------
# Lighted Pixel Butter — https://www.gnome-look.org/p/2103612
sudo cp -fr ~/iwm/dls/cursors/Lighted-Pixel-Butter /usr/share/icons
gsettings set org.gnome.desktop.interface cursor-theme Lighted-Pixel-Butter

# --------------------------dash---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout dash

# -------------------------discord-------------------------
# sudo pacman -S --needed --noconfirm --disable-download-timeout discord
# sudo pacman -S --needed --noconfirm --disable-download-timeout nodejs
# https://discord-phoenix-patcher.vendicated.workers.dev/

# ---------------------------dns---------------------------
begin
    echo 'nameserver 1.1.1.1' # cloudflare DNS server
    echo 'nameserver 8.8.8.8' # google DNS server
    sudo cat /etc/resolv.conf
end | sponge | sudo tee /etc/resolv.conf
# keep lowering this until it's okay
ping -c 4 -M do -s 1472 google.com
sudo ip link set dev wlan0 mtu $optimal_value

# --------------------------drawy--------------------------
# grab the appimage here: https://github.com/Prayag2/drawy/tags
# it's already in eva/ as it's pretty lightweight

# ------------------enter-the-gungeon-mod------------------
~/fes/uviw/bepinx.sh # https://github.com/pcrain/gungeon-modding-tools/blob/master/steamdeck-installer.md
# add "/home/axlefublr/.local/share/Steam/steamapps/common/Enter the Gungeon/start_game_bepinex.sh" to steam as non-steam game

# -------------------------etcher--------------------------
yay -Sa --needed --disable-download-timeout etcher-cli-bin

# --------------------------exrex--------------------------
uv tool install exrex

# ---------------------------eww---------------------------
# building from source because we need to pick the wayland feature flag, which the aur -git package doesn't do
gk duc elkowar/eww
cargo build --release --no-default-features --features wayland
rsync ./target/release/eww ~/fes/eva
eww shell-completions -s fish >~/.config/fish/completions/eww.fish
rm -fr ~/.config/eww
ln -s ~/fes/dot/eww ~/.config/eww
systemctl --user enable --now ~/fes/dot/systemd/eww.service

# --------------------------ewwii--------------------------
paru -Sa --needed --disable-download-timeout --noconfirm ewwii-bin
ewwii shell-completions -s fish >~/.config/fish/completions/ewwii.fish
rm -fr ~/.config/ewwii
ln -s ~/fes/dot/ewwii ~/.config/ewwii
systemctl --user enable --now ~/fes/dot/systemd/ewwii.service
# eget https://github.com/Ewwii-sh/yucky-ewwii --to ~/fes/dot/eww/plugins/libyucky_ewwii.so --tag (ewwii --version | na --stdin -c 'split row " " | skip 1 | get 0')

# -----------------------fancontrol------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout lm_sensors
sudo sensors-detect
sudo pwmconfig
sudo -E helix /etc/fancontrol
sudo mkdir -p /etc/systemd/system/fancontrol.service.d
sudo ln -f ~/fes/dot/systemd/fancontrol.systemd /etc/systemd/system/fancontrol.service.d/mine.conf
sudo systemctl enable --now fancontrol

# ---------------------------feh---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout feh

# --------------------------fifc---------------------------
fisher install gazorby/fifc
set -Ux fifc_editor helix

# -------------------------figlet--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout figlet

# -------------------------firefox-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout firefox
# yay -Sa --needed --disable-download-timeout firefox-nightly-bin
set -Ux MOZ_ENABLE_WAYLAND 1
set -Ux GTK_THEME Adwaita:dark # only execute if you haven't set up your gruvbox theme yet
# then follow your firefox tiq

# -------------------------floorp--------------------------
yay -Sa --needed --disable-download-timeout floorp xwayland-run
# everything else is tiq/firefox/floorp

# --------------------------fnott--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout fnott
mkdir -p ~/.config/fnott
ln -sf ~/fes/dot/fnott.ini ~/.config/fnott/fnott.ini

# --------------------------fstab--------------------------
# automounting setup
sudo blkid # take UUIDs for the partitions here
sudo -E helix /etc/fstab
id -u # user_id
id -g # group_id
# UUID=the_uuid /mnt/usb ext4 defaults 0 2
# UUID=the_uuid /mnt/fatusb exfat defaults,uid=user_id,gid=group_id,dmask=0222,fmask=0111 0 0

# --------------------------fonts--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout ttf-nerd-fonts-symbols ttf-nerd-fonts-symbols-mono ttf-jetbrains-mono-nerd inter-font ttf-cascadia-code ttf-fira-code otf-monaspace
yay -Sa --needed --disable-download-timeout ttf-comfortaa maplemono-nf pragmatapro-fonts consolas-font

mkdir -p ~/.config/fontconfig
ln -sf ~/fes/dot/fontconfig.xml ~/.config/fontconfig/fonts.conf
fc-cache -f
fc-match -s sans-serif | head

# --------------------------foot---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout foot
mkdir -p ~/.config/foot
ln -sf ~/fes/dot/foot.ini ~/.config/foot/foot.ini
systemctl --user enable --now foot-server.service
systemctl --user enable --now foot-server.socket
xdg-mime default directory-inode.desktop inode/directory

# -------------------------fuzzel--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout fuzzel
mkdir -p ~/.config/fuzzel
ln -sf ~/fes/dot/fuzzel.ini ~/.config/fuzzel/fuzzel.ini

# ---------------------------fzy---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout fzy

# ------------------------gamescope------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gamescope
# gamescope -w 1280 -h 720 -f -- %command%
# put this ↑ into the steam game's launch options, to fool it into thinking it runs at 1280x720 (if it doesn't have graphics settings of its own)

# ---------------------------gh----------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout github-cli
# https://github.com/settings/tokens generate a new one
# needed to not get rate limited by github
set -Ux GITHUB_TOKEN ?
gh auth login
gh auth refresh -h github.com -s delete_repo
gh config set prefer_editor_prompt enabled

# -------------------------ghostty-------------------------
cd ~/fes/ork
git clone --depth=1 https://github.com/ghostty-org/ghostty
cd ghostty
zig build -p $HOME/.local -Doptimize=ReleaseFast -Dapp-runtime=gtk
mkdir -p ~/.config/ghostty
ln -sf ~/fes/dot/ghostty.conf ~/.config/ghostty/config

# ---------------------------git---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout git diff-so-fancy
# [[sort on]]
# git config --global format.pretty '%C(yellow)%h %C(#e491b2)%an %C(green)%as%C(default)%+(decorate:prefix=,suffix=,tag=tag:,separator= ,pointer= → )%n%B'
# git config --global merge.conflictstyle zdiff3
git config --global --unset pull.ff
git config --global branch.sort -committerdate
git config --global checkout.defaultRemote origin
git config --global color.diff-highlight.newHighlight '#1f1f1f green'
git config --global color.diff-highlight.newNormal green
git config --global color.diff-highlight.oldHighlight '#1f1f1f red'
git config --global color.diff-highlight.oldNormal red
git config --global color.diff.frag 'bold #e49641'
git config --global color.diff.func 'bold #b58cc6'
git config --global color.diff.meta 'bold yellow' # “X file modified” header
git config --global color.diff.new green
git config --global color.diff.newMoved green
git config --global color.diff.old red
git config --global color.diff.oldMoved red
git config --global column.ui auto
git config --global commit.verbose true
git config --global core.editor helix
git config --global core.pager "diff-so-fancy | ov"
git config --global credential.helper store
git config --global diff.algorithm histogram
git config --global diff.colormoved plain
git config --global diff.colormovedws allow-indentation-change
git config --global diff.mnemonicPrefix true
git config --global diff.renames true
git config --global fetch.all true
git config --global fetch.prune true
git config --global fetch.pruneTags true
git config --global format.pretty '%C(yellow)%h %C(#e491b2)%an %C(green)%as%C(default)%+B'
git config --global help.autocorrect prompt
git config --global init.defaultBranch main
git config --global interactive.diffFilter 'diff-so-fancy --patch'
git config --global interactive.singleKey true
git config --global merge.conflictstyle merge
git config --global pull.autostash true
git config --global pull.rebase true
git config --global push.autoSetupRemote true
git config --global push.default simple
git config --global push.followTags true
git config --global rebase.autoSquash true
git config --global rebase.autoStash true
git config --global rebase.updateRefs false
git config --global remote.pushDefault origin
git config --global rerere.autoupdate false
git config --global rerere.enabled false
git config --global tag.sort version:refname
git config --global user.email axlefublr.ls@gmail.com
git config --global user.name Axlefublr
# [[sort off]]

# --------------------------gitu---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gitu
mkdir -p ~/.config/gitu
ln -sf ~/fes/dot/gitu.toml ~/.config/gitu/config.toml

# -------------------------git-who-------------------------
stew install sinclairtarget/git-who

# --------------------gnome-calculator---------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gnome-calculator

# ---------------------gnome-calendar----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gnome-calendar

# --------------------gnome-characters---------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gnome-characters

# -----------------------gnome-fonts-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gnome-font-viewer

# ----------------------gnome-graphs-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout graphs

# ----------------------gnome-clocks-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gnome-clocks

# ----------------------gnome-photos-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gnome-photos

# --------------------------gomi---------------------------
stew install babarot/gomi
ln -sf ~/fes/dot/gomi.yaml ~/.config/gomi/config.yaml

# -------------------------gradia--------------------------
yay -Sa --needed --disable-download-timeout gradia

# -----------------------gromit-mpx------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout gromit-mpx
ln -sf ~/fes/dot/gromit.cfg ~/.config/gromit-mpx.cfg
sudo ln -sf ~/fes/dot/desktop/gromit-mpx.desktop /usr/share/applications/net.christianbeier.Gromit-MPX.desktop

# --------------------------grub---------------------------
sudo -E helix /etc/default/grub
# GRUB_TIMEOUT=5 -> GRUB_TIMEOUT=1
sudo grub-mkconfig -o /boot/grub/grub.cfg
# this breaks radeon gpu fix, don't forget to do that after!

# ------------------------gtk-theme------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout papirus-icon-theme
sudo pacman -S --needed --noconfirm --disable-download-timeout gtk3-demos gtk4-demos # for debugging gtk themes
# yay -Sa --needed --disable-download-timeout colloid-gtk-theme-git colloid-icon-theme-git
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gtk.Settings.Debug enable-inspector-keybinding true # enables ^+i in gtk applications
gsettings set org.gnome.desktop.interface font-name "sans-serif, 12"
gsettings set org.gnome.desktop.interface document-font-name "sans-serif, 12"
gsettings set org.gnome.desktop.interface monospace-font-name "monospace, 12"

cd ~/fes/ork
gh repo clone vinceliuice/Colloid-gtk-theme
cd Colloid-gtk-theme
# install.sh has --help if you need it
./install.sh -d ~/.local/share/themes --theme orange --color dark --size standard --tweaks rimless --tweaks normal
gsettings set org.gnome.desktop.interface gtk-theme Colloid-Orange-Dark

cd ~/fes/ork
gh repo clone vinceliuice/Colloid-icon-theme
cd Colloid-icon-theme
./install.sh --theme orange --bold
gsettings set org.gnome.desktop.interface icon-theme Colloid-Orange-Dark

# notably you aren't using your own theme, so these ↓ aren't needed
cd ~/fes/ork
gh repo clone gruvbox-material-gtk-theme
sudo rm -fr /usr/share/themes/gruvbox-material
sudo ln -sf ~/fes/ork/gruvbox-material-gtk-theme /usr/share/themes/gruvbox-material

# ----------------------gpu-benchmark----------------------
# sudo pacman -S --needed --noconfirm --disable-downlod-timeout glmark2
# yay -Sa --needed --disable-download-timeout gputest
yay -Sa --needed --disable-download-timeout unigine-superposition

# --------------------------helix--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout lua lua-language-server marksman prettier python-toml stylua taplo-cli typescript-language-server vscode-css-languageserver vscode-html-languageserver vscode-json-languageserver yaml-language-server
yay -Sa --needed --noconfirm --disable-download-timeout prettierd
gk ork helix # needed so that the eva runtime/ symlink points to the base thingies; editor will technically work without this
d i
sudo ln -sf ~/fes/eva/helix /usr/local/bin/helix
ln -sf ~/fes/dot/helix ~/.config
mkdir -p ~/fes/dot/helix/runtime
ln -sf ~/fes/ork/qiri/ ~/fes/dot/helix/runtime/queries

# ------------------------hexpatch-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout hexpatch
mkdir -p ~/.config/HexPatch
ln -sf ~/fes/dot/hexpatch.json ~/.config/HexPatch/settings.json

# -------------------------httrack-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout httrack

# ------------------------hyperfine------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout hyperfine

# ---------------------------imv---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout imv

# -------------------------iosevka-------------------------
yay -Sa --needed --disable-download-timeout ttfautohint-git # non-git doesn't download
gh give https://github.com/be5invis/Iosevka
npm install
ln -sf ~/fes/jiro/iosevka.toml $PWD/private-build-plans.toml
npm run build -- contents::IosevkaSuper
npm run build -- --jCmd=5 ttf-unhinted::IosevkaSuper # this instead if ttfautohint is not installing. --jCmd so that you don't OOM (each thread takes up 1G)
# fonts now available in ./dist/

# --------------------------janet--------------------------
yay --needed --disable-download-timeout --noconfirm -S janet jpm janet-spork

# ---------------------------jj----------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout jj lazyjj
jj util completion fish | source
ln -sf ~/fes/dot/jj.toml ~/.config/jj/config.toml

# ------------------------jpeg2png-------------------------
yay -Sa --needed --disable-download-timeout jpeg2png

# ---------------------------jq----------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout jq jaq

# --------------------------just---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout just
mkdir -p ~/.config/just
ln -sf ~/fes/dot/globaljustfile ~/.config/just/justfile

# -------------------------kanata--------------------------
sudo groupadd uinput # create uinput group if it somehow doesn't exist
sudo usermod -aG input $USER
sudo usermod -aG uinput $USER
sudo usermod -aG video $USER
groups # check that your user is in
sudo modprobe uinput # you might need to instantiate the uinput driver if shit really hits the fan
indeed.rs -u ~/fes/dot/egetables -- '-a cmd_allowed https://github.com/jtroo/kanata'
eget (string split ' ' -- (tail -n 1 ~/fes/dot/egetables))
# login script handles kanata
# systemctl --user enable --now ~/fes/dot/kanata/kanata.service

# ---------------------------kbt---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout kbt

# --------------------------kitty--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout kitty
mkdir -p ~/.config/kitty
ln -sf ~/fes/dot/kitty/kitty.conf ~/.config/kitty/kitty.conf
ln -sf ~/fes/dot/kitty/theme.conf ~/.config/kitty/current-theme.conf

# --------------------------kondo--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout kondo
kondo --completions fish >~/.config/fish/completions/kondo.fish

# --------------------------krita--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout krita
mkdir -p ~/.local/share/krita/color-schemes
ln -f ~/fes/jiro/krita/colorscheme.ini ~/.local/share/krita/color-schemes/gruvbox.colors
rsync ~/fes/jiro/krita/config.ini ~/.config/kritarc # krita overwrites even a hardlink
rsync ~/fes/jiro/krita/display.ini ~/.config/kritadisplayrc
rsync ~/fes/jiro/krita/shortcuts.ini ~/.config/kritashortcutsrc
rsync ~/fes/jiro/krita/input/default.profile ~/.local/share/krita/input/kritadefault.profile

# -------------------------kruler--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout kruler

# -------------------------lazygit-------------------------
# sudo pacman -S --needed --noconfirm --disable-download-timeout lazygit
# yay -Sa --needed --disable-download-timeout lazygit-git
# binary already in eva
cd ~/fes/ork
git clone https://github.com/Axlefublr/lazygit
d i
mkdir -p ~/.config/lazygit
ln -sf ~/fes/dot/lazygit.yml ~/.config/lazygit/config.yml
lazygit completion fish >~/.config/fish/completions/lazygit.fish

# --------------------------less---------------------------
sudo ln -sf ~/fes/dot/lesskey /opt/lesskey
set -Ux LESSKEYIN /opt/lesskey

# -----------------------libreoffice-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout libreoffice-still

# -------------------------locale--------------------------
# edit /etc/locale.conf to set what locale you want to use for what
# edit /etc/locale.gen to make that locale generate
sudo locale-gen # generate locales
reboot
locale # check locale health

# -------------------------lolcat--------------------------
sudo pacman -S lolcat

# -------------------------lutris--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout lutris wine-gecko winetricks gamemode lib32-gamemode vkd3d lib32-vkd3d lib32-gnutls
yay -Sa --needed --disable-download-timeout dxvk-bin lib32-faudio

# ----------------------lxappearance-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout lxappearance qt5ct

# -------------------------lychee--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout lychee

# -------------------------mapscii-------------------------
yay -Sa --needed --disable-download-timeout nodejs-mapscii

# ------------------------mapscii!-------------------------
yay -Rns nodejs-mapscii
rm -fr ~/.mapscii

# --------------------------mdpls--------------------------
# yay -Sa --needed --disable-download-timeout --noconfirm mdpls-git
cargo install --git https://github.com/euclio/mdpls

# ------------------------minecraft------------------------
# https://github.com/Diegiwg/PrismLauncher-Cracked
# into ~/iwm/dls/runs/PrismLauncher.AppImage
# and then you get the desktop entry to launch it

# ---------------------------mpv---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout mpv
sudo pacman -S --needed --noconfirm --disable-download-timeout mpv-mpris
mkdir -p ~/.config/mpv
ln -sf ~/fes/dot/mpv/input.conf ~/.config/mpv
ln -sf ~/fes/dot/mpv/mpv.conf ~/.config/mpv
ln -s ~/fes/dot/mpv/scripts ~/.config/mpv
xdg-mime default mpv.desktop video/webm
xdg-mime default mpv.desktop video/mp4
xdg-mime default mpv.desktop video/x-matroska
xdg-mime default mpv.desktop application/octet-stream

# -------------------------neovide-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout neovide
set -Ux NEOVIDE_FORK false

# --------------------------neru---------------------------
stew install y3owk1n/neru
mkdir -p ~/.config/neru/
ln -sf ~/fes/dot/neru.toml ~/.config/neru/config.toml
neru completion fish >~/.config/fish/completions/neru.fish

# --------------------------niri---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout niri
sudo pacman -S --needed --noconfirm --disable-download-timeout xdg-desktop-portal-gtk xdg-desktop-portal-gnome gnome-keyring libdisplay-info
sudo pacman -S --needed --noconfirm --disable-download-timeout clang # for building from source
# TODO: remake to just be a directory symlink, which contains a symlink of config.kdl → niri.kdl
for file in ~/fes/dot/niri/*.kdl
    ln -sf $file ~/.config/niri/(path basename $file)
end
ln -sf ~/fes/dot/niri.kdl ~/.config/niri/config.kdl
mkdir -p ~/.config/systemd/user/niri.service.wants
niri completions fish >~/.config/fish/completions/niri.fish

# ---------------------------nom---------------------------
# yay -Sa --needed --disable-download-timeout nom
stew install guyfedwards/nom
mkdir -p ~/.config/nom
ln -sf ~/fes/dot/nom.yml ~/.config/nom/config.yml
ln -sf ~/fes/jiro/nom.db ~/.config/nom/nom.db

# -------------------------nushell-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout nushell
ln -sf ~/fes/dot/nu/nonf.nu ~/.config/nushell/config.nu
rm -fr ~/.config/nushell/scripts
ln -s ~/fes/dot/nu/lvoc ~/.config/nushell/scripts
sudo ln -s ~/fes/eva/nu /usr/local/bin/nu
# in nushell
plugin add /usr/bin/nu_plugin_formats
plugin add /usr/bin/nu_plugin_gstat

# --------------------------nvim---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout neovim luarocks
trash-put ~/.config/nvim
mkdir -p ~/.config/nvim
for file in ~/fes/dot/!nvim/*
    ln -sf $file ~/.config/nvim
end
for file in ~/fes/dot/!nvim/.*
    ln -sf $file ~/.config/nvim
end

# ------------------------oculante-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout oculante

# --------------------------ouch---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout ouch

# ---------------------------ov----------------------------
stew install noborus/ov
sudo ln -f ~/.local/bin/ov /usr/bin/ov
ov --completion fish >~/.config/fish/completions/ov.fish
mkdir -p ~/.config/ov
ln -sf ~/fes/dot/ov.yaml ~/.config/ov/config.yaml
set -Ux PAGER ov
set -Ux SYSTEMD_PAGERSECURE true
set -Ux SYSTEMD_PAGER ov

# --------------------------yay---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout yay
mkdir -p ~/.config/yay
ln -sf ~/fes/dot/yay.conf ~/.config/yay/yay.conf

# --------------------------picom--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout picom
mkdir -p ~/.config/picom
ln -sf ~/fes/dot/picom.conf ~/.config/picom/picom.conf

# ---------------------------pik---------------------------
cargo binstall -y pik
mkdir -p ~/.config/pik
ln -sf ~/fes/dot/pik.toml ~/.config/pik/config.toml

# --------------------------pipes--------------------------
# visual lines going all over the screen
yay -Sa --needed --disable-download-timeout bash-pipes

# ------------plants vs zombies 2 reflourished-------------
yay -Sa --needed --disable-download-timeout waydroid
sudo waydroid init
sudo systemctl start waydroid-container

# --------------------------pqiv---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout pqiv

# -------------------------privoxy-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout privoxy
sudo -E helix /etc/privoxy/config
# forward-socks5 / username:password@address:port .
sudo systemctl enable --now privoxy
# you should now get http://127.0.0.1:8118
# which you can check is working as the relay with:
curl --proxy http://127.0.0.1:8118 https://httpbin.org/ip

# -----------------------proxychains-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout proxychains-ng
sudo -E helix /etc/proxychains.conf
# add at the end
# socks5 address port user password

# -----------------------postgresql------------------------
sudo pacman -S postgresql
ln -sf ~/fes/dot/psqlrc ~/.psqlrc
sudo -iu postgres initdb -D /var/lib/postgres/data
sudo systemctl start postgresql
sudo systemctl enable postgresql
sudo usermod -aG postgres $USER
sudo setfacl -R -m u:axlefublr:rwx /var/lib/postgres/data
nvim /var/lib/postgres/data/postgresql.conf # listen_addresses = '*'
sudo sed -i '/^host/s/ident/md5/' /var/lib/postgres/data/pg_hba.conf
sudo sed -i '/^local/s/peer/trust/' /var/lib/postgres/data/pg_hba.conf
echo "host all all 0.0.0.0/0 md5" | sudo tee -a /var/lib/postgres/data/pg_hba.conf
sudo setfacl -R -x u:axlefublr /var/lib/postgres/data
sudo systemctl restart postgresql
sudo ufw allow 5432/tcp
sudo touch /var/lib/postgres/.psql_history
sudo chown postgres:postgres /var/lib/postgres/.psql_history
psql -U postgres -c "ALTER USER postgres PASSWORD '$(read -sP 'enter your password: ')'"
cd ~/Documents
curl -O https://www.postgresqltutorial.com/wp-content/uploads/2019/05/dvdrental.zip
unzip dvdrental.zip
rm -fr dvdrental.zip
psql -U postgres -c 'CREATE DATABASE dvdrental;'
pg_restore -U postgres --dbname=dvdrental --verbose dvdrental.tar
rm -fr dvdrental.tar
psql -U postgres -d dvdrental -c 'SELECT count(*) FROM film;' -c 'SELECT version();'
# set -Ux PGDATABASE dvdrental
# set -Ux PGUSER postgres

sudo systemctl disable postgresql

# --------------------------pueue--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout pueue
systemctl --user enable --now pueued
ln -sf ~/fes/dot/pueue.yml ~/.config/pueue/pueue.yml
pueue group add network -p 1
pueue group add cpu -p 1

# ---------------------------pup---------------------------
stew install ericchiang/pup

# --------------------------qalc---------------------------
sudo pacman -S libqalculate

# -----------------------qbittorrent-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout qbittorrent
xdg-mime default qbittorrent.desktop application/x-bittorrent

# -------------------------qrtool--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout qrtool
qrtool --generate-completion fish >~/.config/fish/completions/qrtool.fish

# -----------------------quickshell------------------------
# google-breakpad, a dependency of quickshell, brings in the dump_syms
yay -Rns dump_syms
sudo pacman -S --needed --noconfirm --disable-download-timeout qt5-imageformats qt5-multimedia qt5-connectivity
sudo pacman -S --needed --noconfirm --disable-download-timeout quickshell
# yay -Sa --needed --disable-download-timeout google-breakpad-git quickshell-git
# create empty .qmlls.ini file next to the shell.qml file
rm -fr ~/.config/quickshell
ln -s ~/fes/dot/qs ~/.config/quickshell
touch ~/fes/dot/qs/.qmlls.ini

# -----------------------radeon-gpu------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout amdvlk lib32-amdvlk vulkan-tools vulkan-radeon lib32-vulkan-radeon radeontop
# in `lspci -k`, "kernel driver in use" should be amdgpu
# if it's not, do the following:
sudo -E helix /boot/grub/grub.cfg
# append the line that starts with `linux` (on the first entry; the one that's booted) with:
# radeon.si_support=0 amdgpu.si_support=1
# radeon.cik_support=0 amdgpu.cik_support=1
# after rebooting with these in play, `lspci -k` should now display the amdgpu driver

# sudo pacman -S --needed --noconfirm --disable-download-timeout corectrl

# -------------------------ratbagd-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout libratbag
systemctl enable --now ratbagd.service
sudo pacman -S --needed --noconfirm --disable-download-timeout piper

# ------------------------reflector------------------------
sudo -E helix /etc/xdg/reflector/reflector.conf # change --latest 5 → 20
sudo cp /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak # backup mirrorlist
sudo reflector @/etc/xdg/reflector/reflector.conf # regenerate mirrors

# -------------------------repgrep-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout repgrep

# -------------------------reptyr--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout reptyr

# -------------------------ripdrag-------------------------
cargo binstall -y ripdrag

# --------------------------rnote--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout rnote

# --------------------------rofi---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout rofi-wayland
mkdir -p ~/.config/rofi
ln -sf ~/fes/dot/rofi.rasi ~/.config/rofi/config.rasi
sudo ln -sf /usr/bin/rofi /usr/bin/dmenu

# ------------------------rofimoji-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout rofimoji

# -----------------------rustmission-----------------------
# fails to compile normally due to openssl version mismatch
# so, grab the already working binary attached *annoyingly* to the 0.5.0 release
ln -sf ~/.config/rustmission/config.toml ~/fes/dot/rustmission/rustmission.toml
ln -sf ~/.config/rustmission/keymap.toml ~/fes/dot/rustmission/keymission.toml

# --------------------------satty--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout satty
sudo pacman -S --needed --noconfirm --disable-download-timeout gtk4-layer-shell # for layer shell impl by shiba
cd ~/fes/ork
gh repo clone Axlefublr/Satty
x i
# you keep all the extraneous bullshit of satty from the package, but use the custom built binary in ~/fes/eva
mkdir -p ~/.config/satty
ln -sf ~/fes/dot/satty.toml ~/.config/satty/config.toml
systemctl --user enable --now ~/fes/dot/systemd/satty.service

# ---------------------------scc---------------------------
stew install boyter/scc

# ------------------------screenkey------------------------
sudo pacman -S screenkey
sudo ln -sf ~/fes/dot/desktop/screenkey.desktop /usr/share/applications

# -----------------------scriptisto------------------------
cargo binstall -y scriptisto

# ---------------------------sd----------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout sd

# --------------------------sddm---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout sddm
sudo systemctl enable --now sddm
sudo mkdir -p /etc/sddm.conf.d
sudo -E helix /etc/sddm.conf.d/autologin.conf
# [Autologin]
# User=axlefublr
# Session=niri

# --------------------------serpl--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout serpl
yay -Sa --needed --disable-download-timeout ast-grep-bin
mkdir -p ~/.config/serpl
ln -sf ~/fes/dot/serpl.yml ~/.config/serpl/serpl.yml

# ------------------------sidebery-------------------------
cd ~/fes/ork
gh repo clone Axlefublr/sidebery
cd ~/fes/ork/sidebery
d i
# the extension .zip is now in ~/fes/eva (although it already is in theory)
# about:debugging → This Firefox → Temporary Extensions → Load Temporary Add-on
# point it at the zip
# it claims to be temporary, but it stays like this forever
# if you want to reload to a new version, there's a button for that in the same menu

# --------------------------skim---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout skim
sk --shell fish >~/.config/fish/completions/sk.fish
set -Ux SKIM_DEFAULT_COMMAND 'fd .'
set -Ux SKIM_DEFAULT_OPTIONS --reverse

# -----------------------snowmachine-----------------------
uv tool install snowmachine

# ------------------------speedtest------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout speedtest-cli

# -------------------------spotify-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout spotify-launcher

# --------------------------stash--------------------------
cargo install --git https://github.com/notashelf/stash
systemctl --user enable --now ~/fes/dot/systemd/clipboard-stash.service

# --------------------------steam--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout steam-native-runtime
# run the thing via env to set DISPLAY and to unset http_proxy, https_proxy, all_proxy
sudo -E helix /usr/share/applications/steam-native.desktop

# ------------------------stress-ng------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout stress-ng
stress-ng --cpu-method matrixprod --cpu 8

# --------------------------sttr---------------------------
indeed.rs -u ~/fes/dot/egetables -- '-a tar.gz -a ^sbom.json https://github.com/abhimanyu003/sttr'
eget (string split ' ' -- (tail -n 1 ~/fes/dot/egetables))

# ------------------------swapfile-------------------------
sudo fallocate -l 7G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
swapon --show
free -h
sudo -E helix /etc/fstab # /swapfile none swap sw 0 0
cat /proc/sys/vm/swappiness # check how aggressive swap is
sudo sysctl vm.swappiness=100
sudo -E helix /etc/sysctl.d/99-swappiness.conf # vm.swappiness=100

cat /sys/module/zswap/parameters/enabled # check if zswap is enabled. Y means it is. should already be by default

sudo mkdir -p /etc/systemd/system/-.slice.d/
sudo -E helix /etc/systemd/system/-.slice.d/oomd.conf
# [Slice]
# ManagedOOMSwap=kill

cat /etc/systemd/oomd.conf # check default ManagedOOMPressureLimit and ManagedOOMPressureDuration
# I don't touch them because I don't understand them well enough

sudo mkdir -p /etc/systemd/system/user@.service.d/
sudo -E helix /etc/systemd/system/user@.service.d/oomd.conf
# [Service]
# ManagedOOMMemoryPressure=kill
sudo systemctl daemon-reload
sudo systemctl enable --now systemd-oomd.service

# ------------------------swapfile!------------------------
sudo swapoff /swapfile
sudo rm /swapfile

# -------------------------swappy--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout swappy

# -------------------------swaybg--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout swaybg
ln -sf ~/fes/dot/swaybg/swaybg.service ~/.config/systemd/user/swaybg.service
mkdir -p ~/.config/systemd/user/swaybg.service.d
ln -sf ~/fes/dot/swaybg/swaybg.systemd ~/.config/systemd/user/swaybg.service.d/mine.conf
systemctl --user enable --now swaybg.service

# -------------------------swayimg-------------------------
mkdir -p ~/.local/share/applications/
xdg-mime default swayimg.desktop image/svg+xml
xdg-mime default swayimg.desktop image/png
xdg-mime default swayimg.desktop image/jpeg
xdg-mime default swayimg.desktop image/gif
xdg-mime default swayimg.desktop image/webp
xdg-mime default swayimg.desktop image/avif
mkdir -p ~/.config/swayimg
ln -sf ~/fes/dot/swayimg/swayimg.lua ~/.config/swayimg/init.lua

# --------------------------swww---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout awww
systemctl --user enable --now ~/fes/dot/systemd/swww.service

# ------------------------syncthing------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout syncthing
systemctl --user enable --now syncthing.service

# -------------------------systemd-------------------------
mkdir -p ~/.config/systemd/user

not test -f /usr/lib/systemd/system-sleep/suspend-handler.fish && sudo ln -f ~/fes/dot/systemd/suspend-handler.fish /usr/lib/systemd/system-sleep/suspend-handler.fish

systemctl --user link ~/fes/dot/systemd/minute.service
systemctl --user enable --now ~/fes/dot/systemd/minute.timer

systemctl --user link ~/fes/dot/systemd/daily.service
systemctl --user enable --now ~/fes/dot/systemd/daily.timer

systemctl --user link ~/fes/dot/systemd/ten-minutes.service
systemctl --user enable --now ~/fes/dot/systemd/ten-minutes.timer

# systemctl --user link ~/fes/dot/systemd/wake.service
# systemctl --user enable --now ~/fes/dot/systemd/wake.path

systemctl --user link ~/fes/dot/systemd/frizz.service
systemctl --user enable --now ~/fes/dot/systemd/frizz.path

systemctl --user link ~/fes/dot/systemd/download-drop.service
systemctl --user enable --now ~/fes/dot/systemd/download-drop.path

systemctl --user link ~/fes/dot/systemd/krita-config.service
systemctl --user enable --now ~/fes/dot/systemd/krita-config.path

systemctl --user enable --now ~/fes/dot/systemd/axleizer.service

systemctl --user link ~/fes/dot/systemd/wallpaper.service
systemctl --user enable --now ~/fes/dot/systemd/wallpaper.timer

systemctl --user enable --now ~/fes/dot/systemd/mandb.service

systemctl --user enable --now ~/fes/dot/systemd/task-scheduler-intermediary.service

# -------------------systemd-manager-tui-------------------
cargo binstall -y systemd-manager-tui

# ------------------------telegram-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout telegram-desktop

# -----------------------television------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout television

# ---------------------termfilechooser---------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout xdg-desktop-portal-gtk
yay -Sa --needed --disable-download-timeout xdg-desktop-portal-termfilechooser-git
fish_add_path /usr/lib
set -Ux TERMCMD foot
set -Ux GDK_DEBUG portals
set -Ux GTK_USE_PORTAL 1
mkdir -p ~/.config/xdg-desktop-portal-termfilechooser
ln -sf ~/fes/dot/termfilechooser/config ~/.config/xdg-desktop-portal-termfilechooser/config
sudo mkdir -p /usr/local/share/xdg-desktop-portal-termfilechooser
sudo ln -sf ~/fes/dot/termfilechooser/yazi-wrapper.sh /usr/local/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
mkdir -p ~/.config/xdg-desktop-portal
ln -sf ~/fes/dot/termfilechooser/portals.conf ~/.config/xdg-desktop-portal/portals.conf
systemctl --user restart xdg-desktop-portal.service
systemctl --user restart xdg-desktop-portal-termfilechooser.service
# for firefox
# widget.use-xdg-desktop-portal.file-picker 1
# middlemouse.paste

# ------------------------termframe------------------------
cargo install --locked --git https://github.com/pamburus/termframe.git
mkdir -p ~/.config/termframe
ln -sf ~/fes/dot/termframe.toml ~/.config/termframe/config.toml

# -----------------------termpicker------------------------
stew install ChausseBenjamin/termpicker

# --------------------------tewi---------------------------
uv tool install tewi-transmission

# -------------------------tiptop--------------------------
uv tool install tiptop

# -------------------------todoist-------------------------
# https://www.todoist.com/downloads/linux because the aur packages were infiniholding
rsync ~/wlx/Todoist*.AppImage ~/fes/eva/appimg/Todoist.AppImage

# -----------------------traceroute------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout traceroute

# -----------------------transg-tui------------------------
cargo install --git https://github.com/PanAeon/transg-tui

# ----------------------transmission-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout transmission-cli
ln -sf ~/fes/dot/transmission/transmission.json ~/.config/transmission-daemon/settings.json
systemctl --user enable --now ~/fes/dot/transmission/transmission.service

# ------------------------tridactyl------------------------
# :nativeinstall
# to copy the command to execute
mkdir -p ~/.config/tridactyl
ln -f ~/fes/dot/tridactyl ~/.config/tridactyl/tridactylrc

# -------------------------ttyper--------------------------
sudo pacman -S ttyper
ln -sf ~/.local/share/magazine/U ~/.config/ttyper/language/uclanr

# -------------------------tuisky--------------------------
cargo binstall -y tuisky

# -------------------------twemoji-------------------------
yay -Sa --needed --disable-download-timeout ttf-twemoji
sudo ln -sf /usr/share/fontconfig/conf.avail/75-twemoji.conf /etc/fonts/conf.d/75-twemoji.conf

# ---------------------------tz----------------------------
indeed.rs -u ~/fes/dot/egetables -- '-a .tar.gz https://github.com/oz/tz'
eget (string split ' ' -- (tail -n 1 ~/fes/dot/egetables))

# ------------------------unimatrix------------------------
yay -Sa --needed --disable-download-timeout unimatrix-git

# -----------------------url-cleaner-----------------------
cargo binstall -y url-cleaner

# -------------------------ventoy--------------------------
yay -Sa --needed --disable-download-timeout ventoy-bin
ventoygui # to install ventoy onto a usb stick

# -------------------------vesktop-------------------------
#> privoxy
yay -Sa --needed --disable-download-timeout electron37-bin
yay -Sa --needed --disable-download-timeout vesktop-bin
sudo -E helix /usr/share/applications/vesktop.desktop
# ELECTRON_ENABLE_WAYLAND=1 OZONE_PLATFORM=wayland vesktop --proxy-server=127.0.0.1:8118 --ozone-platform=wayland

# --------------------------vimiv--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout vimiv

# -------------------------vscode--------------------------
mkdir -p ~/.config/Code/User
ln -sf ~/fes/dot/vscode/settings.jsonc ~/.config/Code/User/settings.json
ln -sf ~/fes/dot/vscode/keybindings.jsonc ~/.config/Code/User/keybindings.json
# Needed for the CSS & JS extension
sudo chown -R $(whoami) $(which code)
sudo chown -R $(whoami) /opt/visual-studio-code

# -------------------------waybar--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout waybar
sudo pacman -S --needed --noconfirm --disable-download-timeout otf-font-awesome
mkdir -p ~/.config/waybar
ln -sf ~/fes/dot/waybar/waybar.jsonc ~/.config/waybar/config.jsonc
ln -sf ~/fes/dot/waybar/waybar.css ~/.config/waybar/style.css
ln -sf /usr/lib/systemd/user/waybar.service ~/.config/systemd/user/niri.service.wants/waybar.service
mkdir -p ~/.config/systemd/user/waybar.service.d
ln -sf ~/fes/dot/waybar/waybar.systemd ~/.config/systemd/user/waybar.service.d/mine.conf
systemctl --user link ~/fes/dot/waybar/waybar-config.service
systemctl --user enable --now ~/fes/dot/waybar/waybar-config.path

# -------------------------waytext-------------------------
cd ~/fes/ork
gh repo clonef https://github.com/jeffa5/waytext
cd waytext
make build
make install

# --------------------------wlosd--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout python cairo pkgconf gobject-introspection gtk4 gcc gtk4-layer-shell python-gobject
uv tool install wlosd

# -----------------------wayscriber------------------------
yay -Sa --needed --disable-download-timeout wayscriber-bin
systemctl --user enable --now wayscriber.service
ln -sf ~/fes/dot/wayscriber.toml ~/.config/wayscriber/config.toml

# -------------------------webcord-------------------------
yay -Sa --needed --disable-download-timeout webcord-bin

# -----------------------wf-recorder-----------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout wf-recorder

# --------------------------whois--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout whois

# -------------------------wlclock-------------------------
cd ~/fes/ork
gh repo clone Axlefublr/wlclock
mkdir build
cd build
cmake ..
make
rsync ./wlclock ~/fes/eva

# ------------------------wl-kbptr-------------------------
yay -Sa --needed --disable-download-timeout wl-kbptr
mkdir -p ~/.config/wl-kbptr
ln -sf ~/fes/dot/wlkbptr.ini ~/.config/wl-kbptr/config

# ---------------------------wob---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout wob

# -------------------------woomer--------------------------
# dependencies are still needed for runtime, despite this being in binaries
sudo pacman -S --needed --noconfirm --disable-download-timeout glfw-wayland glfw
cd ~/fes/ork
gh repo clonef https://github.com/coffeeispower/woomer
cd woomer
rs bin message

# --------------------------wooz---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout meson ninja cmake wayland-protocols
cd ~/fes/ork
gh repo clonef https://github.com/negrel/wooz
cd wooz
export CFLAGS="-O3"
meson build
ninja -C build
cp -f ./build/wooz ~/fes/eva/wooz

# ---------------------------wtf---------------------------
# “wtf is curl” — quickly explains a rRam
yay -Sa --needed --disable-download-timeout wtf

# ----------------------------x----------------------------
ln -sf ~/fes/dot/x11/xresources ~/.Xresources
ln -sf ~/fes/dot/x11/.XCompose ~/.XCompose
set -Ux XMODIFIERS @im=none

# -------------------------xremap--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout xremap-wlroots-bin
sudo usermod -aG input $USER
sudo usermod -aG video $USER
echo 'KERNEL=="uinput", GROUP="input", MODE="0660"' | sudo tee /etc/udev/rules.d/99-uinput.rules

# -------------------xwayland-satellite--------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout xwayland-satellite

# --------------------------yazi---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout yazi
rm -fr ~/.config/yazi
ln -s ~/fes/dot/yazi ~/.config
# ya pkg add yazi-rs/plugins:jump-to-char
# ya pkg add Ape/open-with-cmd
# ya pkg add KKV9/compress
ya pkg add yazi-rs/plugins:toggle-pane
ya pkg add yazi-rs/plugins:types
ya pkg add lpanebr/yazi-plugins:first-non-directory
ya pkg add yazi-rs/plugins:smart-enter
ya pkg add ndtoan96/ouch
cargo binstall -y resvg

# -------------------------ydotool-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout ydotool
systemctl --user enable --now ydotool.service

# -------------------------yt-dlp--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout yt-dlp yt-dlp-ejs
sudo pacman -S --needed --noconfirm --disable-download-timeout python-mutagen
sudo pacman -S --needed --noconfirm --disable-download-timeout deno # for solving js challenges
mkdir -p ~/.config/yt-dlp
ln -sf ~/fes/dot/yt-dlp.conf ~/.config/yt-dlp/config
# follow this guide https://github.com/yt-dlp/yt-dlp/wiki/Extractors#exporting-youtube-cookies
# use this extension https://addons.mozilla.org/en-US/firefox/addon/cookies-txt/
# to download cookies for current site; one for the default youtube account into ~/fes/zufi/cookies.txt
# and the other for the other youtube account, into ~/fes/zufi/cookies.purple.txt

# -------------------------zathura-------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout zathura
sudo pacman -S --needed --noconfirm --disable-download-timeout zathura-pdf-mupdf
mkdir -p ~/.config/zathura
ln -sf ~/fes/dot/zathura ~/.config/zathura/zathurarc
xdg-mime default org.pwmt.zathura.desktop application/pdf

# ---------------------------zen---------------------------
yay -Sa --needed --disable-download-timeout zen-browser-bin

# --------------------------zola---------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout zola

# --------------------------zoom---------------------------
yay -Sa --needed --disable-download-timeout zoom

# -------------------------zoxide--------------------------
sudo pacman -S --needed --noconfirm --disable-download-timeout zoxide
set -Ux _ZO_FZF_OPTS '--layout default --height 100%'
set -Ux _ZO_EXCLUDE_DIRS "$HOME:$HOME/fes/mdw/*:$HOME/fes/tiq/*"
set -Ux _ZO_MAXAGE 30000
