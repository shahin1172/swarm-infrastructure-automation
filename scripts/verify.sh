#!/usr/bin/env bash
set -euo pipefail

MANAGER="http://192.168.56.10:8088"
WORKER="http://192.168.56.11:8088"

echo "Checking Manager endpoint..."
curl --fail --silent --show-error "$MANAGER" >/dev/null
echo "Manager: HTTP OK"

echo "Checking Worker endpoint..."
curl --fail --silent --show-error "$WORKER" >/dev/null
echo "Worker: HTTP OK"
