# Week 9 Technical Lead Note

I identified a runaway bash process with PID 2065
using 100% CPU. The process belonged to adam793m21.
I terminated it using SIGTERM and confirmed it was
gone using ps aux | grep 2065.

Nginx failed because of a missing semicolon in its
configuration file. I checked the service status
and saved the journal logs before fixing the error.
I corrected the semicolon, validated the configuration
using sudo nginx -t, and restarted nginx.

I confirmed recovery using systemctl is-active --quiet
nginx. The nginx workers run under www-data.
If the failure happens again, further investigation
will be needed to prevent repeated downtime.


