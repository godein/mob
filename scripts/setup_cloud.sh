#!/bin/bash

# setup_cloud.sh
# Master script to transform Termux into a Cloud Infrastructure

echo "☁️  Initializing Termux Cloud Setup..."

# 1. Update Termux base
echo "📦 Updating repositories..."
pkg update -y && pkg upgrade -y

# 2. Install Essentials
echo "🛠️  Installing essential tools..."
pkg install -y curl wget git jq openssh procps nano termux-services

# 3. Create Data Directories
mkdir -p ~/cloud/data
mkdir -p ~/cloud/logs

# 4. Make scripts executable
chmod +x scripts/services/*.sh

# 5. Run Service Installers allowing user to choose
echo "Select services to install:"

read -p "Install PostgreSQL? (y/n) " install_pg
if [[ $install_pg == "y" ]]; then
    ./scripts/services/install_postgres.sh
fi

read -p "Install Redis? (y/n) " install_redis
if [[ $install_redis == "y" ]]; then
    ./scripts/services/install_redis.sh
fi

read -p "Install MinIO (S3)? (y/n) " install_minio
if [[ $install_minio == "y" ]]; then
    ./scripts/services/install_minio.sh
fi

read -p "Install Kafka? (y/n) " install_kafka
if [[ $install_kafka == "y" ]]; then
    ./scripts/services/install_kafka.sh
fi

echo "✅ Termux Cloud Setup Complete!"
echo "Run 'source ~/.bashrc' (or restart termux) to ensure all paths are updated."
