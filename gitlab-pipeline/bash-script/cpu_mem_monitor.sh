#!/usr/bin/env bash
# cpu_mem_monitor.sh
# Usage: ./cpu_mem_monitor.sh [interval_seconds]
set -euo pipefail

INTERVAL="${1:-5}"
ALERT_CPU="${ALERT_CPU:-85}"     # percent
ALERT_MEM="${ALERT_MEM:-85}"     # percent

while true; do
  # CPU usage (average over 1 second via top)
  CPU_USAGE="$(top -bn2 | grep "Cpu(s)" | tail -n1 | awk '{print 100 - $8}')"
  CPU_USAGE="${CPU_USAGE%.*}"

  # Memory usage
  read -r MEM_TOTAL MEM_USED <<<"$(free -m | awk '/Mem:/ {print $2, $3}')"
  MEM_PCT=$(( MEM_USED * 100 / MEM_TOTAL ))

  TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"
  echo "$TIMESTAMP | CPU: ${CPU_USAGE}% | MEM: ${MEM_PCT}%"

  if (( CPU_USAGE >= ALERT_CPU )); then
    echo "ALERT: CPU usage ${CPU_USAGE}% exceeds threshold ${ALERT_CPU}%"
  fi
  if (( MEM_PCT >= ALERT_MEM )); then
    echo "ALERT: Memory usage ${MEM_PCT}% exceeds threshold ${ALERT_MEM}%"
  fi

  sleep "$INTERVAL"
done

# Example usage:
  #./cpu_mem_monitor.sh 10 | tee -a /var/log/cpu_mem_monitor.log