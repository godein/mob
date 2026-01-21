#!/bin/bash

echo "🔴 Installing Redis..."

pkg install -y redis

# Create start script
mkdir -p ~/cloud/bin
cat <<EOF > ~/cloud/bin/start-redis
redis-server --daemonize yes
echo "Redis started in background."
EOF
chmod +x ~/cloud/bin/start-redis

echo "✅ Redis installed."
echo "   Start with: ~/cloud/bin/start-redis"
