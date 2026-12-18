Week 4 - Break/Fix Diagnostic

State

the ownership was successfully changed to root, and the SUID bit was successfully enabled. However, the backup script still ran as Alice instead of root

Root Cause

linux ignores the SUID bit on shell scripts for security reasons, the chmod command worked correctly, but the script cannot gain root privileges through SUID

Remediation

I would remove the SUID bit and use visudo to create a restricted sudo rule that only allows developers to run the backup script as root, the script should remain owned by root and should not be writable by developers. This follows least privilege by avoiding unnecessary administrative access

Verification

I would run sudo -l as Alice to verify that she is allowed to run the backup script, then I would run the script using sudo and confirm that the output says "Running as: root"
