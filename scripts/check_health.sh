#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=/dev/null
source "./config.env"

echo "=== System Health Check ($(date +'%Y-%m-%d %H:%M:%S')) ==="


# Disk Usage (%)
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [[ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]]; then
   echo "[WARNING] Disk Usage: ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%)"
else
   echo "[OK]      Disk Uage:  ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%)"
fi


# Memory Usage (%)
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f\n", $3/$2 * 100}')
if [[ "$MEMORY_USAGE" -ge "$MEM_THRESHOLD" ]]; then
   echo "[WARNING] Memory Usage: ${MEMORY_USAGE}% (Threshold: ${MEM_THRESHOLD}%)"
else
   echo "[OK]      Memory Usage: ${MEMORY_USAGE}% (Threshold: ${MEM_THRESHOLD}%)"
fi


# CPU Load
CPU_LOAD=$(awk '{print $1}' /proc/loadavg)
echo "[INFO]    CPU Load (1m avg): ${CPU_LOAD}"
