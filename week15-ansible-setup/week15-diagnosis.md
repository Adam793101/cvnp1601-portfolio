# Week 15 - Break/Fix Diagnostic

## State
Ping and Gathering Facts succeeded.
Installing nginx failed with Missing sudo password.

## Root Cause
Ansible could connect but could not get sudo access.

## Remediation
Use sudo visudo to allow passwordless access to a
restricted deployment wrapper. Adapt the playbook
to use it instead of unrestricted sudo.

## Verification
Rerun the playbook and confirm failed=0.
Use sudo -l to verify restricted permissions.
Confirm nginx is active and unauthorized commands
are denied.
