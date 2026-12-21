# Tech Lead Note

I used Ansible to deploy an nginx Docker container.
The playbook installs Docker, enables the service,
creates a volume, and starts the container.

The first run had two changes and zero failures.
The second run had zero changes, proving idempotency.

I verified the container using Docker status, logs,
inspect, and curl. The website returned HTTP 200 OK.

I checked file permissions and network ports before
deployment. Port 8080 is limited to localhost for security.

The README explains how to deploy, verify, troubleshoot,
and roll back the service. The rollback plan saves logs
before removing the container and keeps the named volume
to protect data.

Another administrator can follow the README to repeat
the deployment and verify that everything works.


