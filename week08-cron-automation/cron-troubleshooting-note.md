# Cron Troubleshooting Note

If a cron job is scheduled but the log does not update,
I would first check syslog. Relative paths can cause
problems because cron may use a different working
directory. Cron also has a limited path, which can
prevent commands from being found. The script needs
executable permissions and permission to write to the
log directory. Using 2>&1 captures error messages along
with standard output. A CRON entry in syslog confirms
that cron attempted the job, while a timestamped disk
report confirms the script produced the expected output.
Checking both logs helps determine whether the problem
is with scheduling or script execution.

First diagnostic command:
grep CRON /var/log/syslog | tail -20

