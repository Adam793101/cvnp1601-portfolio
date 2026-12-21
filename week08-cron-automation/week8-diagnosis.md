# Week 8 Break/Fix Diagnostic

## State
The manual run recorded both df and duf output, cron ran the script, but duf failed.

## Root Cause
Cron's limited PATH could not locate duf.

## Remediation
Run command -v duf and replace duf on line 12
with the absolute path returned.

## Verification
Test the script with cron's limited path.
After a scheduled run, compare syslog and the
script log, and check for new errors.

## Security Note
Cron attempting a job does not prove every
command ran successfully, both logs must be checked.

