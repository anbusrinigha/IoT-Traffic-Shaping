#!/bin/bash

source ./config.sh

echo "Copying config..."
scp ./config.sh root@$GATEWAY:/tmp/traffic_config.sh
scp ./config.sh root@$CLIENT:/tmp/traffic_config.sh
scp ./config.sh root@$SERVER:/tmp/traffic_config.sh

echo "Configuring gateway..."
ssh root@$GATEWAY 'bash -s' < run_gateway.sh

echo "Configuring server..."
ssh root@$SERVER 'bash -s' < run_server.sh

echo "Configuring client..."
ssh root@$CLIENT 'bash -s' < run_client.sh

echo "Testing Wi-Fi link..."
ssh root@$CLIENT "iw dev $WIFI_IF link"

echo "Testing client to gateway..."
ssh root@$CLIENT "ping -c 3 $GATEWAY_WIFI_IP"

echo "Testing client to server..."
ssh root@$CLIENT "ping -c 3 $SERVER_IP"

echo "Done."
