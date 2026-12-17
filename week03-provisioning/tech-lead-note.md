Technical lead note

created the devuser account with a uid of 1001, a home directory, and a bash shell, added devuser to the developers group and verified membership using the id command. I configured the following sudo rule using visudo:

devuser ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart cron

I verified the account information using the passwd, shadow, and group files. Devuser successfully restarted cron but was denied permission to stop it, the sudo -l command confirmed that only the restart command was authorized. I kept the account and permissions in place for evidence collection. 

restricting sudo permissions reduces the risk of unauthorized administrative changes.
