# Technical Lead Note

Generated SSH keys, copied the public key, and tested login
before disabling password authentication. I backed up the SSH
configuration and corrected a conflicting cloud-init setting, I used sshd -T to verify the authentication settings.

I allowed SSH before enabling UFW to avoid lockout, used
ufw status verbose to verify the firewall rules.

I applied permissions of 700 to the script and SSH directory
and 600 to authorized_keys, verified permissions using ls -la
and checked for world-writable files using find. I tested SSH
login again successfully. I would report the pending security
update to the technical lead.


