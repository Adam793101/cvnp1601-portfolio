# Container Handoff Runbook

## Start
Run the commands in docker-run.txt.

## Verification
- curl confirms HTTP 200 OK.
- docker ps confirms the container is running.
- docker logs confirms successful startup.
- docker inspect shows the container settings.
- Mounts confirms the helpdesk-data volume.
- PortBindings confirms port 8080 maps to port 80.

## Storage and Restart
The helpdesk-data volume stores website files.
The volume remained after restarting.
The unless-stopped policy automatically restarts
the container unless manually stopped.

## Rollback
Capture logs and inspect output before removal.
Use docker-run.txt to restore the working container.
Keep the existing volume.

## Cleanup
sudo docker rm -f helpdesk-web

Capture evidence before removal.
Do not delete the volume.

## Troubleshooting

| Problem | First Command | Expected Evidence |
|---|---|---|
| Image pull denied | sudo docker pull nginx:1.25-alpine | Access error |
| Port occupied | sudo ss -tlnp | Port in use |
| Container exits | sudo docker logs helpdesk-web | Startup error |
| Connection refused | sudo docker ps | Status and ports |
| Missing data | sudo docker inspect helpdesk-web | Volume settings |

## Reflection
A running container does not guarantee a working service.
I used curl to verify the website.
The named volume stores data separately from the container.
