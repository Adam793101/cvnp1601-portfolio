# Technical Lead Note

I fixed nginx first because the website was unavailable.
The journal showed a typo on line 46. I corrected it,
tested the configuration, and verified nginx was active.

Investigated disk usage. A test file increased
usage from 46% to 50%. I used lsof before truncating
the file, which restored disk usage to 46%.

Corrected the web directory ownership.
The website never returned a 403 error because the
existing permissions allowed access. I verified ownership
and confirmed HTTP 200 OK.

I recommend regularly monitoring disk usage, service
status, and file permissions. Making one change at
a time simplifies troubleshooting.
