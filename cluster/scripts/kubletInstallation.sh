#!/bin/bash
#

# sudo apt-get update
# sudo rm -rf /etc/apt/keyrings/kubernetes-apt-keyring.gpg
# curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.34/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

# rm -rf /etc/apt/sources.list.d/kubernetes.list

# echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.34/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list

sudo apt-get update
sudo apt-get install -y kubelet kubeadm kubectl
sudo apt-mark hold kubelet kubeadm kubectl

# Not turning on the kubelet, because, turning it on now will now be useless as there is no configurations specified, editing the kubelet.service in future is what is recommended.
# sudo systemctl enable --now kubelet
