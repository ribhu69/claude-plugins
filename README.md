# claude-plugins

Personal Claude Code skills and workflow automation for iOS development.

## What is this?

[Claude Code](https://claude.ai/code) supports custom **skills** — markdown files that define slash commands Claude follows step-by-step in your sessions. This repo is a curated set of skills tailored to iOS development workflows: PR creation, code review, releases, and git hygiene.

## Skills

| Command | Description |
|---|---|
| `/pr-create` | Creates a structured PR with title, description, test plan, and Jira link |
| `/swift-review` | iOS/Swift code review covering memory, thread safety, and best practices |
| `/changelog` | Generates release notes and App Store copy from git history |
| `/jira-pr` | Extracts Jira ticket from branch name and links it to your PR |
| `/release-prep` | Complete pre-release checklist for iOS — version bump to App Store |
| `/git-workflow` | Squash commits, rebase, stash, cherry-pick, and branch cleanup |

## Install

```bash
git clone https://github.com/ribhu69/claude-plugins.git
cd claude-plugins
chmod +x install.sh
./install.sh
```

Skills are copied to `~/.claude/skills/`. Claude Code picks them up automatically — just use `/skill-name` in any session.

## Hooks (optional)

Copy `hooks/settings-template.json` into your project's `.claude/settings.json` to enable automated behaviors that run before/after Claude's tool calls. Edit the commands to fit your workflow.

## Structure

```
claude-plugins/
├── skills/
│   ├── pr-create.md
│   ├── swift-review.md
│   ├── changelog.md
│   ├── jira-pr.md
│   ├── release-prep.md
│   └── git-workflow.md
├── hooks/
│   └── settings-template.json
├── install.sh
└── README.md
```

## Adding your own skills

Create a `.md` file in `skills/` with this frontmatter:

```markdown
---
name: my-skill
description: What this skill does
---

# My Skill

Steps for Claude to follow...
```

Then run `./install.sh` to install it.
