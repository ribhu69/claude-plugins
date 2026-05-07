---
name: changelog
description: Generate structured release notes and changelog from git commits since the last tag
---

# Changelog Generator

When invoked, generate formatted release notes from git history.

## Step 1 — Determine range
- Run `git tag --sort=-version:refname | head -5` to see recent tags
- If user specified a version (e.g. `/changelog v2.1.0`), use that as the base tag
- Otherwise use the most recent tag
- Range: `git log <last-tag>..HEAD --oneline --no-merges`

## Step 2 — Categorize commits
Group commits into categories by reading their messages:

- **New Features** — `feat:`, `add`, `implement`, `introduce`
- **Bug Fixes** — `fix:`, `bug`, `crash`, `resolve`, `correct`
- **Improvements** — `improve`, `enhance`, `optimize`, `update`, `refactor`
- **UI/UX Changes** — `ui:`, `design`, `layout`, `animation`, `accessibility`
- **Performance** — `perf:`, `performance`, `speed`, `memory`
- **Dependencies** — `deps:`, `upgrade`, `bump`
- **Internal / Dev** — `chore:`, `test:`, `ci:`, `docs:` (omit from user-facing notes)

## Step 3 — Format output

### Developer Changelog (for PRs / internal)
```
## [VERSION] — YYYY-MM-DD

### New Features
- Brief description (#PR or commit)

### Bug Fixes
- Brief description (#PR or commit)

### Improvements
- Brief description
```

### App Store Release Notes (user-facing, plain language)
```
What's new in this version:

• Feature description in plain language
• Bug fix description
• Improvement description
```

## Step 4 — Output
Print both formats and ask the user which they want, or if they want both saved to `CHANGELOG.md`.
