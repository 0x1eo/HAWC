#!/bin/bash

mkdir -p /cluster
echo 'localhost:/storage /cluster glusterfs defaults,_netdev 0 0' | tee -a /etc/fstab
mount -a