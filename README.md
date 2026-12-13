# Linux System Health & Log Monitoring Automation

A modular, production-style Bash monitoring system that checks system health, analyzes server logs for error spikes, generates timestamped reports, and rotates old archives automatically.

## Features
- **System Health Checks (`scripts/check_health.sh`):** Monitors Disk usage, RAM usage, and 1-minute CPU load average against configurable thresholds.
- **Log Analysis (`scripts/analyze_logs.sh`):** Counts HTTP `500` errors and extracts the top 3 requesting IP addresses using `grep`, `awk`, `sort`, and `uniq`.
- **Report Rotation (`scripts/rotate_reports.sh`):** Compresses previous reports into `.tar.gz` archives with `tar`, cleans up partial archives on failure via `trap`, and prunes archives older than `RETENTION_DAYS` with `find`.
- **Defensive Scripting:** All scripts enforce `set -euo pipefail`, externalize configuration in `config.env`, and pass `ShellCheck` with zero warnings.

## Project Structure
```text
linux-health-monitor/
├── config.env
├── logs/
│   └── server.log
├── scripts/
│   ├── check_health.sh
│   ├── analyze_logs.sh
│   └── rotate_reports.sh
├── run_monitor.sh
└── README.md

```
Usage
```text
chmod +x run_monitor.sh scripts/*.sh
./run_monitor.sh
```

Cron Scheduling
To run every hour automatically:
```text
0 * * * * /path/to/linux-health-monitor/run_monitor.sh >> /path/to/linux-health-monitor/reports/cron.log 2>&1
```
