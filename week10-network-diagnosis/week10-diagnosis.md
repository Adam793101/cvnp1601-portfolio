# Week 10 - Network Diagnosis

## Current State
The routing table has two default routes. The gateway
10.0.2.1 has a metric of 100, while 10.0.2.254 has a
metric of 50. The ping test shows 100% packet loss.

## Root Cause
Linux prefers the route with the lower metric.
The gateway 10.0.2.254 is preferred and is likely
the incorrect gateway causing the connectivity issue.

## Remediation
Remove the incorrect default route using:

sudo ip route del default via 10.0.2.254 dev eth0 metric 50

## Verification
Run ip route show to confirm the incorrect route
was removed. Run ping -c 4 8.8.8.8 to verify
external connectivity. Then run ping -c 4 google.com
to verify DNS resolution.


