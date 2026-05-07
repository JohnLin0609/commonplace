# Workflow Reference

Detailed operational guide. Loaded on demand by `SKILL.md`. The vault's own `CLAUDE.md` is the canonical operational rulebook; this file mirrors it for skill-level reference.

## Two modes of invocation

This skill operates in two modes, both backed by the same data:

1. **Global mode** (preferred, v3+): invoke from any directory. Skill resolves vault from `~/.claude/skills/commonplace/config.json` and operates with absolute paths. All `git` commands use `git -C <vault>`. See `lib/load-active-vault.md`.

2. **Local mode** (legacy, vault-local): if you `cd` into a vault, the per-vault `.claude/commands/` provides `/spec`, `/plan`, `/save`, etc. operating on the current directory. Useful when you're already inside the vault.

Both modes touch the same files. Git serializes commits, so they never conflict.

## The full Tier 3 lifecycle

```
user drops content
    ↓
classify tier (ask if unsure)
    ↓
detect "this is heavy" → propose to user → user confirms
    ↓
/spec        → write spec.md           → user confirms ✓ checkpoint 1
    ↓
/clarify     → Q&A → fill spec.md      → user answers  ✓ checkpoint 2
    ↓
/plan        → write plan.md           → user confirms ✓ checkpoint 3
    ↓
/tasks       → write tasks.md          → user confirms ✓ checkpoint 4
    ↓
/analyze     → write analyze-report.md → user confirms ✓ checkpoint 5
    ↓
/implement   → execute → squash-merge  → user confirms ✓ checkpoint 6
    ↓
archive spec into .specify/archive/
```

Six checkpoints. This is intentional friction; it's the price of full traceability.

## The Tier 2 lifecycle

```
user drops article content
    ↓
detect "this is literature" (automatic, no confirmation)
    ↓
/spec        → write spec.md           → user confirms ✓
    ↓
/plan        → write plan.md           → user confirms ✓
    ↓
execute      → write notes per plan    → user confirms each diff ✓
    ↓
squash-merge to main, delete branch, archive spec
```

## The Tier 2 dialogue lifecycle

When the input contains a `https://claude.ai/share/...` URL:

```
user pastes share link
    ↓
detect "Claude.ai share" → route to /spec-dialogue
    ↓
WebFetch + parse turns + write dialogue note + commit immediately (snapshot, locks content)
    ↓
/spec        → intent of saving         → user confirms ✓
    ↓
summary      → Claude proposes 3-6 highlights, user picks → confirms ✓
    ↓
related      → grep existing dialogues, propose links → user confirms ✓
    ↓
permanent?   → optionally start a permanent note for distilled takeaways
    ↓
squash-merge to main, delete branch, archive spec
```

See `dialogue-subtype.md` for the full reference.

## Tier 1: just commit

No spec, no branch, no ceremony. Append + `/save`.

## Branch naming

- Lite: `lit/2026-05-NNN-<topic-slug>`
- Heavy: `heavy/2026-05-NNN-<topic-slug>`

Both are short-lived. Squash-merged to main, then deleted.

## Folder under `.specify/specs/` and `.specify/archive/`

```
.specify/specs/
  └── 2026-05/
      ├── 001-clear-atomic-habits/
      │   ├── spec.md
      │   └── plan.md
      └── 007-rewrite-habit-formation/
          ├── spec.md
          ├── plan.md
          ├── tasks.md
          └── analyze-report.md
```

After completion, the entire numbered folder moves to `.specify/archive/2026-05/`.

## Constitution enforcement

Five articles, all enforced by Claude as it walks through any phase. The most common violations to watch:

- **Article 3**: Claude wants to create a new note "because the content is rich" → must ask first
- **Article 4**: Claude writes `[[some-note]]` without verifying — always grep first
- **Article 5**: Claude starts editing without writing a spec on a multi-file change

If the user asks Claude to do something that would violate the constitution, **don't do it silently** — surface the conflict, point at the article, and let the user choose to either:
- Withdraw the request
- Amend the constitution (with `[CONSTITUTION CHANGE]` commit)
