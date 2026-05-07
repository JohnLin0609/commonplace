---
description: Tier 1 generic commit (fleeting content)
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*), Bash(git branch:*)
---

## Context
- Current branch: !`git branch --show-current`
- Status: !`git status --short`
- Diff summary: !`git diff HEAD --stat`

## Task

For Tier 1 (fleeting) commits only. If currently on a `lit/*` or `heavy/*` branch, **stop** and tell the user — those branches must complete via `/implement`, not `/save`.

Then:

1. Follow the Tier 1 commit convention in CLAUDE.md
2. Format: `<verb> <object>: <brief>` in lowercase, English (or user's preferred natural language for content references)
3. Don't tag with [Tier 1] (omission = Tier 1)
4. If the diff spans multiple logical types (touches daily AND permanent AND literature), list them and ask whether to split into multiple commits
5. Re-run `git diff` immediately before committing to confirm no unexpected changes
