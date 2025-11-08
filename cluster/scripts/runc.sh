#!/bin/bash


RUNC_VERSION=1.3.2
CNI_VERSION=1.8.0

sudo apt install wget -y

wget https://github.com/opencontainers/runc/releases/download/v$RUNC_VERSION/runc.amd64 -O runc.amd64

sudo install -mC 755 runc.amd64 /usr/local/sbin/runc

# CNI Plugin Installation

wget https://github.com/containernetworking/plugins/releases/download/v$CNI_VERSION/cni-plugins-linux-amd64-v$CNI_VERSION.tgz -O cni-plugins-linux-amd64-v$CNI_VERSION.tgz

sudo tar -xzvf cni-plugins-linux-amd64-v$CNI_VERSION.tgz -C /opt/cni/bin 
which runc


# enabling port forwarding for CNI communication
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.ipv4.ip_forward = 1
EOF

sudo sysctl --system
