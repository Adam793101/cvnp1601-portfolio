# Week 8 - Cron Automation

## What I Can Do Now
I can schedule automated disk reports using cron
and verify successful execution through logs.

## Cron Explanation
Absolute paths help cron locate scripts and log
files regardless of its working directory, cron's default path typically contains /usr/bin
and /bin, which limits the commands it can find, using 2>&1 redirects errors to the same location
as standard output so they can be reviewed.

## AI Tool Use
Tool: Gpt 6.3
Help: Assisted with script creation, troubleshooting,
and written explanations.
Verification: I manually tested the script and
confirmed matching timestamps in syslog and the
disk report log.
