#!/bin/sh
set -eu
printf 'mount,iuse_pct\n'
while IFS= read -r mnt; do
  [ -n "$mnt" ] || continue
  pct=$(df -Pi "$mnt" | awk 'NR==2 {gsub(/%/, "", $5); print $5}')
  printf '%s,%s\n' "$mnt" "$pct"
done | sort -t, -k2,2nr