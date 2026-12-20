# Week 7 - Server Hardening

## What I Can Do Now
I can secure a Linux server using SSH keys, firewall rules,
and least-privilege file permissions.

## AI Tool Use
I used Gpt 6.3 to explain commands and help troubleshoot SSH, ran the commands and verified the results on my own VM, I can explain how chmod 700 restricts access to the owner

## Configuration Notes
I manually copied the public key using PowerShell because
ssh-copy-id was unavailable

Reloading SSH is safer than restarting because it applies
configuration changes without interrupting existing sessions
