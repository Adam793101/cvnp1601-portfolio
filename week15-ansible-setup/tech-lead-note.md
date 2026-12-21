The playbook targets localhost in the web group.
It ensures nginx is installed, creates a reports
directory, copies a web page, sets permissions,
and keeps nginx running and enabled.

The inventory parsed successfully and the Ansible
ping returned pong. The syntax check passed.
Check mode failed because the web page did not
exist yet. The first real run completed with
three changes and no failures.

I verified nginx using systemctl and curl.
The second run showed changed=0 and failed=0,
proving idempotency for this setup.

For rollback, remove the custom index.html file
and the reports directory if empty. Keep nginx
installed because it was already installed
before this assignment.
