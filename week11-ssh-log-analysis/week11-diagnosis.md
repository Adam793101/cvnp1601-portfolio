# Week 11 Troubleshooting Diagnosis

## 1. Root Cause
The trainee only checked the current auth.log file
and ignored older rotated logs, the 42 attempts
may not represent the entire week.

## 2. Remediation
Search the current and rotated authentication logs:

sudo zgrep -h "Failed password" /var/log/auth.log*

Check the timestamps for the requested week and
verify the IP field before ranking the results.

## 3. Verification
Compare the results with SSH journal entries from
the same time period, confirm that the ranked
counts add up to the total matching attempts.

## 4. Security Impact
Ignoring rotated logs can underestimate attack
activity and lead to incorrect security decisions.
