#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=/dev/null
source "./config.env"

mkdir -p "$REPORT_DIR"

TIMESTAMP=$(date +'%Y-%m-%d_%H-%M-%S')
ARCHIVE_PATH="${REPORT_DIR}/reports_${TIMESTAMP}.tar.gz"

# --- Cleanup Trap ---
cleanup() {
  local exit_code=$?
  if [[ $exit_code -ne 0 && -f "$ARCHIVE_PATH" ]]; then
    rm -f "$ARCHIVE_PATH"
    echo "[ERROR] Rotation failed (exit code $exit_code). Removed partial archive: $ARCHIVE_PATH" >&2
  fi
}
trap cleanup EXIT

echo "=== Report Rotation ($(date +'%Y-%m-%d %H:%M:%S')) ==="

# 1. Compress existing raw reports if any exist
mapfile -t REPORT_FILES < <(find "$REPORT_DIR" -maxdepth 1 -type f -name "report_*.txt")

if [[ ${#REPORT_FILES[@]} -gt 0 ]]; then
  tar -czf "$ARCHIVE_PATH" "${REPORT_FILES[@]}"
  rm -f "${REPORT_FILES[@]}"
  echo "[OK]      Archived ${#REPORT_FILES[@]} report(s) into $ARCHIVE_PATH"
else
  echo "[INFO]    No raw reports to archive."
fi

# 2. Delete archives older than RETENTION_DAYS
echo "[INFO]    Pruning archives older than ${RETENTION_DAYS} days..."
find "$REPORT_DIR" -maxdepth 1 -type f -name "reports_*.tar.gz" -mtime +"$RETENTION_DAYS" -delete
echo "[OK]      Rotation complete."
