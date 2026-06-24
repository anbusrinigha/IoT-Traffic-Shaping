#!/bin/bash

source /tmp/traffic_config.sh

ip link set $WIRED_IF up

ip addr flush dev $WIRED_IF
ip addr add $SERVER_IP/24 dev $WIRED_IF

ip route del 192.168.1.0/24 2>/dev/null || true
ip route add 192.168.1.0/24 via $GATEWAY_WIRED_IP dev $WIRED_IF

echo "Server configured"
ip a show $WIRED_IF
ip route
