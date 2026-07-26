#!/bin/bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then echo "[ERROR] Run as root"; exit 1; fi
echo "[INFO] Removing Grafana..."
systemctl disable --now grafana-server 2>/dev/null || true
dnf remove -y grafana
rm -f /etc/yum.repos.d/grafana.repo
echo "[OK] Grafana removed."