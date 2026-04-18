#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost/}"
REQUESTS="${2:-200}"

echo "Sending ${REQUESTS} requests to ${URL}"
for i in $(seq 1 "${REQUESTS}"); do
  curl -s -o /dev/null "${URL}"
done
echo "Load test completed"
