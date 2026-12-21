POST-INCIDENT REPORT
Author: Adam Mohamed
Hostname: cvnp1601-lab
Date: December 21, 2026
Time: 09:25 UTC (final verification)

INCIDENT SUMMARY
Investigated an nginx service failure, increased disk usage,
and incorrect web directory ownership.

TRIAGE ORDER
1. Nginx service failure - highest priority.
2. Disk space investigation - second priority.
3. File ownership investigation - third priority.

INCIDENT 1: NGINX SERVICE FAILURE
Root Cause:
The server_name directive was misspelled as server_nmae
on line 46 of /etc/nginx/sites-enabled/default.

Fix:
sudo nano /etc/nginx/sites-enabled/default
Corrected server_nmae to server_name.
sudo nginx -t
sudo systemctl restart nginx

Verification:
systemctl is-active nginx
Result: active

Estimated resolution time: 5 minutes.

INCIDENT 2: DISK SPACE
Root Cause:
A 500 MiB test file increased disk usage from 46% to 50%.

Fix:
sudo truncate -s 0 /var/log/testfill.img

Verification:
df -h /var
Disk usage returned to 46% with 5.9 GB available.
The lsof command showed no processes using the test file.
Truncate recovered disk space without deleting the file.

Estimated resolution time: 5 minutes.

INCIDENT 3: FILE OWNERSHIP
Root Cause:
The web directory and index file were owned by root:root
instead of www-data:www-data.

Fix:
sudo chown -R www-data:www-data /var/www/html

Verification:
ls -la /var/www/html
curl -I http://localhost

Ownership was corrected and HTTP returned 200 OK.
The expected 403 error did not occur because the existing
permissions still allowed nginx to read the file.

Estimated resolution time: 2 minutes.

CHANGE MANAGEMENT
Each issue was investigated, corrected, and verified
individually before moving to the next issue.

FINAL STATUS
Nginx is active.
Disk usage is back to 46%.
Web directory ownership is corrected.
Website returns HTTP 200 OK.
