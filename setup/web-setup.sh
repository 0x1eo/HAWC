#!/bin/bash

# Install Docker Compose for testing purposes
apt install docker.io docker-compose -y

# Enable and start Docker
systemctl enable --now docker

# Pull the images for a faster deployment
docker-compose --project-directory /scripts/ pull
docker pull ubuntu:latest