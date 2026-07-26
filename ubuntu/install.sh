#!/bin/bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "[ERROR] Run as root: sudo bash install.sh"
  exit 1
fi

echo "[INFO] Installing Grafana on Ubuntu..."

apt-get update -qq
apt-get install -y apt-transport-https software-properties-common wget
mkdir -p /etc/apt/keyrings
wget -q -O /etc/apt/keyrings/grafana.gpg https://apt.grafana.com/gpg.key
echo "deb [signed-by=/etc/apt/keyrings/grafana.gpg] https://apt.grafana.com stable main" \
  | tee /etc/apt/sources.list.d/grafana.list
apt-get update -qq
apt-get install -y grafana
systemctl enable --now grafana-server

echo "[OK] Grafana installed successfully."
echo "[INFO] Access: http://$(hostname -I | awk '{print $1}'):3000 (admin/admin)"