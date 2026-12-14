# Week 1 - Troubleshooting Narrative

## 1. What went wrong or could have gone wrong?

When saving errors and warnings into a file, maybe I could have accidently overwritten the original error lines by using the wrong redirction symbol.

## 2. What evidence did you check first?

Syslog file in /var/log directory, wc -l to count the total number of lines, then searched for errors and found 18.

## 3. What did you try?

Grep to filter for erros and used > to save results into error.txt, used > > to add warning messages to the same file without deleting the previous results.

## 4. What fixed the problem, or what would you do next?

Using > > stopped me from overwriting the original lines.

## 5. How did you verify the results?

Used wc -l to count the lines in errors.txt before and after adding the warnings, the file had 18 lines and grew to 21 after adding the 3 warning lines.

## 6. Why does it matter for security?

Preserving helps because it can help to identify security issues and activity that is suspicious.
