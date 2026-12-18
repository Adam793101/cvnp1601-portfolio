Week 4 - Troubleshooting narrative

1. What was the problem?

when I tried to delete Alice's file as Bob, the rm command asked for confirmation instead of showing a permission error

2. What did I expect to happen?

expected Bob to receive an "Operation not permitted" error because the sticky bit was enabled

3. What did I check?

checked the directory permissions and confirmed that the sticky bit was enabled, also checked that Alice owned the file

4. What was the root cause?

the rm command asked for confirmation because Bob did not have write permission on Alice's file

5. How did I fix the issue?

used sudo -u bob rm -f /project/alice-file.txt to skip the confirmation prompt and test the sticky bit directly

6. How did I verify the fix and what was the security impact?

bob received an "Operation not permitted" error, and I used ls -l to confirm that Alice's file still existed, this proved that the sticky bit protects developers from unauthorized deletion of their files
