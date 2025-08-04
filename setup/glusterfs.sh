#!/bin/bash

STORAGE_DIR=/raid1
VOLUME_NAME=storage

SERVER1=192.168.32.121
SERVER2=192.168.32.122

# https://docs.gluster.org/en/latest/Install-Guide/Configure/
gluster peer probe $SERVER1
gluster peer probe $SERVER2

gluster volume create $VOLUME_NAME replica 2 $SERVER1:$STORAGE_DIR $SERVER2:$STORAGE_DIR force
gluster volume start $VOLUME_NAME