#!/bin/bash

source /tmp/traffic_config.sh

apt update
apt install -y wpasupplicant wireless-tools

modprobe ath9k

killall wpa_supplicant 2>/dev/null || true

ip link set $WIFI_IF down 2>/dev/null || true
ip addr flush dev $WIFI_IF
ip link set $WIFI_IF up

wpa_passphrase "$SSID" "$WIFI_PASS" > /etc/wpa_supplicant.conf

wpa_supplicant -B -i $WIFI_IF -c /etc/wpa_supplicant.conf
sleep 8

ip addr flush dev $WIFI_IF
ip addr add $CLIENT_IP/24 dev $WIFI_IF

ip route del 192.168.2.0/24 2>/dev/null || true
ip route add 192.168.2.0/24 via $GATEWAY_WIFI_IP dev $WIFI_IF

echo "Client configured"
iwconfig $WIFI_IF
iw dev $WIFI_IF link
ip a show $WIFI_IF
ip route
