#!/usr/bin/env bash
set -euo pipefail

# Always run from the project root (critical when triggered by cron)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# shellcheck source=/dev/null
source "./config.env"

mkdir -p "$REPORT_DIR"

# 1. Rotate any previous raw reports before generating a fresh one
./scripts/rotate_reports.sh

# 2. Generate the new timestamped report
TIMESTAMP=$(date +'%Y-%m-%d_%H-%M-%S')
REPORT_FILE="${REPORT_DIR}/report_${TIMESTAMP}.txt"

{
  echo "========================================"
  echo "  Linux System Health & Log Report"
  echo "  Generated: $(date +'%Y-%m-%d %H:%M:%S')"
  echo "========================================"
  echo ""
  ./scripts/check_health.sh
  echo ""
  ./scripts/analyze_logs.sh
} | tee "$REPORT_FILE"

echo ""
echo "[OK] Report saved to: $REPORT_FILE"
