# Week 1 - Break/Fix Diagnostic

## 1. State

215 error lines saved into incident.txt. After searching for critical errors, the file only had 3 lines left, the search did work but the
previous 215 lines were lost.

## 2. Root Cause

The trainee used > twice which overwrote the original evidence.

## 3. Remediation

So >> should be used to add new lines without getting rid of existing ones.

The correct command:
grep -i "critical" syslog >> ~/incident.txt

## 4. Verification

Be sure to check the expected line count of 218 and use head and tail to inspect the file.

Security note: Keeping evidence is important, when evidence is lost it becomes harder to investigate
