#!/usr/bin/env bash
set -euo pipefail

DOMAIN="$1"
OUT="/root/recon-output/$DOMAIN/api"
mkdir -p "$OUT"

kiterunner -t 20 -w /opt/bounty-tools/SecLists/Discovery/Web-Content/common.txt -o "$OUT/kiterunner.json"
