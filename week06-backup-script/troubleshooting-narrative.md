# Troubleshooting Narrative

## 1. What went wrong?
I received a permission denied error when trying to read
the backup log

## 2. What evidence did I check first?
I checked the error message displayed in the terminal

## 3. What did I try?
I tried reading the log using the tail command

## 4. What fixed the issue?
I added sudo to the tail command to read the protected log

## 5. How did I verify the result?
I successfully viewed the timestamped backup messages
and confirmed that the archive existed

## 6. What was the security or reliability impact?
Restricted permissions protect sensitive backup files
and logs from unauthorized access
