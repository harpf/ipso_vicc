#!/usr/bin/env bash
set -euo pipefail

IMAGE_TAG=${1:-"registry.local/coder/workspace-dotnet-pwsh:1.0"}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="${SCRIPT_DIR}/../docker/workspace"

echo "[INFO] Building workspace image: ${IMAGE_TAG}"
cd "${WORKSPACE_DIR}"

docker build -t "${IMAGE_TAG}" .

echo "[INFO] Image built successfully:"
docker images "${IMAGE_TAG}"
