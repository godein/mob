#!/bin/bash

echo "☸️  Installing K3s (Kubernetes)..."

echo "WARNING: K3s requires ROOT and CGROUPS support on Android."
echo "If you are not rooted, this will likely fail or require 'proot-distro' with limitations."

read -p "Attempt K3s installation? (y/n) " attempt_k3s

if [[ $attempt_k3s == "y" ]]; then
    # Standard K3s install
    curl -sfL https://get.k3s.io | sh -
    
    echo "If successful, K3s is installed."
else
    echo "Skipping K3s."
fi

echo "ℹ️  Alternative: Use 'pm2' as a process manager to simulate cloud deployments for node/java apps."
pkg install -y nodejs
npm install -g pm2
