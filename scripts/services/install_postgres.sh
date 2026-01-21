#!/bin/bash

echo "🐘 Installing PostgreSQL..."

pkg install -y postgresql

# Init DB if not exists
if [ ! -d "$PREFIX/var/lib/postgresql" ]; then
    echo "Initializing database cluster..."
    initdb "$PREFIX/var/lib/postgresql"
fi

# Create start script
mkdir -p ~/cloud/bin
cat <<EOF > ~/cloud/bin/start-postgres
pg_ctl -D "$PREFIX/var/lib/postgresql" start
EOF
chmod +x ~/cloud/bin/start-postgres

echo "✅ PostgreSQL installed."
echo "   Start with: ~/cloud/bin/start-postgres"
