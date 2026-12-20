# Week 6 - Backup Script and Version Control

## Shebang and Variables

The shebang tells Linux to use Bash, variables store important paths and filenames, quoting variables prevents 
errors with spaces.

## Logging

tee -a displays and saves messages. Unlike echo it keeps a record for later, the -a option preserves previous log entries.

## Code Trace and Failure Review

The if statement checks the tar exit code.
If tar succeeds, the script logs success and shows
the archive details.

If tar cannot read a protected file, it returns
a nonzero exit code. The else block logs an error
if the log is writable, and exit 1 stops the script.
The fi statement ends the condition.

I would check the log and file permissions first.

## What I Can Do Now

I can create backup scripts with logging, error
handling, and Git version control.

## AI Tool Use Statement

Tool: Gpt 6.3
Use: Helped with scripting and documentation.
Verification: I tested the script, checked the logs,
and verified both commits, I can explain how git add
stages files for a commit.
