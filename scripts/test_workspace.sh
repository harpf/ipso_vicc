#!/usr/bin/env bash
set -euo pipefail

CODER_CONTAINER=${1:-"coder"}

echo "[INFO] Checking code-server version in container ${CODER_CONTAINER}..."
docker exec "${CODER_CONTAINER}" sh -lc 'code-server --version || code --version || echo "no VS Code CLI found"'

echo "[INFO] Checking PowerShell 7 availability..."
docker exec "${CODER_CONTAINER}" sh -lc 'pwsh -Command "$PSVersionTable"'

echo "[INFO] Listing work directory..."
docker exec "${CODER_CONTAINER}" sh -lc 'ls -la ~/work || echo "no work dir"'
