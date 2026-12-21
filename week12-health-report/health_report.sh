#!/bin/bash
# Author: Adam Mohamed
# Purpose: Generate an automated server health report.
# Why: Regular health reports help identify resource problems early.

REPORT_DIR="$HOME/reports"
STAMP=$(date +%Y%m%d_%H%M%S)
REPORT="$REPORT_DIR/health_$(hostname)_$STAMP.log"

# create the directory so reports have a consistent location
mkdir -p "$REPORT_DIR" || exit 1

# record hostname and date first to identify the evidence
if {
    echo "Hostname: $(hostname)"
    echo "Date: $(date)"

    echo "=== Disk Usage ==="
    df -h &&

    echo "=== Inode Usage ===" &&
    df -i &&

    echo "=== Memory ===" &&
    free -h &&

    echo "=== Load and Uptime ===" &&
    uptime &&
    nproc &&

    echo "=== VMStat ===" &&
    vmstat 1 5 &&

    echo "=== Listening Services ===" &&
    ss -tlnp
} > "$REPORT"; then
    echo "[$(date)] Report completed: $REPORT"
else
    echo "[$(date)] ERROR: Health report failed" >&2
    exit 1
fi
