#!/bin/bash

apt install snmpd snmp libsnmp-dev -y

# Install Ganglia
apt install ganglia-monitor -y

# Create the /etc/ganglia directory if it doesn't exist
mkdir -p /etc/ganglia

# Copy Ganglia configuration file
cp /scripts/gmond.conf /etc/ganglia/gmond.conf

# Restart and Enable the service
systemctl restart ganglia-monitor
systemctl enable ganglia-monitor

reboot
