# Week 10 - Technical Lead Note

## Evidence Annotations

Screenshot 01: Network state captured before changes
Screenshot 02: Interface is up, default route exists,
and both ping tests succeeded
Screenshot 03: SSH is active and listening on port 22
Screenshot 04: SSH connected but returned a broken pipe
Screenshot 05: Both timestamped reports are present.
Screenshot 06: Week 10 cheat sheet is updated

Connection refused means the connection was rejected,
usually because no service is listening.
Connection timed out means no response was received,
possibly due to a firewall or network problem.I captured the network state before making any changes
to my VM. The ens33 interface was up, and the routing
table already had a default gateway of 192.168.179.2.
Both ping tests succeeded with zero packet loss,
confirming that routing and DNS were working.

No routing repair was needed because the default route
was already present. Adding a route using ip route add
would only be temporary and would not survive a reboot.
Netplan is used to configure persistent network settings
on Ubuntu.

I also confirmed that SSH was running and listening on
port 22. However, the verbose SSH test ended with a
broken pipe error that remains unresolved. Traceroute
was unavailable because it was not installed.

I captured a second timestamped network report for
comparison. Capturing evidence before making changes
helps prevent unnecessary changes and provides a record
for future troubleshooting.


