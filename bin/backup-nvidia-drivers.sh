#!/bin/bash

mkdir -p ~/nvidia-backup && cd ~/nvidia-backup
for p in nvidia-open-dkms nvidia-utils lib32-nvidia-utils nvidia-settings; do
  v=$(pacman -Q "$p" | cut -d' ' -f2)
  cp /var/cache/pacman/pkg/"$p"-"$v"-*.pkg.tar.zst* . 2>/dev/null || echo "NOT IN CACHE: $p $v"
done
ls -lh

# to reinstall later:
# sudo pacman -U ~/nvidia-backup/*.pkg.tar.zst
#
# and add in `/etc/pacman.conf`
# IgnorePkg = nvidia-open-dkms nvidia-utils lib32-nvidia-utils nvidia-settings

