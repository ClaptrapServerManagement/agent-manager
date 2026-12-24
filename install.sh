#!/bin/sh
# Aufruf als root: sudo sh install.sh
set -e

API_URL="http://190.168.211.181:800"

DEFAULT_NAME=$(hostname -s)
printf 'Name (Default: [%s]): ' "$DEFAULT_NAME"
read -r NAME
Name=${NAME:-$DEFAULT_NAME}

printf 'API_URL=%s\nNAME=%s\n' "$API_URL" "$NAME" > /opt/agent-manager/agent.env
chmod +x /opt/agent-manager/report.sh
cp /opt/agent-manager/deploy/*.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable agent-boot.service
systemctl enable --now agent.service

export API_URL NAME
/opt/agent-manager/report.sh ON
echo