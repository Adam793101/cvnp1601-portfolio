Week 4 - Permissions, ACLs, and Special Bits

Portfolio Card

configured sticky bit, SGID, and ACLs on a shared Linux directory to enforce least privilege and improve team collaboration

Task 1 - Permission Audit

r = read, w = write, x = execute

/etc/shadow (-rw-r-----): File. Owner: rw-, group: r--, others: ---. Protects password information

/usr/bin/passwd (-rwsr-xr-x): File. Owner: rwx, group: r-x, others: r-x. SUID allows execution with root privileges

/tmp (drwxrwxrwt): Directory. Everyone has rwx. Sticky bit prevents unauthorized file deletion.

/project (drwxr-xr-x): Directory. Owner: rwx, group: r-x, others: r-x. Only the owner has write permission

Umask (0002)

file: 666 - 002 = 664 (rw-rw-r--)

directory: 777 - 002 = 775 (rwxrwxr-x)

Task 2 - chmod and chown

changed deploy.sh from 664 to 750 and gave developers write access to /project

7: Owner = read + write + execute (4+2+1)

5: Group = read + execute (4+1)

0: Others = no permissions

Task 3 - Sticky Bit

prevents unauthorized file deletion in shared directories, Bob could not delete Alice's file

Task 4 - SGID

makes new files inherit the directory's group. Alice's new file inherited the developers group instead of her own group

Task 5 - ACLs

ACLs provide individual permissions without changing group membership, added and removed Carlos's ACL and verified that new files inherited the default ACL, Carlos still has access through other permissions

AI Use Disclosure

Tool: Gpt 6.2
Assistance: Helped explain permissions and organize my answers
Verification: Ran commands on my VM and checked the outputs and screenshots
