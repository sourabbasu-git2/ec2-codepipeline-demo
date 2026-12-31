#!/usr/bin/env bash
set -euo pipefail

chown springboot:springboot /opt/kafka-learning/kafka-learning.jar
systemctl daemon-reload
systemctl enable kafka-learning.service
systemctl restart kafka-learning.service
