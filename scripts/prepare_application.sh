#!/usr/bin/env bash
set -euo pipefail

if ! id springboot >/dev/null 2>&1; then
  useradd --system --home-dir /opt/kafka-learning --shell /sbin/nologin springboot
fi

install -d -o springboot -g springboot -m 0755 /opt/kafka-learning
