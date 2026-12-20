# Week 5 - Troubleshooting Narrative

## 1. What was the problem?
Nginx was already enabled after installation

## 2. What was the expected result?
nginx to be disabled before enabling it manually

## 3. How did I identify the problem?
Ran systemctl is-enabled nginx and received enabled

## 4. What caused the problem?
Ubuntu automatically enabled nginx during installation

## 5. How did I resolve the problem?
Manually disabled nginx and then enabled it again

## 6. How did I verify the solution?
Checked the service and confirmed it was active and enabled

## Security/Reliability Impact
Checking service states helps prevent unexpected service
behavior and downtime after a reboot


