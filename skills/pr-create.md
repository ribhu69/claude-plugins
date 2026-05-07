---
name: pr-create
description: Create a well-structured pull request with description, test plan, and Jira linking
---

# PR Create

When invoked, follow these steps to create a polished pull request.

## Step 1 — Gather context
- Run `git log main..HEAD --oneline` to see all commits on this branch
- Run `git diff main...HEAD --stat` to understand files changed
- Check the branch name for a Jira ticket ID (e.g. `MOBILE-1234`, `IOS-5678`)

## Step 2 — Determine PR title
- Format: `[JIRA-ID] Short imperative description` (e.g. `[MOBILE-123] Fix crash on payment confirmation screen`)
- If no Jira ID found in branch name, ask the user for it
- Keep title under 72 characters

## Step 3 — Write PR body using this template

```
## Summary
<!-- What does this PR do? 1-3 bullet points -->

## Motivation
<!-- Why is this change needed? Reference Jira ticket if applicable -->
Jira: [TICKET-ID](https://jira.atlassian.net/browse/TICKET-ID)

## Changes
<!-- Key technical decisions or notable changes -->

## Test Plan
- [ ] Unit tests added/updated
- [ ] UI tested on iPhone (latest iOS)
- [ ] UI tested on iPhone (minimum supported iOS)
- [ ] iPad tested (if applicable)
- [ ] Tested on device (not just simulator)
- [ ] Accessibility checked (VoiceOver, Dynamic Type)
- [ ] No new warnings introduced

## Screenshots / Screen Recording
<!-- Required for any UI changes. Delete if not applicable -->

## Notes for Reviewer
<!-- Anything the reviewer should pay special attention to -->
```

## Step 4 — Create the PR
- Run `gh pr create --title "<title>" --body "<body>"` with the filled-in content
- If `gh` is not available, print the filled template for the user to paste manually
- After creation, print the PR URL

## Step 5 — Post-creation
- Remind the user to assign reviewers and add labels
- If a Jira ticket ID was found, remind them to link the PR in Jira
