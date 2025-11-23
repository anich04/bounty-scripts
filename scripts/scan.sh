#!/usr/bin/env bash
set -euo pipefail

TARGET="$1"
OUT="/root/recon-output/$TARGET/scan"
mkdir -p "$OUT"

naabu -host "$TARGET" -p- -rate 5000 -o "$OUT/naabu-ports.txt"

PORTS=$(cut -d: -f2 "$OUT/naabu-ports.txt" | tr '\n' ',' | sed 's/,$//')
nmap -sV -Pn -p "$PORTS" -oA "$OUT/nmap" "$TARGET"

nikto -host "http://$TARGET" -output "$OUT/nikto.txt"
