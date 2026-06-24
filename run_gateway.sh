#!/bin/bash

source /tmp/traffic_config.sh

apt update
apt install -y hostapd dnsmasq wireless-tools

modprobe ath9k

mkdir -p /etc/hostapd

cat > /etc/hostapd/hostapd.conf <<EOF
interface=$WIFI_IF
driver=nl80211
logger_syslog=-1
logger_syslog_level=2
logger_stdout=-1
logger_stdout_level=2
ctrl_interface=/var/run/hostapd
ctrl_interface_group=0
ssid=$SSID
hw_mode=g
channel=$CHANNEL
beacon_int=100
dtim_period=2
max_num_sta=20
rts_threshold=-1
fragm_threshold=-1
auth_algs=1
ignore_broadcast_ssid=0
wpa=2
wpa_passphrase=$WIFI_PASS
wpa_key_mgmt=WPA-PSK
wpa_pairwise=CCMP
EOF

killall hostapd 2>/dev/null || true
killall dnsmasq 2>/dev/null || true

ip link set $WIFI_IF down 2>/dev/null || true
iw dev $WIFI_IF set type __ap
ip link set $WIFI_IF up

ip addr flush dev $WIFI_IF
ip addr add $GATEWAY_WIFI_IP/24 dev $WIFI_IF

ip link set $WIRED_IF up
ip addr flush dev $WIRED_IF
ip addr add $GATEWAY_WIRED_IP/24 dev $WIRED_IF

hostapd /etc/hostapd/hostapd.conf -B
sleep 3

echo 1 > /proc/sys/net/ipv4/ip_forward

echo "Gateway configured"
iw dev $WIFI_IF info
ip a show $WIFI_IF
ip a show $WIRED_IF
