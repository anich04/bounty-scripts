#!/usr/bin/env bash
set -euo pipefail

URL="$1"
OUT="/root/recon-output/sqlmap-$(date +%s)"
mkdir -p "$OUT"

python3 /opt/sqlmap/sqlmap.py -u "$URL" --batch --forms --level=2 --risk=1 --output-dir="$OUT"
