#!/usr/bin/env bash
set -e

SKILLS_DIR="$HOME/.claude/skills"

echo "Installing claude-plugins..."

mkdir -p "$SKILLS_DIR"

for skill in skills/*.md; do
  cp "$skill" "$SKILLS_DIR/"
  echo "  Installed: $skill"
done

echo ""
echo "Done! Skills installed to $SKILLS_DIR"
echo ""
echo "Available slash commands in Claude Code:"
echo "  /pr-create      — Create a structured pull request"
echo "  /swift-review   — iOS/Swift code review checklist"
echo "  /changelog      — Generate release notes from git log"
echo "  /jira-pr        — Link branch to Jira ticket"
echo "  /release-prep   — Full iOS release checklist"
echo "  /git-workflow   — Squash, rebase, stash, and more"
echo ""
echo "Optional: copy hooks/settings-template.json into your project's"
echo ".claude/settings.json to enable automated hook behaviors."
