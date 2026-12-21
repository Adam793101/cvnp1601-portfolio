# Tech Lead Note

I deployed an Nginx container named helpdesk-web using
the nginx:1.25-alpine image. Host port 8080 maps to
port 80 inside the container.

I created the helpdesk-data volume to store website
files separately from the container. I used the
unless-stopped restart policy to keep the service
available unless manually stopped.

I verified the container using docker ps, docker logs,
docker inspect, and curl. The website returned HTTP
200 OK before and after restarting the container.
The named volume also remained available.

If the deployment fails, I can capture the logs,
remove the failed container, and restore it using
the original deployment commands. The volume should
not be deleted because it stores website data.
