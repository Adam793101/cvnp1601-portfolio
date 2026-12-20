# Week 7 - Break/Fix Diagnosis

## State
The SSH client offered the public key, but the server rejected
the login, the .ssh directory and authorized_keys file both
had the correct permissions.

## Root Cause
The authentication log shows that /home/student has incorrect
ownership or permissions, the problem is with the home
directory not the SSH key itself.

## Remediation
First, check the home directory with:

ls -ld /home/student

If the directory allows group or other users to write to it, run:

sudo chmod go-w /home/student

If the ownership is incorrect, correct it with:

sudo chown student:student /home/student

## Verification
Run ls -ld /home/student to verify ownership and permissions.
Run ssh -v student@SERVER_IP to confirm key login works.

## Security Note
Checking only .ssh and authorized_keys is not enough because
incorrect permissions on the home directory can also cause
SSH authentication to fail, authentication logs help identify
where the actual problem is.

