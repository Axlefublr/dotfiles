#!/usr/bin/env fish

lsblk -f
read -lP 'ventoy partition (like /dev/sdb1):' partition
sudo mount $partition /mnt/usb/
sudo rsync ~/iwm/voe/EndeavourOS_*.iso /mnt/usb/
sudo eject /mnt/usb
loago do iso
