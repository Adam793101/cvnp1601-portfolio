#!/bin/bash
# Author: Adam Mohamed
# Date: 2026-12-21
# Purpose: Record disk usage for scheduled monitoring.
# Usage: bash ~/scripts/disk_report.sh

STAMP=$(date +"%Y-%m-%d %H:%M:%S")
LOG="/home/adam793m21/logs/disk_report.log"

# ensure the log directory exists before writing
mkdir -p "$(dirname "$LOG")" || exit 1

# append entries to preserve previous reports
echo "[$STAMP] Disk Report Start" >> "$LOG" || exit 1

# record disk usage and handle command failure
if ! df -h >> "$LOG"; then
    echo "ERROR: Disk report failed" >&2
    exit 1
fi

# record successful completion for log verification
echo "[$(date +"%Y-%m-%d %H:%M:%S")] Disk Report Complete" >> "$LOG" || exit 1
