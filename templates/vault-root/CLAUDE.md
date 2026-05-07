# Vault Operating Rules (CLAUDE.md)

This is the **operational layer** of vault rules. Higher in authority is:

- `.specify/memory/constitution.md` — five inviolable principles. **Always defers to constitution.**

On every session start, you (Claude) must:

1. Read this file
2. Read `.specify/memory/constitution.md`
3. If `.specify/specs/` contains an in-progress spec (not yet archived), read its `spec.md` and `plan.md`

---

## Three-Tier Classification

For every input the user drops, **classify the tier first**, then run the matching flow. When unsure, ask.

### Tier 1 — Fleeting (commit only)

**Detect**: short ideas, scraps, single quotes, todos. Brief, no engagement with existing structure.

**Flow**:

- Clear topic → append to the corresponding existing note, with date as subsection heading
- Vague → append to today's daily note
- Use `- ` prefix with a `HH:MM` timestamp
- One commit per fragment
- No spec, no branch

### Tier 2 — Literature (lite SDD)

**Detect**: article quotes, URL content, external sources requiring the literature → permanent two-layer treatment.

**Subtype — Dialogue**: when input contains a `https://claude.ai/share/...` URL, this is a *web-Claude dialogue* belonging to the dialogue subtype.

- Route to `/spec-dialogue <link>` instead of `/spec`
- Note lives at `20-literature/dialogues/claude-<topic>-<YYYY-MM-DD>.md`
- Uses `templates/literature-dialogue.md` (preserves Q&A turns, full verbatim)
- Frontmatter has `subtype: dialogue`, `verified: false` (you set to true/partial after fact-checking)
- Snapshot the full transcript **before** doing anything else (share links can be revoked)
- Same Tier 2 lite flow otherwise (spec → plan → execute → squash-merge → archive)

**Flow** (article-style):

1. Run `/spec` — write `.specify/specs/YYYY-MM/NNN-<topic>/spec.md` (intent + rationale)
2. Open a short-lived branch: `lit/YYYY-MM-NNN-<topic>`
3. Run `/plan` — write `plan.md` in the same folder (which files, what changes)
4. Wait for user confirmation of the plan
5. Execute (write literature note + permanent note as needed)
6. Squash-merge to main, **delete** the branch
7. Move `.specify/specs/YYYY-MM/NNN-<topic>/` into `.specify/archive/YYYY-MM/`

### Tier 3 — Major Rewrite (full SDD, six phases)

**Trigger condition**: **Claude detects + proposes; user must explicitly confirm** to enter. Detection signals:

- Modifies > 3 existing permanent notes
- Full rewrite of a permanent note (>30% content changed)
- Cross-folder note relocation
- Restructuring of the tag hierarchy
- User language contains "rewrite", "restructure", "reorganize", "refactor", "redo entirely"

If detected → propose: "This looks like Tier 3 (major rewrite). Enter that flow?" Wait for confirmation.

**Six phases** (each ends at a user checkpoint):

| Phase | Command | Output | User involvement |
|-------|---------|--------|------------------|
| 1 | `/spec` | `spec.md` (intent, why) | Confirm intent |
| 2 | `/clarify` | Q&A section in spec.md | Answer questions |
| 3 | `/plan` | `plan.md` (which files, what changes) | Confirm plan |
| 4 | `/tasks` | `tasks.md` (concrete steps) | Confirm sequence |
| 5 | `/analyze` | `analyze-report.md` (consistency check) | Confirm no blockers |
| 6 | `/implement` | Actual vault edits | Confirm squash-merge |

**Branch and merge**:

- Branch: `heavy/YYYY-MM-NNN-<topic>`
- Merge: squash-merge to main (six phases compressed into one commit)
- After merge: **delete** the branch
- Move the entire `.specify/specs/<id>/` into `.specify/archive/`

---

## Folder Structure

