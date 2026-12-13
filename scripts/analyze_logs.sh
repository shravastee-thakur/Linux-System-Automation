#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=/dev/null
source "./config.env"

echo "=== Log Analysis ($(date +'%Y-%m-%d %H:%M:%S')) ==="

if [[ ! -f "$LOG_FILE" ]]; then
  echo "[ERROR] Log file not found: $LOG_FILE" >&2
  exit 1
fi

# 1. Count 500 Errors
ERROR_COUNT=$(grep -c " 500$" "$LOG_FILE" || true)
if [[ "$ERROR_COUNT" -ge "$ERROR_THRESHOLD" ]]; then
  echo "[WARNING] 500 Errors: ${ERROR_COUNT} (Threshold: ${ERROR_THRESHOLD})"
else
  echo "[OK]      500 Errors: ${ERROR_COUNT} (Threshold: ${ERROR_THRESHOLD})"
fi

# 2. Top 3 IP Addresses
echo "[INFO]    Top 3 IP Addresses:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 3
