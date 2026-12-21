# Final Linux Deployment

## Purpose
Deploy an nginx Docker container using Ansible.

## Prerequisites
- Ubuntu Linux
- Ansible
- community.docker collection
- Sudo access
- Internet connection
- curl

## Inventory
The inventory uses localhost in the web group to deploy
the container on the local machine.

## Deployment
Run the following commands from the project directory:

ansible-inventory -i inventory.ini --list
ansible web -i inventory.ini -m ping
ansible-playbook -i inventory.ini site.yml --syntax-check
ansible-playbook -i inventory.ini site.yml --check -K
ansible-playbook -i inventory.ini site.yml -K

The first run had 2 changes and 0 failures.
The second run had 0 changes and 0 failures.

## Container Configuration
- Container: final-web
- Image: nginx:1.25-alpine
- Port: 8080
- Volume: final-data
- Restart policy: unless-stopped
- URL: http://localhost:8080

The port is bound to localhost to limit network exposure.

## Verification

sudo docker ps
sudo docker logs --tail 50 final-web
sudo docker inspect final-web
curl -I http://localhost:8080

The container was running and curl returned HTTP 200 OK.

## Rollback
Save the logs and container information before removal.

sudo docker logs --tail 50 final-web > reports/pre-rollback.log
sudo docker inspect final-web > reports/pre-rollback-inspect.txt
sudo docker stop final-web
sudo docker rm final-web

Do not remove the final-data volume because it stores
persistent data.

To restore the deployment:

ansible-playbook -i inventory.ini site.yml -K

## Troubleshooting

| Problem | Solution |
|---|---|
| Missing sudo password | Run the playbook with -K |
| Container not running | Check Docker status and logs |
| Port in use | Check ports with ss -tlnp |
| Website unavailable | Check container and port mapping |

## What I Can Do Now
I can deploy and verify a Docker container using Ansible
and confirm that repeated runs make no unnecessary changes.

## AI Statement
Used Gpt 6.3 to help write the playbook and documentation.
I ran the commands and verified the results on my VM.
I can explain why the second run had zero changes.
