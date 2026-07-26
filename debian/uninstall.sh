#!/bin/bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then echo "[ERROR] Run as root"; exit 1; fi
echo "[INFO] Removing Grafana..."
systemctl disable --now grafana-server 2>/dev/null || true
apt-get purge -y grafana && apt-get autoremove -y
rm -f /etc/apt/sources.list.d/grafana.list /etc/apt/keyrings/grafana.gpg
echo "[OK] Grafana removed."