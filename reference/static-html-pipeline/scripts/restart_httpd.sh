#!/bin/bash
set -euo pipefail

systemctl enable httpd
systemctl restart httpd
