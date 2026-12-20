#!/bin/bash
# Script: backup_etc.sh
# Purpose: Create a timestamped backup of /etc
# Author: Adam Mohamed
# Date: 2026-12-20
# Usage: sudo bash backup_etc.sh

# keep paths in one place so they are easy to change
BACKUP_DIR="/var/backups/etc"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE="${BACKUP_DIR}/etc_${TIMESTAMP}.tar.gz"
LOG="/var/log/backup_etc.log"

# keep a record of each run for troubleshooting
log() {
    echo "$(date +"%Y-%m-%d %H:%M:%S") - $1" | tee -a "$LOG"
}

# restrict access because /etc contains sensitive files
umask 077

# make sure the backup destination exists
mkdir -p "$BACKUP_DIR"
log "Starting /etc backup..."

# check tar directly to avoid reporting a failed backup as successful
if tar -czf "$ARCHIVE" /etc 2>/dev/null; then
    log "Backup successful: $ARCHIVE"
    # Show archive details to verify the backup file was created.
    ls -lh "$ARCHIVE"
else
    log "ERROR: Backup failed"
    exit 1
fi

log "Done."
