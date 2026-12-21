# Final Evidence Report

Hostname: cvnp1601-lab
Date: December 21, 2026, 11:36:32 AM UTC

## Repository Structure

final-linux-deploy/
    README.md
    inventory.ini
    site.yml
    files/
    reports/
        network-before.txt
        final_first_run.txt
        final_second_run.txt
    final-evidence-report.md

## All-Six Production Standards

- [x] Comments and clear task names:
The playbook uses comments and descriptive task names
to explain the deployment.

- [x] Least-privilege permissions:
Verified file permissions of 664 and directory permissions
of 775. None are world-writable. The container does not
use privileged mode.

- [x] Saved command output:
Both Ansible runs were saved in the reports directory.

- [x] Preserve evidence before removal:
The rollback instructions save container logs and inspect
output before stopping and removing the container.

- [x] Network state:
Network information was saved in network-before.txt.
Port 8080 was available before deployment.

- [x] Hostname and timestamp:
Both are included in the report header.

## Ansible Evidence

Inventory parsing: Successful
Ansible ping: Successful
Syntax check: Successful
Check mode: Successful after adding -K

First run:
ok=5 changed=2 unreachable=0 failed=0

Second run:
ok=5 changed=0 unreachable=0 failed=0

The second run confirms idempotency.

## Docker Evidence

Container: final-web
Image: nginx:1.25-alpine
Status: Running
Port: 127.0.0.1:8080
Volume: final-data
Restart policy: unless-stopped
Privileged: false

The container logs showed successful nginx startup.
Docker inspect confirmed the port, volume, and restart policy.

## HTTP Verification

curl -I http://localhost:8080

Result: HTTP/1.1 200 OK
Server: nginx/1.25.5

## Rollback

Save container logs and inspect output before removing
the container. Keep the final-data volume to preserve
data. Run the playbook again to restore the deployment.

The rollback steps are documented in README.md and
were not executed.

## Troubleshooting

| Problem | Solution |
|---|---|
| Missing sudo password | Run the playbook with -K |
| Container not running | Check Docker status and logs |
| Port in use | Check ports with ss -tlnp |
| Website unavailable | Check container and port mapping |

## Git History

3e65579 Complete final Docker Ansible deployment
e2e2135 Create initial deployment structure

## Final Reflection

Another administrator can use my inventory, playbook,
and README to repeat the deployment. The second run
proved that Ansible does not make unnecessary changes.
The verification commands confirm that the container
is running and the website is responding.

## AI Statement

I used Gpt 6.3 to help organize this report.
I verified the deployment and command results on my VM.
I can explain how the second run proves idempotency.
