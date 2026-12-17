Week 3 – Break/Fix diagnostic

1. state

the trainee successfully created the contractor sudoers file and confirmed that the rule was written correctly. However, 
the sudo -l command showed that the contractor was not authorized to use sudo

2. root Cause

the most likely issue intended by the scenario is the file permissions. The file has permissions of 644 instead of the
standard sudoers permissions of 440. The file permissions should be checked before assuming sudo is caching old 
permissions

3. remediation

the trainee should correct the file permissions using:

sudo chmod 440 /etc/sudoers.d/contractor

4. verification

first, check the sudoers configuration for errors using:

sudo visudo -c

second, verify the contractor's sudo permissions using:

sudo -l -U contractor

the output should show that the contractor is authorized to restart nginx

Security Explanation

Sudoers files require secure permissions because unauthorized changes could give users administrator access. Rebooting the system without identifying the problem wastes time and may cause unnecessary downtime. Checking the file permissions and configuration is a better troubleshooting approach.
