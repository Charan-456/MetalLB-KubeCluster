#!/bin/bash

# Run this script with root privilages
Version="2.1.4"

sudo apt install wget tar -y
wget https://github.com/containerd/containerd/releases/download/v$Version/containerd-$Version-linux-amd64.tar.gz -O containerd-$Version-linux-amd64.tar.gz

# checking if the service containerd exists, if yes, stop the service to make this update.
if sudo systemctl is-active containerd.service;
then
	sudo systemctl disable --now containerd.service
else 
	echo "Containerd is not active or not present"
fi

sudo tar --overwrite -xzvf containerd-$Version-linux-amd64.tar.gz -C /usr/local 

# confirm ctr, containerd installations
which ctr
which containerd

# now run containerd as a systemd service

sudo mkdir -p /usr/local/lib/systemd/system/
sudo wget https://raw.githubusercontent.com/containerd/containerd/main/containerd.service -O /usr/local/lib/systemd/system/containerd.service

# default configfile placed at /etc/containerd/config.toml, later on change the cgroup to systemdcgroup for kubelet compatibility.
sudo mkdir -p /etc/containerd
sudo touch /etc/containerd/config.toml

# reload daemon
sudo systemctl daemon-reload
sudo systemctl enable --now containerd
sudo systemctl status containerd
