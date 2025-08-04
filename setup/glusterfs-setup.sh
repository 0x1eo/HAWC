#!/bin/bash

# instalação glusterfs
apt install glusterfs-server -y

# ativar e iniciar o serviço
systemctl enable --now glusterd

# criar o diretorio onde o glusterfs vai ser montado
mkdir -p /raid1