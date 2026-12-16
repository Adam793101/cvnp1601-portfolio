# Week 2 - Linux text operations

## Task 1 - Vim

The :q! command exits vim without saving changes
The :wq command saves changes before exiting
Using :q! helped me discard an unwanted change without affecting my saved file

## Task 2 - Nano

Nano is a better choice when making fast and simple changes to a text file, its easier for beginners because the 
keyboard shortcuts are displayed on the screen

## Task 3 - grep

The first grep -v removes lines that start with #, and the second grep -v removes empty lines
This makes it easier to review the uncommented ssh configuration settings without unnecessary text

## Task 4 - awk

The -F: option tells awk to use a colon as the field separator instead of whitespace, this allowed
me to extract usernames using $1 and login shells using $7 from the /etc/passwd file

## Task 5 - SSH access report

My authentication log contained 12 fields:

$1 - Timestamp
$2 - Hostname
$3 - SSH process
$4 - Accepted
$5 - Password
$6 - For
$7 - Username
$8 - From
$9 - Source IP address
$10 - Port
$11 - Source port number
$12 - SSH protocol

Used $1 to extract the date and time and $7 to extract the username because that is where they appear in 
my authentication log

## Portfolio Card

I used vim and nano to edit text files, grep to filter ssh configuration settings and authentication
logs, and awk to create an ssh access report

## AI-Use Disclosure

Tool used: Gpt 6.2
How it helped: Explained some commands, helped with troubleshooting, and assisted with some written explanations
Verification: I ran the lab commands on my own Ubuntu vm and checked the results myself
