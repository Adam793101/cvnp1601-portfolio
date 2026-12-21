# Week 15 - Ansible Setup

## Prerequisites
- Ubuntu, Ansible, Python 3, and sudo access.

## Inventory
The web group targets localhost, which is my Ubuntu VM.

## Run Commands
ansible-inventory -i inventory.ini --list
ansible web -i inventory.ini -m ping
ansible-playbook -i inventory.ini site.yml --syntax-check
ansible-playbook -i inventory.ini site.yml --check
ansible-playbook -i inventory.ini site.yml

## Run Results
First run: ok=6 changed=3 failed=0
Second run: ok=6 changed=0 failed=0

The second run proves the playbook can run again without
making unnecessary changes.

Check mode failed at the permissions task because the
web page had not actually been created yet.
Both real runs completed successfully.

## Verification
systemctl is-active nginx
curl -I http://localhost
curl http://localhost

Nginx was active, returned HTTP 200, and displayed
the custom web page.

## Files Changed
- /opt/reports
- /var/www/html/index.html

## Rollback
Remove the custom page with:
sudo rm /var/www/html/index.html

Remove the reports directory if empty:
sudo rmdir /opt/reports

Keep nginx installed because it existed before this lab.

## Troubleshooting

| Problem | First diagnostic command |
| --- | --- |
| Unreachable host | ansible web -i inventory.ini -m ping |
| Privilege escalation failure | sudo -l |
| YAML syntax error | ansible-playbook -i inventory.ini site.yml --syntax-check |
| Missing copy source | ls files/index.html |
| Service failed to start | systemctl status nginx |

## What I Can Do Now
I can create and verify a repeatable Ansible playbook.

## AI Tool Use Statement
GPT 6.3 helped explain commands and organize the playbook.
Verified: I ran the commands and checked the results on my VM.
