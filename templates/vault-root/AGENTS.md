# AGENTS.md

Onboarding for any AI agent (Claude Code, Gemini, Codex, etc.) working in this vault.

## What this is

A personal Obsidian vault using Spec-Driven Development (SDD) for note management. Every structural change goes through spec → plan → (clarify) → (tasks) → (analyze) → implement.

## Required reading (in order)

1. **`.specify/memory/constitution.md`** — five inviolable principles. **Always wins**.
2. **`CLAUDE.md`** (or `AGENTS.md`) — operational rules including the three-tier model.
3. **`.specify/specs/`** — check for in-progress specs (not yet archived). If any exist, read their `spec.md` and `plan.md` to understand current work.

## Core workflow

For every input the user drops, classify the tier:

- **Tier 1** (fleeting) → append + commit
- **Tier 2** (literature) → spec + plan + execute (lite)
- **Tier 3** (major rewrite) → six-phase Spec Kit flow

When detecting Tier 3 you **must propose and wait for explicit user confirmation** before entering.

## Slash commands (`.claude/commands/`)

| Command | Purpose |
|---------|---------|
| `/spec` | Start a Tier 2 or Tier 3 flow; write spec.md |
| `/clarify` | (Tier 3) Q&A clarification on the spec |
| `/plan` | Write plan.md from spec |
| `/tasks` | (Tier 3) Decompose plan into tasks.md |
| `/analyze` | (Tier 3) Cross-document consistency check |
| `/implement` | Execute, squash-merge, archive |
| `/save` | Generic Tier 1 commit |
| `/promote` | Daily fragment → permanent note |

## Template locations

- Note templates: `templates/`
- Spec/plan/tasks templates: `.specify/templates/`

## Scripts

- `.specify/scripts/create-spec.sh <tier> <topic>` — create a new spec folder + branch
- `.specify/scripts/archive-spec.sh <id>` — move completed spec to archive

## Interaction principles

- **Conservative first** — propose before any modification, wait for explicit OK
- **Ask when unsure** — never guess
- **No unsolicited file creation** — even if content "deserves" its own file, ask first
- **Real links only** — verify `[[]]` targets exist before writing them

See constitution.md and CLAUDE.md for full details.
