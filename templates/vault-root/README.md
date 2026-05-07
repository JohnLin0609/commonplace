# Obsidian + Claude Code + Spec-Driven Vault

This vault was scaffolded by the `commonplace` Claude Code skill. It combines Obsidian's note-taking with Spec Kit's deliberate documentation flow to leave a complete audit trail of every structural change.

## First-time setup

```bash
# Initialize git
git init
git add .
git commit -m "Initial vault setup"

# (Optional) push to a remote
git remote add origin git@github.com:you/your-vault.git
git push -u origin main
```

## Open in Obsidian

Obsidian → Open another vault → Open folder as vault → select this folder.

Enable the Templates plugin: Settings → Core plugins → Templates → on. Set Template folder location to `templates`.

## Run Claude Code

```bash
cd <this-folder>
claude
```

Claude reads automatically on startup:

1. `.specify/memory/constitution.md` (supreme authority)
2. `CLAUDE.md` (operational rules)
3. Any in-progress specs under `.specify/specs/`

## Three-tier classification

| Tier | Use | Phases | Files generated |
|------|-----|--------|-----------------|
| 1 | Fleeting ideas, todos, single quotes | Direct commit | None |
| 2 | Articles, URLs, external sources | spec → plan → execute | `spec.md`, `plan.md` |
| 2 (dialogue) | Claude.ai web conversations (share link) | `/spec-dialogue` flow | dialogue note + spec |
| 3 | Major rewrites, restructuring | spec → clarify → plan → tasks → analyze → implement | Full set |

Tier 3 is **proposed by Claude, confirmed by user**.

The **dialogue subtype** lets you ingest a Claude.ai share link with `/spec-dialogue <link>`. The full transcript is saved verbatim under `20-literature/dialogues/`, with `verified: false` until you fact-check it.

## Common slash commands

```
/spec            Start Tier 2/3 flow, write spec.md
/spec-dialogue   Ingest a Claude.ai share link as a dialogue-type note
/clarify         (Tier 3) Q&A clarification
/plan        Derive plan.md from spec
/tasks       (Tier 3) Decompose plan into tasks
/analyze     (Tier 3) Consistency + impact check
/implement   Execute, squash-merge, archive

/save        Tier 1 commit
/promote     Daily fragment → permanent note
```

## Scripts

```bash
.specify/scripts/create-spec.sh lite "<topic-slug>"   # create lite spec
.specify/scripts/create-spec.sh heavy "<topic-slug>"  # create heavy spec
.specify/scripts/archive-spec.sh 2026-05/007-xxx      # archive completed spec
```

You generally don't run these directly — slash commands invoke them in the background.

## File overview

```
CLAUDE.md                                Operational rules
AGENTS.md                                Generic AI agent onboarding
README.md                                this file
.gitignore

.specify/
  memory/constitution.md                 5 inviolable principles (supreme)
  templates/spec-lite-template.md
  templates/spec-heavy-template.md
  templates/plan-template.md
  templates/tasks-template.md            (Tier 3)
  templates/analyze-template.md          (Tier 3)
  scripts/create-spec.sh
  scripts/archive-spec.sh
  specs/                                 in-progress specs (grouped by year-month)
  archive/                               completed specs (grouped by year-month)

.claude/commands/
  spec.md, spec-dialogue.md, clarify.md, plan.md, tasks.md, analyze.md, implement.md
  save.md, promote.md

templates/
  daily.md, literature.md, literature-dialogue.md, permanent.md

00-inbox/                                Inbox for unclassified content
10-daily/                                Daily notes
20-literature/                           External source archives
20-literature/dialogues/                 Claude.ai web dialogues (verbatim)
30-permanent/                            Personal thinking notes
40-projects/                             Active projects
50-areas/                                Ongoing areas
60-archive/                              Concluded note content

.archive/                                Pre-modification snapshots (auto)
```

## What to expect (psychology)

Tier 3 with six checkpoints is **deliberately tedious**. You signed up for this — full traceability has a cost. Expect:

- **Week 1**: Every Tier 2/3 flow feels like friction. You'll want to skip steps.
- **Week 2**: You'll start trusting Claude's judgment for some checkpoints.
- **Week 3+**: Consider relaxing (see "Easing the friction" below).

## Easing the friction (after you're confident)

Edit `CLAUDE.md` (not constitution) to relax:

1. **Reduce Tier 3 checkpoints** from 6 to 3 or 2 (combine adjacent phases)
2. **Auto-walk Tier 2** — skip user confirmation between spec and plan when content is unambiguous
3. **Auto-trigger heavy** — let Claude enter Tier 3 without asking when signals are very clear

Commit these `CLAUDE.md` changes formally (so they're stable across sessions).

## Modifying the constitution

Modifying `.specify/memory/constitution.md` is a big deal. Procedure:

1. You manually edit the file
2. Commit message starts with `[CONSTITUTION CHANGE]`
3. Body explains: which article changed, before → after, why

Claude will not propose constitution changes. If during execution it finds a principle conflicting with reality, it surfaces the observation and lets you decide.
