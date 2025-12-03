#!/usr/bin/env bash
# log_cleaner_disk.sh
# Usage: LOG_DIR=/var/log/myapp THRESH=85 ./log_cleaner_disk.sh
set -euo pipefail

LOG_DIR="${LOG_DIR:-/var/log/myapp}"
THRESH="${THRESH:-85}"

USAGE=$(df -P "$LOG_DIR" | awk 'NR==2 {print $5}' | tr -d '%')
if (( USAGE >= THRESH )); then
  echo "Disk usage ${USAGE}% >= ${THRESH}%. Cleaning old logs in $LOG_DIR"
  find "$LOG_DIR" -type f -name "*.log.*" -mtime +7 -print -delete
  # Truncate current logs larger than 200MB
  find "$LOG_DIR" -type f -name "*.log" -size +200M -exec sh -c ': > "$1"' _ {} \;
else
  echo "Disk usage ${USAGE}% < ${THRESH}% - no cleanup required."
fi

### Schedule with cron - Edit with: crontab -e
#*/10 * * * * LOG_DIR=/var/log/myapp THRESH=85 /usr/local/bin/log_cleaner_disk.sh