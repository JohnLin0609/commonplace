# Tier 3 Flow (Heavy Spec Kit, six checkpoints)

Full Spec-Kit phase walkthrough for major rewrites. Adapts the per-vault `/clarify`, `/tasks`, `/analyze`, `/implement` commands for global mode.

## Entry condition

Already on a `heavy/<YYYY-MM>-<NNN>-<topic-slug>` branch with a written `spec.md`. Reached this from `lib/start-spec.md` after user confirmed entering Tier 3.

## Six phases

| Phase | What | Detail below | User checkpoint |
|-------|------|--------------|-----------------|
| 1. spec | (already done in start-spec.md) | — | confirmed |
| 2. clarify | Q&A round | § Clarify | 3-5 questions answered |
| 3. plan | which files, what changes | § Plan | confirm plan |
| 4. tasks | concrete steps | § Tasks | confirm sequence |
| 5. analyze | consistency + impact check | § Analyze | confirm no blockers |
| 6. implement | execute → squash → archive | § Implement | confirm each diff + final merge |

## § Clarify

1. Read current `spec.md`
2. Identify ambiguous/uncovered points. Candidates:
   - Scope boundaries unclear
   - Term ambiguity
   - Conflict risk with existing notes
   - Hidden assumptions
   - Constitution edge cases
3. Use `ask_user_input_v0` for 3-5 questions. Mix select-style and free-text where appropriate.
4. Write Q&A into spec.md's "Clarifications" section
5. If answers change Scope or Acceptance Criteria, update those sections too
6. Show updated spec.md, wait for "OK"
7. Commit:
   ```bash
   git -C "<vault>" add <spec-path>/spec.md
   git -C "<vault>" commit -m "clarify(<NNN>): N Q&A items"
   ```

## § Plan

Same as Tier 2 lite plan (`lib/start-spec.md` Phase 5), but with stricter:

- Larger affected file count → more careful link verification
- For each "rewrite" action, snapshot decision: backup to `<vault>/.archive/<spec-id>/before/` will be made in implement phase A; mention in plan
- For backlinks: grep for who currently links to affected notes, list in plan
- Constitution self-check: walk all five articles explicitly, list compliance

Commit:
```bash
git -C "<vault>" commit -m "plan(<NNN>): <N> files affected, <create/edit/rewrite>, <M> backlinks impacted"
```

## § Tasks

1. Copy `<vault>/.specify/templates/tasks-template.md` → spec folder's `tasks.md`
2. Decompose plan into:
   - **Phase A — Preparation**: snapshots, file list verification, link existence check
   - **Phase B — Execution**: at least one task per affected file; mark `[P]` for parallelizable
   - **Phase C — Verification**: at least one task per spec acceptance criterion
   - **Phase D — Closeout**: leave template defaults (handled by implement)
3. Granularity: one task = 1-3 tool calls. Too big → split.
4. Dependencies: `→` for hard, `[P]` for parallel.
5. Show, confirm. Commit:
   ```bash
   git -C "<vault>" commit -m "tasks(<NNN>): <total> items, <N> parallel groups"
   ```

## § Analyze

1. Copy `<vault>/.specify/templates/analyze-template.md` → spec folder's `analyze-report.md`
2. **A — Internal consistency** (spec ↔ plan ↔ tasks):
   - Every "will do" in spec has plan entry
   - Every plan file has a task
   - Every task corresponds to a plan item
   - No scope creep
3. **B — Constitution compliance**: walk five articles, flag violations
4. **C — Vault impact** (most valuable):
   - Backlinks: `grep -rn "\[\[<note>\]\]" <vault>/30-permanent/ <vault>/40-projects/` for each affected note
   - Orphan check: would any note become disconnected?
   - Tag fragmentation: `grep -rh "^tags:" <vault>/30-permanent/ | tr ',' '\n' | sort | uniq -c | sort -rn`
5. **D — Risks**: list with severity
6. **E — Recommendations**: must-fix, should-fix, can-ignore
7. Show report. User confirms either:
   - "OK, no blockers, go to implement"
   - "Fix X first" → loop back to plan or tasks
8. Commit:
   ```bash
   git -C "<vault>" commit -m "analyze(<NNN>): <X> blockers, <Y> recommendations"
   ```

## § Implement

### A. Snapshot

For every file in plan with `modify` or `rewrite` action:
```bash
mkdir -p "<vault>/.archive/<YYYY-MM>-<NNN>-<topic-slug>/before/<dir>"
cp "<vault>/<original-path>" "<vault>/.archive/<YYYY-MM>-<NNN>-<topic-slug>/before/<original-path>"
```

Commit:
```bash
git -C "<vault>" add .archive/<YYYY-MM>-<NNN>-<topic-slug>/
git -C "<vault>" commit -m "backup(<NNN>): N files snapshot"
```

### B. Main edits

For each file (in task order):
1. Show diff
2. **Wait for user confirmation** (this is one of the six checkpoints — do not skip)
3. Write
4. Commit one file per commit:
   ```bash
   git -C "<vault>" commit -m "impl(<NNN>): <filename> - <brief>"
   ```

[P] tasks may be batched into single commits with explicit "OK to batch".

### C. Verification

Run verification tasks. If any fail → **stop, do not merge**. Report to user; allow them to:
- Fix and rerun verification
- Abort entire spec (manual: `git checkout main && git branch -D <branch>`)

### D. Closeout

```bash
git -C "<vault>" checkout main
git -C "<vault>" merge --squash heavy/<YYYY-MM>-<NNN>-<topic-slug>
# Show staged content
git -C "<vault>" commit -m "[Tier 3] <topic-brief>

spec: .specify/archive/<YYYY-MM>/<NNN>-<topic-slug>/
phases: spec → clarify → plan → tasks → analyze → implement
files affected: <N>
merged from: heavy/<YYYY-MM>-<NNN>-<topic-slug>"

git -C "<vault>" branch -D heavy/<YYYY-MM>-<NNN>-<topic-slug>
git -C "<vault>" mv .specify/specs/<YYYY-MM>/<NNN>-<topic-slug> .specify/archive/<YYYY-MM>/
git -C "<vault>" commit -m "archive(<YYYY-MM>-<NNN>-<topic-slug>): moved to .specify/archive/"
```

## Failure rollback

If user halts at any phase:
- Stay on branch, do not merge
- Keep edits already on branch
- Tell user options:
  - Resume `/implement` from breakpoint after adjustments
  - Abandon: `git -C <vault> checkout main && git -C <vault> branch -D <branch>` (snapshots in `.archive/` retained)

## Output

> ✓ Tier 3 spec completed on vault: **default**
>
> Spec: `.specify/archive/<YYYY-MM>/<NNN>-<topic-slug>/`
> 6 phases passed all checkpoints
> Files affected: <list>
> Squash-merged commit: <hash>
