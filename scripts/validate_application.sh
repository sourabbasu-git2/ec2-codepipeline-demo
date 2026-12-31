#!/usr/bin/env bash
set -euo pipefail

for attempt in {1..30}; do
  if curl --fail --silent --output /dev/null --max-time 3 http://127.0.0.1:8080/api/hello; then
    exit 0
  fi
  sleep 2
done

journalctl -u kafka-learning.service -n 50 --no-pager || true
exit 1
