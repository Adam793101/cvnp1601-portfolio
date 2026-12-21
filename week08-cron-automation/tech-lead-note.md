# Technical Lead Note

The disk report script automatically records Linux
disk usage with timestamps. The results are saved in
~/logs/disk_report.log, while cron output and errors
are captured in ~/logs/disk_report_cron.log. I tested
the script manually before scheduling it to run every
two minutes. I verified two successful scheduled runs
by comparing timestamps in the script log and syslog.
The final schedule runs every Sunday at 6 AM UTC.
The script uses absolute paths and append redirection
to prevent missing or overwritten log entries.
This automation reduces the risk of missed disk checks
and provides evidence for troubleshooting and auditing
without requiring someone to run the report manually.
