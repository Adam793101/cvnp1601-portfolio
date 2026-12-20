# Week 6 - Break/Fix Diagnosis

## 1. State

The logging worked, but tar failed because of permission
errors. The script incorrectly reported success and returned
an exit code of 0, the 128-byte archive does not prove that
the backup is complete.

## 2. Root Cause

The tar command was piped into tee. Bash checked the exit
status of tee instead of tar. Since tee succeeded, the
script incorrectly reported a successful backup.

## 3. Remediation

Remove the pipe to tee from the if condition.

Change:
if tar -czf "$ARCHIVE" /etc 2>&1 | tee -a "$LOG"; then

To:
if tar -czf "$ARCHIVE" /etc; then

This checks the exit status of tar directly.

## 4. Verification

Test a failed backup with a writable log file and confirm
that the log reports an error and echo $? returns 1.

Run a successful backup and use tar -tzf with the archive
path to check that the archive can be read and contains
the expected files.

## Security Note

A false success message could cause an incident responder
to trust an incomplete backup and lose important data
during recovery
