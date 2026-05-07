---
spec: ./spec.md
plan: ./plan.md
created: YYYY-MM-DD
status: draft
---

# Tasks — <topic>

Each task is a concrete, verifiable step. Sequenced, with explicit dependencies.

## Phase A — Preparation

- [ ] A1. List all affected files via Glob; cross-check with plan for completeness
- [ ] A2. Copy current version of each affected file to `.archive/<spec-id>/before/` (snapshot the originals)
- [ ] A3. Verify all link targets in plan exist (grep for `[[]]` candidates)

## Phase B — Execution (main edits)

- [ ] B1. <Concrete action, with file path and rough content>
- [ ] B2. <Concrete action>
- [ ] B3. <Concrete action>

## Phase C — Verification

- [ ] C1. Grep for any leftover `[[?unverified]]` placeholders
- [ ] C2. Run `git diff` and review each file change against the plan
- [ ] C3. Grep frontmatter (`tags`, `related`, etc.) to confirm updates per plan
- [ ] C4. Tick each spec acceptance criterion off explicitly

## Phase D — Closeout (handled by `/implement`, listed for completeness)

- [ ] D1. Squash-merge to main
- [ ] D2. Delete the heavy branch
- [ ] D3. Move the entire spec folder to `.specify/archive/YYYY-MM/`
- [ ] D4. Commit message includes phase summary and spec path

## Parallelism

<Mark tasks that can run in parallel with [P], e.g. B1 [P] and B2 [P]. During implement, Claude may batch parallel-marked tasks.>

## Checkpoint

After Phase B completes, **stop** and let the user review `git diff` once. Proceed to Phase C only on explicit "OK".
