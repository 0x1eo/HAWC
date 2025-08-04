#!/bin/bash

# instalção mdadm
apt install mdadm -y

# criação do raid1
mdadm --create /dev/md0 --level=1 --raid-devices=2 /dev/sdb /dev/sdc -R

# criar o sistema de arquivos
mkfs.ext4 /dev/md0
mkdir /raid1
mount /dev/md0 /raid1
echo '/dev/md127 /raid1 ext4 defaults 0 0' | tee -a /etc/fstab