# Troubleshooting Narrative

I accidentally closed the terminal before saving my changes in vim, used cat to check the server note
and noticed that the status was still set to maintenance, reopened the file in vim and encountered a swap file
warning. I recovered the file and saved the correct server status using :wq, verified the changes using
cat and confirmed that the status was active. Unsaved changes could leave outdated information in important
files and cause administrators to make incorrect security decisions
