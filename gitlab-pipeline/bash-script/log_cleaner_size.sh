#!/usr/bin/env bash
LOG_DIR="${LOG_DIR:-/var/log/myapp}"
MAX_MB="${MAX_MB:-100}"

for f in "$LOG_DIR"/*.log; do
  [[ -e "$f" ]] || continue
  SIZE_MB=$(du -m "$f" | awk '{print $1}')
  if (( SIZE_MB > MAX_MB )); then
    TS=$(date '+%Y%m%d_%H%M%S')
    mv "$f" "$f.$TS"
    gzip "$f.$TS"
    : > "$f"
  fi
done