# Week 2 - Break/Fix Diagnostic

## 1. State

The trainee successfully extracted 40 lines into src-ips.txt, but the command did not correctly count repeated 
IP addresses. The same IP address appeared multiple times with separate counts instead of one combined count

## 2. Root Cause

The problem is that uniq only counts duplicate lines that are next to each other, the trainee didnt sort the 
IP addresses before using uniq, so repeated IP addresses were counted separately

## 3. Remediation

The trainee should sort the IP addresses before using uniq so that matching IP addresses are next to each other

Corrected command is sort src-ips.txt | uniq -c | sort -rn | head -5

This command groups matching IP addresses, counts them, and displays the five most frequent IP addresses

## 4. Verification

First way is checking that the total of all grouped counts equals the original 40 lines

sort src-ips.txt | uniq -c | awk '{sum += $1} END {print sum}'

Second way is counting how many times a specific IP address appears in the original file and compare it to the corrected 
report

grep -Fxc "10.0.0.5" src-ips.txt

Security note is that incorrect counts could cause the security team to overlook repeated access attempts from the same 
IP address
