#!/bin/bash

# Install HAProxy, Pacemaker, Corosync and Pcs
apt install haproxy corosync pacemaker pcs -y

# Copy HAProxy and Corosync configuration files
cp /scripts/conf/corosync-haproxy.conf /etc/corosync/corosync.conf
cp /scripts/conf/haproxy.cfg /etc/haproxy/haproxy.cfg

# Start the services
systemctl enable --now corosync pacemaker pcsd

# Create the HAProxy resource
pcs resource create haproxy systemd:haproxy op monitor interval=1s

# Disable STONITH since we won't be using it
pcs property set stonith-enabled=false

# Create the VirtualIP resource
pcs resource create virtualip ocf:heartbeat:IPaddr2 ip=172.20.32.1 cidr_netmask=24 op monitor interval=1s

# Set the HAProxy resource to start with the VirtualIP resource
pcs constraint colocation add haproxy with virtualip INFINITY --force

# Set the migration threshold
pcs resource update haproxy meta migration-threshold=0
pcs resource update virtualip meta migration-threshold=0

# Restart the services
systemctl restart corosync pacemaker pcsd
