# Week 9 Break/Fix Diagnosis

## 1. State
The trainee successfully identified an nginx worker
process with PID 5502 using 97.8% CPU. Both kill and
kill -9 failed with an Operation not permitted error.

## 2. Root Cause
The process belongs to www-data, not the trainee.
The trainee does not have the required permissions
to terminate a process owned by another user.

## 3. Remediation
The trainee should use the following command if
authorized to use sudo:

sudo kill 5502

This sends SIGTERM with elevated privileges.
A reboot is not necessary.

## 4. Verification
First, use ps aux | grep 5502 to confirm that the
original process is no longer running. Second, use
top to verify that CPU usage has decreased.

## Security Note
The rejected signals indicate a permission boundary,
not that the process is impossible to terminate.
SIGKILL does not bypass user permissions.


