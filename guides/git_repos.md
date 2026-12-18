# Git repositories

GitHub repositories come in through the Git mirror at https://cld076-0006.cld076.vmc. Open it in the browser inside the VDI.

## Clone a repository

1. In **Repository URL**, paste the repository's GitHub HTTPS URL, ending in `.git`. For example `https://github.com/Sllambias/asparagus.git`.
2. Click **Add Mirror**. The top of the page should say "Repository updated successfully". If your repository doesn't show up in the list, delete an entry to make room.
3. Copy the **Local Repository** URL.
4. Clone **that** URL on the cluster:
   ```
   git clone https://cld076-0006.cld076.vmc/git/github.com/Sllambias/asparagus.git
   ```

## Pull new changes

Repeat steps 1 and 2, then run `git pull` in the repository.

## Private repositories

Make a GitHub personal access token with as little access as possible, and use this URL in step 1:

```
https://GITHUB_USERNAME:TOKEN@github.com/OWNER/REPO.git
```
