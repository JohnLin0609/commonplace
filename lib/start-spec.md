# Start Spec (Tier 2 article / Tier 3 rewrite)

The non-dialogue Tier 2 and Tier 3 spec entry point. Adapts `/spec` for global mode.

## Triggers

**Tier 2 (lite)**:
- Article quote, paper, blog snippet
- External URL with substantive content (not a Claude.ai share)
- "spec this article", "save this paper"

**Tier 3 (heavy)**:
- "rewrite my <topic> note"
- "restructure ..."
- "reorganize ..."
- "refactor ..."
- Detected: would touch >3 existing notes, or would rewrite >30% of one
- **Must propose & confirm** — never enter Tier 3 silently

## Procedure

### Phase 0 — Active vault loaded, working tree clean

(Same as `lib/ingest-dialogue.md` Phase 0.)

### Phase 1 — Tier classification

Read user's content. Classify:

- Tier 2 article → continue with this file
- Tier 3 candidate → propose:
  > This looks like Tier 3 (major rewrite). Six checkpoints ahead. Enter Tier 3 flow?

  Wait for explicit confirmation. If yes → switch to `lib/tier3-flow.md`. If no, ask user how to handle (Tier 2? Just log?).

### Phase 2 — Resolve next NNN and topic slug

Same as ingest-dialogue, except for non-dialogue we don't have a snapshot phase.

```bash
ls "<vault>/.specify/specs/$(date +%Y-%m)/" 2>/dev/null | grep -E '^[0-9]{3}-' | sort | tail -1
```

### Phase 3 — Spec.md

1. Create `<vault>/.specify/specs/<YYYY-MM>/<NNN>-<topic-slug>/`
2. Open branch:
   - Tier 2 lite → `lit/<YYYY-MM>-<NNN>-<topic-slug>`
   - Tier 3 heavy → `heavy/<YYYY-MM>-<NNN>-<topic-slug>`
   ```bash
   git -C "<vault>" checkout -b "<branch>"
   ```
3. Copy template:
   - Lite → `<vault>/.specify/templates/spec-lite-template.md` → `spec.md`
   - Heavy → `<vault>/.specify/templates/spec-heavy-template.md` → `spec.md`
4. Fill spec.md based on user's input:
   - **Source**: paste the original content verbatim (constitution Article 5: intent before action; the source is part of intent)
   - **Intent**: ask user "why is this worth keeping?" if not obvious
   - **Scope**: list expected affected notes; verify each via `Bash test -f`
   - For heavy tier: also fill long-term impact, in/out of scope sections
5. Show spec.md, wait for confirmation.
6. Commit:
   ```bash
   git -C "<vault>" add .specify/specs/<YYYY-MM>/<NNN>-<topic-slug>/spec.md
   git -C "<vault>" commit -m "spec(<NNN>-<topic-slug>): start - <topic>"
   ```

### Phase 4 — Branch by tier

**If Tier 2 (lite)**: proceed to plan. (Continued in this file below.)

**If Tier 3 (heavy)**: switch to `lib/tier3-flow.md` for the full six-phase walkthrough (clarify → plan → tasks → analyze → implement).

## Tier 2 lite — Plan & execute

### Phase 5 — plan.md

1. Copy `<vault>/.specify/templates/plan-template.md` → `plan.md` in spec folder
2. Fill plan.md:
   - List affected files (use Glob)
   - For each file: current state (read if exists), action, frontmatter changes
   - Verify all `[[]]` link targets via `Bash test -f` (constitution Article 4)
   - Note any new file creations (constitution Article 3 → these need explicit user approval; mark them in plan)
3. Show plan, wait for confirmation:
   - "OK" → execute
   - "change X" → revise

4. Commit:
   ```bash
   git -C "<vault>" add .specify/specs/<YYYY-MM>/<NNN>-<topic-slug>/plan.md
   git -C "<vault>" commit -m "plan(<NNN>): <N> files affected, <create/edit/rewrite>"
   ```

### Phase 6 — Execute

For each file in plan, in order:
1. Apply the modification using Read + Write/Edit
2. Show diff using `git -C "<vault>" diff`
3. Wait for user confirmation (constitution Article 1)
4. Commit one file per commit:
   ```bash
   git -C "<vault>" add <relative-path>
   git -C "<vault>" commit -m "impl(<NNN>): <filename> - <brief action>"
   ```

### Phase 7 — Closeout

(Same as ingest-dialogue's Phase 6.)

```bash
git -C "<vault>" checkout main
git -C "<vault>" merge --squash <branch>
# show staged
git -C "<vault>" commit -m "[Tier 2] <topic>

spec: .specify/archive/<YYYY-MM>/<NNN>-<topic-slug>/
phases: spec → plan → execute
files affected: <N>"
git -C "<vault>" branch -D <branch>
git -C "<vault>" mv ".specify/specs/<YYYY-MM>/<NNN>-<topic-slug>" ".specify/archive/<YYYY-MM>/"
git -C "<vault>" commit -m "archive(<YYYY-MM>-<NNN>-<topic-slug>): moved to .specify/archive/"
```

## Final output to user

> ✓ Tier 2 spec completed on vault: **default**
>
> Files: <list>
> Spec archived: `.specify/archive/<YYYY-MM>/<NNN>-<topic-slug>/`

## See also

- `lib/tier3-flow.md` — full six-phase heavy flow
- `reference/workflow.md` — diagrams and lifecycle reference
- `reference/tier-classification.md` — edge cases for tier choice
