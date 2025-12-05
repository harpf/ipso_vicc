#!/usr/bin/env bash
set -euo pipefail

CODER_URL=${1:-"https://coder.eu.hcnet.biz"}
CA_BUNDLE=${2:-"/opt/coder/certs/combined-ca-bundle.crt"}

if [ ! -f "${CA_BUNDLE}" ]; then
  echo "[ERROR] CA bundle not found at ${CA_BUNDLE}"
  exit 1
fi

echo "[INFO] Verifying TLS against ${CODER_URL}"
curl -v "${CODER_URL}" --cacert "${CA_BUNDLE}" -o /dev/null
echo "[INFO] TLS verification finished."
