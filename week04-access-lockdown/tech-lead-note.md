Week 4 - Technical lead note

configured permissions, special bits, and ACLs on the shared /project directory, used chmod and chown to give the developers group write access and set the correct ownership

enabled the sticky bit to prevent developers from deleting each other's files, verified this when Bob received an "Operation not permitted" error while trying to delete Alice's file, also enabled SGID so newly created files inherit the developers group, verified this by comparing the group owners of before-sgid.txt and after-sgid.txt

I used an ACL to assign Carlos individual read and execute permissions without adding him to the developers group, also configured a default ACL and verified that acl-test.txt inherited read and write permissions for developers

one remaining security risk is that Carlos can still access the directory through the permissions assigned to others, even after removing his individual ACL, these permissions should be reviewed to follow least privilege
