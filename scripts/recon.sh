#!/usr/bin/env bash
set -euo pipefail

DOMAIN="$1"
OUT="/root/recon-output/$DOMAIN"
mkdir -p "$OUT"

subfinder -d "$DOMAIN" -o "$OUT/subfinder.txt"
amass enum -d "$DOMAIN" -active -brute -o "$OUT/amass.txt"
findomain -t "$DOMAIN" -u "$OUT/findomain.txt"

cat "$OUT/"*.txt | sort -u > "$OUT/all-subs.txt"

httpx -l "$OUT/all-subs.txt" -silent -status-code -title -o "$OUT/httpx.txt"

cat "$OUT/all-subs.txt" | waybackurls > "$OUT/wayback.txt"
cat "$OUT/all-subs.txt" | gau >> "$OUT/gau.txt"

cat "$OUT/httpx.txt" | awk '{print $1}' | sed 's/,.*$//' | \
xargs -I% -P10 sh -c "hakrawler -u % -depth 5 >> $OUT/hakrawler.txt"

python3 -m paramspider -d "$DOMAIN" -o "$OUT/paramspider.txt"

echo "Done → $OUT"
