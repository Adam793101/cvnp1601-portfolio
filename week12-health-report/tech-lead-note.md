# Technical Lead Note

I created a health report script to monitor disk usage,
inodes, memory, CPU load, and listening services. My root
disk usage was 45%, and inode usage was 14%. Available
memory was 1.5 GiB with no swap usage. Available memory
is more useful than free memory because it includes
reclaimable memory. Load averages were below the two
CPU cores, and I/O wait was 0%.

The reports are stored in ~/reports with hostname and
timestamp information. I tested the script manually and
verified two successful cron test runs. The final schedule
runs daily at 6 AM UTC. I verified the schedule using
crontab -l. No resource problems were identified.


