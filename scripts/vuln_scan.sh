#!/usr/bin/env bash
set -euo pipefail

DOMAIN="$1"
URLS="${2:-/root/recon-output/$DOMAIN/crawl/all-urls.txt}"
OUT="/root/recon-output/$DOMAIN/vuln"
mkdir -p "$OUT"

nuclei -l "$URLS" -t /opt/bounty-tools/nuclei-templates/ -c 50 -o "$OUT/nuclei.txt"
cat "$URLS" | dalfox pipe -o "$OUT/dalfox.txt"
python3 -m XSStrike -u "$DOMAIN" -o "$OUT/xsstrike.txt"
