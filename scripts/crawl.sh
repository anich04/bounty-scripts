#!/usr/bin/env bash
set -euo pipefail

DOMAIN="$1"
OUT="/root/recon-output/$DOMAIN/crawl"
mkdir -p "$OUT"

katana -u "https://$DOMAIN" -d 5 -o "$OUT/katana.txt"
echo "https://$DOMAIN" | hakrawler -depth 5 -plain > "$OUT/hakrawler_plain.txt"
echo "$DOMAIN" | waybackurls > "$OUT/wayback.txt"
echo "$DOMAIN" | gau >> "$OUT/gau.txt"

cat "$OUT/"*.txt | sort -u > "$OUT/all-urls.txt"
