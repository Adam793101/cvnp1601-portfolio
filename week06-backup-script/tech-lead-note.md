# Technical Lead Note

The backup script creates a timestamped archive of the /etc
directory and saves it in /var/backups/etc. It records
messages in /var/log/backup_etc.log using tee -a, which
preserves previous log entries. The script checks the exit
status of tar to determine whether the backup succeeded
or failed. If it fails, the script logs an error and exits
with code 1. Restricted permissions protect sensitive
backup files. My Git history shows two commits that track
the original script and the added archive verification
output. This script improves reliability by automating
backups and reduces audit risks by keeping records of
backup activity and script changes.
