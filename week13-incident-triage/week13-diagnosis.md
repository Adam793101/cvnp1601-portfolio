# Week 13 Break/Fix Diagnosis

## State

The systemctl status command shows that nginx failed to
start. The journal shows that port 80 is already in use.
The ss command shows that nginx is still listening on
port 80. The ps command identifies an old nginx worker
with PID 1043 and parent PID 1. The curl command returns
200 OK because the old process is still serving requests.

## Root Cause

The previous technician used kill -9, leaving an orphaned
nginx worker running. This process still holds port 80,
preventing the new nginx service from starting.

## Remediation

Confirm the process holding port 80:
sudo ss -tlnp

Confirm the process identity:
ps -fp 1043

Terminate the orphaned process gracefully:
sudo kill -TERM 1043

Verify that port 80 is no longer occupied:
sudo ss -tlnp

Validate the nginx configuration:
sudo nginx -t

Start nginx:
sudo systemctl start nginx

## Verification

systemctl is-active nginx
Expected result: active.

curl -I http://localhost
Expected result: HTTP 200 OK.

sudo ss -tlnp
Expected result: The newly started nginx service is
listening on port 80.
