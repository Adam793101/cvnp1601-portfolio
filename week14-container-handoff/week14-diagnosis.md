# Week 14 - Troubleshooting Diagnosis

## State
- docker ps shows reportgen-web is running.
- curl shows that the connection to localhost:8080 is refused.
- docker logs shows that the application is listening on 127.0.0.1:80 inside the container.
- docker inspect confirms that host port 8080 maps to container port 80.

## Root Cause
The application is listening only on the container's loopback address instead of all container interfaces.

## Remediation
Change the application's listening address from 127.0.0.1:80 to 0.0.0.0:80. Restart the container with the corrected configuration and keep the existing port mapping.

## Verification
Run docker logs reportgen-web to confirm the application is listening on 0.0.0.0:80.
Run curl -I http://localhost:8080 to confirm the application responds successfully.
