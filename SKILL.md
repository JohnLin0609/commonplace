---
name: commonplace
description: Spec-Driven note vault that operates from any working directory. Use this skill whenever the user wants to add, ingest, or restructure content in their personal knowledge vault — regardless of where they are in the filesystem. Trigger phrases include "log this", "remember this", "spec this <article/conversation/idea>", "save to my notes", "add to my vault", "rewrite my <topic> note", any URL that starts with `https://claude.ai/share/`, or any of "use <vault-name>", "switch to <vault>", "set up vault". On first use the skill walks the user through a one-time setup wizard that records vault location(s) in a per-machine config; thereafter every operation uses absolute paths from config and is invocable from any directory. Also handles Tier 1 fragment logging, Tier 2 literature/dialogue ingestion, Tier 3 major rewrites with the full Spec Kit phase flow.
---

# Commonplace (global)

A personal knowledge vault with full audit trail, operable from anywhere. The skill stores vault location(s) in a per-machine config, then routes every input to the right operation against the active vault.

## Activation flow (every invocation)

```
1. Load active vault   → see lib/load-active-vault.md
2. Detect intent       → table below
3. Dispatch            → load the matching lib/*.md
4. Execute             → all paths absolute, all git uses `git -C <vault>`
```

## Step 1 — Load active vault

Read `~/.claude/skills/commonplace/config.json` (Linux/Mac) or the equivalent under `%USERPROFILE%\.claude\skills\` (Windows). Resolve the active vault path. If config is missing or empty → trigger setup wizard.

**Detail**: see `lib/load-active-vault.md`.

## Step 2 — Intent dispatch

| User signal | Intent | Detail file |
|-------------|--------|-------------|
| First run / config missing / empty `vaults: {}` | Setup | `lib/setup-wizard.md` |
| "use <name>", "switch to <name>" | Vault switch | `lib/vault-switch.md` |
| "list vaults", "what vault am I on" | Vault status | `lib/vault-switch.md` |
| Input contains `https://claude.ai/share/...` | Tier 2 dialogue | `lib/ingest-dialogue.md` |
| Article quote / external URL / substantive source | Tier 2 literature | `lib/start-spec.md` (lite) |
| "rewrite", "restructure", "reorganize", or detected as multi-file | Tier 3 candidate | `lib/start-spec.md` (heavy) — must propose & confirm |
| Short idea, todo, single-line thought | Tier 1 fragment | `lib/log-fragment.md` |
| "promote daily fragment", "move yesterday's idea" | Promotion | `lib/promote-fragment.md` |
| "what's in my vault", "list my permanent notes" | Read-only query | Use `git -C <vault> ls-files` and Read directly; no detail file needed |

When unsure between Tier 1 and Tier 2, **ask** the user. Do not guess silently.

## Step 3 — Constitution (loaded with vault)

The active vault contains `<vault>/.specify/memory/constitution.md`. **It is the supreme document for that vault**. The skill reads it on every invocation that modifies content. Any conflict between this skill's instructions and the vault's constitution → constitution wins.

Five constitutional principles (canonical content lives in the vault):

1. Conservative first — propose before modifying, wait for confirmation
2. Two-layer architecture — literature and permanent notes never merge
3. No unsolicited file creation — never create new note files without explicit user approval
4. Real links only — `[[]]` targets must be verified to exist
5. Intent before action — structural changes require a spec first

## Step 4 — Per-vault `CLAUDE.md`

Each vault has its own `<vault>/CLAUDE.md` with operational rules (tier definitions, commit conventions, folder structure, etc.). The skill reads this on every modify-class invocation. **The vault's CLAUDE.md may be customized**; the skill follows what the vault says, not what the skill's bundled template says.

## Step 5 — Output discipline

Always tell the user:

- Which vault was operated on (path or nickname)
- What changed (files written, commits made, branch state)
- Where the artifacts live (e.g. `<vault>/20-literature/dialogues/<file>.md`)

Never silently modify. Never assume the user knows which vault is active.

## Cross-platform notes

- Linux / macOS: native bash, no extra setup
- Windows: requires **Git Bash** or **WSL**. The bundled `.sh` scripts (`init-vault.sh`, `create-spec.sh`, `archive-spec.sh`) need a POSIX shell. PowerShell alone won't work.
- Path handling: skill uses absolute paths from config in their native form (Linux: `/home/...`, Windows: `C:\Users\...` or WSL form `/mnt/c/Users/...` if running inside WSL). Config files are per-machine for this reason.

## Bundled assets

```
~/.claude/skills/commonplace/
├── SKILL.md                    # this file (router)
├── config.json                 # YOUR vaults (created at setup, gitignored if skill is in git)
├── config.example.json         # reference structure
├── lib/                        # per-operation detail docs (loaded on demand)
│   ├── setup-wizard.md
│   ├── load-active-vault.md
│   ├── vault-switch.md
│   ├── log-fragment.md
│   ├── ingest-dialogue.md
│   ├── start-spec.md
│   ├── tier3-flow.md
│   └── promote-fragment.md
├── reference/                  # background docs (loaded on demand)
│   ├── workflow.md
│   ├── tier-classification.md
│   ├── dialogue-subtype.md
│   ├── multi-vault.md
│   ├── examples.md
│   └── upgrade.md
├── scripts/
│   └── init-vault.sh           # one-shot vault scaffolder (called by setup wizard)
└── templates/                  # vault scaffolding source (copied at init)
    ├── vault-root/
    ├── specify-tree/
    ├── claude-commands/        # per-vault slash commands (work when user is cd'd into vault)
    └── note-templates/
```

## Dual mode reminder

Two ways to use the system:

1. **Global mode** (this skill): invoke from any directory. Skill resolves vault from config and operates with absolute paths. Primary interface.
2. **Local mode** (per-vault `.claude/commands/`): if you `cd` into a vault, `/spec`, `/plan`, `/save`, etc. work as before. Useful when you're already coding inside the vault for some reason.

Both modes touch the same files. They never conflict because git serializes commits.
