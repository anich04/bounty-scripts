#!/usr/bin/env bash
set -euo pipefail

DOMAIN="$1"
OUT="/root/recon-output/$DOMAIN/fuzz"
mkdir -p "$OUT"

WL="/opt/bounty-tools/SecLists/Discovery/Web-Content/common.txt"
TARGET="https://$DOMAIN"

python3 /opt/dirsearch/dirsearch.py -u "$TARGET" -e '*' -w "$WL" -t 40 -o "$OUT/dirsearch.txt"
ffuf -w "$WL" -u "$TARGET/FUZZ" -mc 200,301,302 -o "$OUT/ffuf" -t 40 -ac
