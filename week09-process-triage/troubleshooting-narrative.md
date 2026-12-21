# Week 9 Troubleshooting Narrative

1. A runaway bash process caused high CPU usage,
   and nginx failed because of a configuration error.

2. I checked the running processes, nginx status,
   and journal logs to identify the problems.

3. I used SIGTERM to stop the runaway process.

4. I fixed the missing semicolon in the nginx
   configuration and restarted the service.

5. I verified that the process was gone and
   nginx was running again.

6. Checking process ownership and capturing logs
   before restarting improves security and reliability.


