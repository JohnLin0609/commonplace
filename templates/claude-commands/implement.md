---
description: Execute plan/tasks, squash-merge to main, archive the spec
allowed-tools: Read, Write, Edit, Glob, Grep, Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*), Bash(git checkout:*), Bash(git merge:*), Bash(git branch:*), Bash(mv:*), Bash(mkdir:*), Bash(cp:*), Bash(date:*)
---

Execute the active spec's plan/tasks, then squash-merge and archive.

## Preconditions

1. Confirm we're on a `lit/*` or `heavy/*` branch.
2. For heavy tier: confirm `analyze-report.md` exists and all blockers are resolved.
3. Read spec/plan (heavy: also tasks/analyze).

## Execution Phases

### A. Snapshot

For every file in the plan that has a `modify` or `rewrite` action, copy the current version to:

```
.archive/<spec-id>/before/<original-path>
```

Example: `.archive/2026-05-007-rewrite-habit/before/30-permanent/habit-formation.md`

Commit: `backup(<id>): <N> files snapshot`

### B. Main edits (corresponds to plan / tasks Phase B)

Process each file in order. For every file:

1. Show the diff to the user
2. **Wait for user confirmation** (Tier 3: this is one of the six checkpoints, do not skip)
3. Write the file
4. Commit one file per commit: `impl(<id>): <filename> - <brief action>`

**[P] parallel tasks**: after user confirms, you may write multiple files in batch, but commit each separately.

### C. Verification (corresponds to tasks Phase C)

Run verification tasks (grep links, frontmatter checks, walk acceptance criteria).

If verification fails → **stop**, report to user, **do not merge**.

### D. Closeout

After verification passes:

1. `git checkout main`
2. `git merge --squash <branch-name>`
3. **Show the staged content to the user**
4. After confirmation, commit. Format:

   ```
   [Tier 2] <topic brief>

   spec: .specify/archive/2026-05/NNN-<topic>/
   phases: spec → plan → execute
   files affected: <count>
   ```

   Or Tier 3:

   ```
   [Tier 3] <topic brief>

   spec: .specify/archive/2026-05/NNN-<topic>/
   phases: spec → clarify → plan → tasks → analyze → implement
   files affected: <count>
   merged from: heavy/2026-05-NNN-<topic>
   ```

5. Delete the branch: `git branch -D <branch-name>`
6. Move `.specify/specs/YYYY-MM/NNN-<topic>/` to `.specify/archive/YYYY-MM/`
7. Commit the archive move: `archive(<id>): moved to .specify/archive/`

## Failure rollback

If the user halts mid-implement:

- Stay on the branch, **do not** merge
- Keep edits already made on the branch
- Tell the user the options:
  - Adjust plan or tasks, then `/implement` resumes from the breakpoint
  - `git checkout main && git branch -D <branch-name>` discards everything (snapshots in `.archive/` are still kept)
