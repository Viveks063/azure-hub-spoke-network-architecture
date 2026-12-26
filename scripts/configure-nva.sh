#!/bin/bash
set -euo pipefail
# Dedicated lab NVA only. Disable forwarding before changing policy.
sysctl -w net.ipv4.ip_forward=0
install -d -m 700 /etc/iptables
cat > /etc/iptables/nva.rules <<'RULES'
*filter
:INPUT ACCEPT [0:0]
:FORWARD DROP [0:0]
:OUTPUT ACCEPT [0:0]
-A FORWARD -m conntrack --ctstate INVALID -j DROP
-A FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A FORWARD -s 10.120.0.0/24 -d 10.110.0.0/24 -p tcp --dport 8080 -m conntrack --ctstate NEW -j ACCEPT
-A FORWARD -s 10.120.0.0/24 -d 10.110.0.0/24 -p tcp --dport 5432 -j DROP
COMMIT
RULES
chmod 600 /etc/iptables/nva.rules
iptables-restore --test /etc/iptables/nva.rules
printf 'net.ipv4.ip_forward = 0\n' > /etc/sysctl.d/99-nva-forwarding.conf
cat > /etc/systemd/system/nva-firewall.service <<'UNIT'
[Unit]
Description=Fail-closed lab NVA
After=systemd-sysctl.service
Before=network-pre.target
Wants=network-pre.target
[Service]
Type=oneshot
ExecStartPre=/usr/sbin/sysctl -w net.ipv4.ip_forward=0
ExecStart=/usr/sbin/iptables-restore /etc/iptables/nva.rules
ExecStart=/usr/sbin/sysctl -w net.ipv4.ip_forward=1
ExecStop=/usr/sbin/sysctl -w net.ipv4.ip_forward=0
RemainAfterExit=yes
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable nva-firewall.service
systemctl restart nva-firewall.service
iptables -S FORWARD
