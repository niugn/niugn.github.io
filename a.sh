#!/bin/bash
set -e

lsblk
cfdisk /dev/sda
mkfs.ext4 /dev/sda1
mount /dev/sda1 /mnt 
pacstrap -K /mnt base linux grub fastfetch
genfstab -U /mnt >> /mnt/etc/fstab

echo 'set -e' > /mnt/a.sh
echo 'passwd' >> /mnt/a.sh
echo 'grub-install --target=i386-pc /dev/sda' >> /mnt/a.sh
echo 'grub-mkconfig -o /boot/grub/grub.cfg' >> /mnt/a.sh
chmod 777 /mnt/a.sh

arch-chroot /mnt /a.sh
rm -f /mnt/a.sh
umount -R /mnt
reboot
