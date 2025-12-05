#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCKER_DIR="${SCRIPT_DIR}/../docker"
COMPOSE_FILE="${DOCKER_DIR}/docker-compose.yml"

if [ ! -f "${COMPOSE_FILE}" ]; then
  echo "[ERROR] docker-compose.yml not found at ${COMPOSE_FILE}"
  exit 1
fi

echo "[INFO] Starting Coder stack via docker compose..."
cd "${DOCKER_DIR}"
docker compose pull
docker compose up -d

echo "[INFO] Current container status:"
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
