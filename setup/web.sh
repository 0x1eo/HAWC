#!/bin/bash

# Mount GlusterFS on the /cluster folder
/scripts/mount-glusterfs.sh

# Create the folders for Ganglia, Apache and Cacti
mkdir -p /cluster/www/ganglia/gmetad /cluster/www/ganglia/apache
cp /scripts/ganglia/gmetad.conf /cluster/www/ganglia/gmetad/gmetad.conf
cp /scripts/ganglia/ganglia-vhost.conf /cluster/www/ganglia/apache/ganglia-vhost.conf

# Start the containers
docker-compose --project-directory /scripts/ up --build -d

