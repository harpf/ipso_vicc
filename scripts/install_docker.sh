#!/usr/bin/env bash
set -euo pipefail

echo "[INFO] Installing Docker Engine & Compose..."

if ! command -v dnf >/dev/null 2>&1; then
  echo "[ERROR] This script is designed for RHEL/Alma/Rocky 9 (dnf). Abort."
  exit 1
fi

sudo dnf -y install yum-utils device-mapper-persistent-data lvm2

if ! sudo dnf repolist | grep -qi docker-ce; then
  echo "[INFO] Adding Docker CE repository..."
  sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
fi

sudo dnf -y install docker-ce docker-ce-cli containerd.io docker-compose-plugin

echo "[INFO] Enabling and starting Docker..."
sudo systemctl enable --now docker

echo "[INFO] Creating docker group and adding current user..."
if ! getent group docker >/dev/null 2>&1; then
  sudo groupadd docker
fi
sudo usermod -aG docker "$USER"

echo "[INFO] Docker version:"
docker version || echo "[WARN] Docker binary not yet in PATH for this shell."

echo "[INFO] Docker installation completed. You may need to log out/in to use Docker without sudo."
