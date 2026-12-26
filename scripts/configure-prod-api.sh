#!/bin/bash
set -euo pipefail
install -d -m 755 /opt/network-lab
printf 'Production API is healthy\n' > /opt/network-lab/index.html
systemctl stop prod-test-api.service || true
cat > /etc/systemd/system/prod-test-api.service <<'UNIT'
[Unit]
Description=Lab HTTP API
After=network-online.target
Wants=network-online.target
[Service]
User=nobody
ExecStart=/usr/bin/python3 -m http.server 8080 --bind 10.110.0.4 --directory /opt/network-lab
Restart=on-failure
NoNewPrivileges=yes
ProtectSystem=strict
ProtectHome=yes
PrivateTmp=yes
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now prod-test-api.service
