# Week 16 Break/Fix Diagnostic

## State
Curl returned connection refused on port 8080.
Docker ps and docker ps -a initially showed no containers.
Docker was inactive.
After starting Docker, final-web appeared as stopped.
Docker was disabled at boot.

## Root Cause
Docker was not enabled to start automatically after
a reboot, leaving the web container unavailable.

## Remediation

sudo systemctl enable --now docker

If the container remains stopped:

sudo docker start final-web

## Verification

systemctl is-enabled docker
systemctl is-active docker
sudo docker ps
curl -I http://localhost:8080

Docker should be enabled and active, the container
should be running, and curl should return HTTP 200 OK.

After a controlled reboot, repeat these checks without
manually starting Docker to confirm automatic recovery.
