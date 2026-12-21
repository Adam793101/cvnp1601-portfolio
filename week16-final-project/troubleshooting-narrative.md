# Troubleshooting Narrative

The first check-mode run failed because sudo required a password
I identified the problem by reading the error message
I added -K to the Ansible command to provide the password
Check mode then completed without errors
Both deployment runs succeeded, and curl returned HTTP 200 OK
This fixed the issue without weakening sudo security
