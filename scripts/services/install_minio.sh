#!/bin/bash

echo "🪣 Installing MinIO (S3 Compatible Storage)..."

# MinIO for ARM64 (Android usually)
# Note: upstream builds might not always play nice with Termux without proot, but usually go binary works.
# If direct binary fails, we might need to compile or use an alternative.
# Termux has a package `minio` in some repos, trying that first.

if pkg list-all | grep -q minio; then
    pkg install -y minio
else
    echo "Downloading MinIO binary for ARM64..."
    wget -O $PREFIX/bin/minio https://dl.min.io/server/minio/release/linux-arm64/minio
    chmod +x $PREFIX/bin/minio
fi

# Setup data dir
mkdir -p ~/cloud/data/minio

# Create start script
mkdir -p ~/cloud/bin
cat <<EOF > ~/cloud/bin/start-minio
export MINIO_ROOT_USER=admin
export MINIO_ROOT_PASSWORD=password123
nohup minio server ~/cloud/data/minio --console-address ":9001" > ~/cloud/logs/minio.log 2>&1 &
echo "MinIO started. Console: http://localhost:9001 (admin/password123)"
EOF
chmod +x ~/cloud/bin/start-minio

echo "✅ MinIO installed."
echo "   Start with: ~/cloud/bin/start-minio"
