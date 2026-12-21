# Technical Lead Note

I reviewed the SSH journal and authentication log and found two failed-password attempts from 192.168.179.2. I used grep to filter the logs and awk to verify that field 9 contained the source IP instead of field 11. I used sort and uniq -c to rank the attempts. Both pipelines returned identical results because only one source IP was present. I saved and verified the results in a timestamped report. The failed attempts do not confirm an attack. I recommend keeping password authentication disabled, continuing to use SSH keys, and monitoring authentication logs regularly for any suspicious login activity.

## Screenshot Evidence

01 - SSH journal: Shows SSH activity and failed logins.
02 - Auth log: Confirms authentication log content.
03 - Grep filtering: Shows filtering, counting, OR searches,
and exclusion of failed-password entries.
04 - Field verification: Confirms field 9 is the source IP.
05 - Ranking pipeline: Compares both pipeline versions.
06 - Saved report: Confirms the ranked results were saved.

The first sort groups matching IP addresses before uniq -c
counts them. Without sorting, nonconsecutive matching IPs
may be counted separately. Both pipelines returned the same
result because the two attempts came from the same IP.

## Evidence Limitations
The file permissions and cheat sheet screenshots are missing.
The updated cheat sheet is included as a text file.
