# Troubleshooting Narrative

1. Password authentication was still enabled after editing
   the SSH configuration

2. I checked the output of sudo sshd -T first

3. I checked the additional SSH configuration files

4. I fixed the conflicting setting in 50-cloud-init.conf
   and reloaded SSH

5. I verified the settings with sshd -T and successfully
   logged in using my SSH key

6. Disabling password authentication reduced the risk
   of password brute force attackS
