Week 3 – User Provisioning and Access Control

Portfolio card

I created a Linux user, managed group membership, and configured restricted sudo permissions without granting full administrator access

Task 1 – User Account Creation

The id command confirmed the UID and GID of devuser, while the passwd file confirmed its home directory and Bash shell

Task 2 – Group Membership

The -aG option adds a user to a group without removing existing memberships. The -G option replaces supplementary group memberships, my results remained the same because developers was the only supplementary group, using -G incorrectly could cause a user to lose access to resources

Task 3 – Account Files

The shadow file is separate from the passwd file because it contains sensitive password hashes. Regular users can read the passwd file, but access to the shadow file is restricted, this helps protect password hashes from unauthorized users

Task 4 – Sudo Configuration

Visudo is used to safely edit the sudoers file. It checks for syntax errors before applying changes, this prevents configuration errors that could cause administrators to lose sudo access

AI Use Disclosure

Tool: GPT 6.2

Assistance: Helped explain some commands, helped with troubleshooting, and with some written explanations.
Verification: I performed the lab on my own Linux VM and verified the results through terminal output and screenshots.