| Path | Purpose |
|------|---------|
| `00-inbox/` | Holding area when Claude can't classify confidently |
| `10-daily/` | Daily notes `YYYY-MM-DD.md`, template `templates/daily.md` |
| `20-literature/` | Archived external sources (layer 1 of two-layer) |
| `20-literature/dialogues/` | Web-Claude dialogues (subtype with own template) |
| `30-permanent/` | Personal thinking notes (layer 2 of two-layer) |
| `40-projects/` | Active projects |
| `50-areas/` | Ongoing areas of interest |
| `60-archive/` | Concluded, no longer active note content |
| `templates/` | Note templates, **read-only** |
| `.specify/memory/` | constitution.md (read, do not modify) |
| `.specify/specs/YYYY-MM/NNN-<topic>/` | **In-progress** spec/plan/tasks/analyze |
| `.specify/archive/YYYY-MM/NNN-<topic>/` | **Completed** spec packages |
| `.specify/templates/` | Templates for spec/plan/etc. |
| `.specify/scripts/` | Automation scripts |
| `.archive/` | Pre-modification snapshots (auto-generated) |
| `.claude/` | Claude Code config (commands, do not touch) |

---

## Commit Message Convention

**Tier 1**: `<verb> <object>: <brief>`

```
log daily/2026-05-07: scattered thoughts on writing process
append permanent/atomic-habits: 1% rule reflection
```

**Tier 2** (visible on main after squash-merge):

```
[Tier 2] literature/clear-atomic-habits + permanent/habit-design

spec: .specify/archive/2026-05/003-clear-atomic-habits/
phases: spec → plan → execute
files affected: 2
```

**Tier 2 dialogue** (Claude.ai share-link ingestion):

```
[Tier 2 dialogue] react server components

spec: .specify/archive/2026-05/004-react-server-components/
files: 20-literature/dialogues/claude-react-server-components-2026-05-07.md
verified: false (set true/partial after manual review)
```

**Tier 3** (visible on main after squash-merge):

```
[Tier 3] rewrite permanent/habit-formation as four-step model

spec: .specify/archive/2026-05/007-rewrite-habit-formation/
phases: spec → clarify → plan → tasks → analyze → implement
files affected: 4
merged from: heavy/2026-05-007-rewrite-habit-formation
```

---

## Frontmatter Specification

All notes:

```yaml
---
created: YYYY-MM-DD
tags: [tag1, tag2]
aliases: []
---
```

Literature notes additionally: `type: literature`, `source: <URL>`, `author`, `accessed`
Permanent notes additionally: `type: permanent`, `related: []`

---

## Tag Conventions

- Use underscores in multi-word tags: `#writing_process`
- Hierarchy via `/`: `#project/active`, `#book/read`
- Maximum three levels deep
- Before introducing a new tag, grep the vault for similar existing ones (prevent fragmentation)

---

## Do Not Touch

- `.obsidian/`
- `.git/`
- `.claude/`
- `.archive/`
- `.specify/memory/` (read-only)
- `templates/` (read-only)

---

## Per-Input SOP (always)

1. **Classify tier** — Tier 1 / 2 / 3?
   - Unsure → ask
   - Detected as Tier 3 → **must propose and confirm** before entering
2. **Find the target location** — Glob/Grep for existing notes, list candidates
3. **Run the right flow**:
   - Tier 1 → propose + confirm + execute + commit
   - Tier 2 → `/spec` → `/plan` → confirm → execute → squash-merge → archive
   - Tier 3 → six phases, each with confirmation
4. **Every commit corresponds to one meaningful unit of work**

---

## Daily Fragment Promotion (independent flow)

When the user says a fragment in a daily note has crystallized into a clear topic and should be moved:

1. In the target topic note, add a new section and **copy** the content over
2. In the daily note, delete the original line and replace with `- [[moved to 30-permanent/xxx]]`
3. Commit both file changes together
4. Message: `promote daily fragment: <brief> → permanent/xxx`

**If promoting ≥3 fragments into a brand-new permanent note, switch to Tier 2 flow** (because it involves new file creation + multi-file modification).
