# Technical Lead Notes

Used vim to change the server status from maintenance to active and verified the changes using cat, also
used nano to create and update an operational note

Used grep and awk to create an SSH access report showing the timestamps and usernames of eight successful ssh logins, 
I verified the report using cat and checked the original authentication log

I reviewed the ssh configuration file and found seven uncommented, nonempty lines. Reviewing SSH settings helps
identify potential security risks, while reviewing authentication logs helps administrators detect suspicious
activity. It is important to protect sensitive information when sharing log evidence.
