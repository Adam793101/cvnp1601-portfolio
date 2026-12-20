# Week 5 - Troubleshooting Diagnosis

## 1. Current State
the dpkg output shows that nginx is installed because it has
an ii status, but the service is masked and inactive

## 2. Root Cause
the service is masked, which prevents it from being started
or enabled, the problem is not a corrupted package

## 3. Remediation
I would unmask the service using:

sudo systemctl unmask nginx

Then I would enable and start the service using:

sudo systemctl enable --now nginx

## 4. Verification
I would verify the service using:

systemctl is-active nginx
systemctl is-enabled nginx

the expected outputs are active and enabled

## Security/Risk Note
reading error messages before troubleshooting helps prevent
unnecessary changes and reduces service downtime
