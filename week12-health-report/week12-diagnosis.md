# Week 12 Break/Fix Diagnosis

## State
The PATH and cron schedule are correct. The last report
was July 18, and the script has been running for three days.

## Root Cause
vmstat 1 runs continuously because it has no sample limit.

## Remediation
Run kill 4822 and confirm the stuck script exits.
Run nano /home/student/scripts/health_report.sh
and change vmstat 1 to vmstat 1 5.

## Verification
Run bash /home/student/scripts/health_report.sh
and confirm it finishes with a complete report.
Test cron and check:
tail -40 ~/reports/health_cron.log
ls -la ~/reports/
Confirm a new report exists and remove the test schedule.

## Security Impact
Outdated reports can hide problems and give administrators
false confidence.


