#!/bin/bash

echo "📨 Installing Kafka..."

# Kafka needs Java
pkg install -y openjdk-17

KAFKA_VERSION="3.6.1"
SCALA_VERSION="2.13"
KAFKA_DIR=~/cloud/kafka

if [ ! -d "$KAFKA_DIR" ]; then
    mkdir -p ~/cloud
    echo "Downloading Kafka $KAFKA_VERSION..."
    wget -O kafka.tgz "https://downloads.apache.org/kafka/$KAFKA_VERSION/kafka_$SCALA_VERSION-$KAFKA_VERSION.tgz"
    tar -xzf kafka.tgz -C ~/cloud
    mv ~/cloud/kafka_$SCALA_VERSION-$KAFKA_VERSION $KAFKA_DIR
    rm kafka.tgz
fi

# Create start script (Requires starting Zookeeper first, then Kafka)
mkdir -p ~/cloud/bin
cat <<EOF > ~/cloud/bin/start-kafka
# Start Zookeeper
nohup $KAFKA_DIR/bin/zookeeper-server-start.sh $KAFKA_DIR/config/zookeeper.properties > ~/cloud/logs/zookeeper.log 2>&1 &
echo "Waiting for Zookeeper..."
sleep 5

# Start Kafka
nohup $KAFKA_DIR/bin/kafka-server-start.sh $KAFKA_DIR/config/server.properties > ~/cloud/logs/kafka.log 2>&1 &
echo "Kafka started in background."
EOF
chmod +x ~/cloud/bin/start-kafka

echo "✅ Kafka installed."
echo "   Start with: ~/cloud/bin/start-kafka"
