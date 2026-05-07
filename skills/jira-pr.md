---
name: jira-pr
description: Extract Jira ticket ID from branch name and generate a properly linked PR description block
---

# Jira ↔ PR Linker

When invoked, connect the current branch to its Jira ticket and enrich the PR.

## Step 1 — Extract ticket ID
- Run `git branch --show-current` to get the branch name
- Look for Jira patterns: `MOBILE-123`, `IOS-456`, `APP-789`
- If found, store the ticket ID
- If not found, ask: "What's the Jira ticket ID for this branch?"

## Step 2 — Generate Jira URL
- Construct the Jira URL from the ticket ID
- Ask the user for their Jira base URL if not already known (e.g. `https://yourorg.atlassian.net/browse/`)
- Print the URL for the user to verify/open

## Step 3 — Suggest branch name convention
Good branch naming: `<ticket-id>/<short-description>`
Example: `MOBILE-123/fix-payment-crash`

If the current branch name doesn't include the ticket ID, suggest renaming:
```bash
git branch -m <new-name>
git push origin --delete <old-name>
git push -u origin <new-name>
```

## Step 4 — Generate PR Jira block
Output this block to add to the PR description:

```
## Jira
[TICKET-ID](https://yourorg.atlassian.net/browse/TICKET-ID)

**Type:** Bug / Feature / Tech Debt
**Priority:** P0 / P1 / P2 / P3
```

## Step 5 — Remind post-merge
After the PR is merged, remind the user to:
- Transition the Jira ticket to "Done" or "In Review"
- Add the PR URL as a link in the Jira ticket
- Close any related sub-tasks
