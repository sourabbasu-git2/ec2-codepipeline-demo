#!/usr/bin/env bash
set -euo pipefail

if systemctl is-active --quiet kafka-learning.service; then
  systemctl stop kafka-learning.service
fi
