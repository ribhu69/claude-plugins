---
name: git-workflow
description: Smart git workflow helper — squash commits, rebase, resolve conflicts, and clean up branches
---

# Git Workflow Helper

When invoked, assess the current repo state and help with common git operations.

## Step 1 — Assess current state
Run these and report findings:
```bash
git status
git log main..HEAD --oneline
git diff main...HEAD --stat
```

Then ask: "What do you need help with?" and offer:
1. Squash commits before PR
2. Sync with main / rebase
3. Clean up old branches
4. Undo last commit (keep changes)
5. Cherry-pick a commit
6. Stash and switch context

## Option 1 — Squash commits
```bash
git log main..HEAD --oneline | wc -l  # count commits
git rebase -i main                     # squash all to one
```
Help write a clean single commit message summarizing the whole PR.

## Option 2 — Sync with main
```bash
git fetch origin
git rebase origin/main
```
If conflicts are found, show each conflicting file and help resolve them one by one.

## Option 3 — Clean up old branches
```bash
git branch --merged main | grep -v "^\* \|main\|master\|develop"
git branch -d <branch>
git remote prune origin
```

## Option 4 — Undo last commit (keep changes)
```bash
git reset --soft HEAD~1
```
**Warn the user** if the commit has already been pushed — force push would be needed, which rewrites shared history.

## Option 5 — Cherry-pick
Ask for the commit hash, then:
```bash
git cherry-pick <hash>
```

## Option 6 — Stash context switch
```bash
git stash push -m "WIP: <description>"
git checkout <other-branch>
# Returning:
git stash pop
```
