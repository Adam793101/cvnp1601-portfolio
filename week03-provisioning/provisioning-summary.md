Week 3 – Provisioning Summary

created a new user account named devuser and set its password, the account has a UID and GID of 1001. 
Its home directory is /home/devuser, and its login shell is /bin/bash. I created the developers group and 
added devuser to it, used visudo to configure the following restricted sudo rule:

devuser ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart cron

used cron because nginx was not available on my system and I successfully restarted cron as devuser without entering 
a password, when I attempted to stop cron permission was denied. The sudo -l command confirmed that devuser 
only has permission to restart cron using sudo. I left the account, group, and sudo rule in place for evidence 
collection
