# Week 5 - Technical lead note

My script automates nginx installation and configuration on an
Ubuntu server, it updates the package list, installs nginx,
enables automatic startup, and starts the service. It then
checks whether nginx is running and reports success or failure

I tested the script by removing nginx and its unused
dependencies. After confirming the service was missing, I ran
the script successfully. I independently verified that nginx
was active and enabled

This script makes server setup more consistent and reduces
manual errors. Verifying the service helps prevent unnoticed
failures, reduces downtime, and ensures the server is ready
for use after the installation finishes


