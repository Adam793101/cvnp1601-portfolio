# Week 5 - Managing Software and Services

## Package Management

Remove uninstalls a package but keeps its configuration files
in case I need to reinstall it later, purge removes the package
and its package configuration files when they are no longer needed.

## Service Management

Start runs a service immediately but does not configure it to
start at boot, enable configures a service to start automatically
at boot but does not start it immediately, I would use enable
--now when setting up a web server that needs to run immediately
and after a reboot.

## What I Can Do Now

I can create and test a Bash script that installs, enables,
starts, and verifies nginx on an Ubuntu server.

## AI Tool Use

Tool: Gpt 6.2
Help: Assisted with ideas.
Verification: I ran the commands and tested the script on my VM.
