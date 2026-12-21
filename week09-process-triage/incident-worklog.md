# Week 9 Incident Worklog

Ticket ID: CVNP1601-W9-009

## Root Cause
The server was experiencing high CPU usage because of a
runaway bash process with PID 2065. Nginx failed because
of a missing semicolon after the sendfile directive in
/etc/nginx/nginx.conf.

## Account Information
Runaway process owner: adam793m21
Nginx master process owner: root
Nginx worker service account: www-data

## Fix
I terminated the runaway process using kill 2065.
I captured the nginx journal evidence before fixing
the missing semicolon and restarting nginx.

## Verification
I used ps aux | grep 2065 to confirm that the runaway
process was gone. I used sudo nginx -t to validate
the configuration and systemctl is-active to confirm
that nginx was running again.

## Evidence File
~/reports/diagnosis_20261221_011622.txt


