---
description: (Tier 3) Decompose plan.md into a verifiable tasks.md
allowed-tools: Read, Write, Edit, Glob, Bash(git status:*)
---

Decompose the active plan.md into tasks.md.

## Procedure

1. Confirm we're on a heavy branch; otherwise **stop**.
2. Read `spec.md` and `plan.md` from the active spec folder.
3. Copy `.specify/templates/tasks-template.md` to the folder as `tasks.md`.
4. Decompose, following:
   - **Phase A (Preparation)**: snapshot original files to `.archive/<spec-id>/before/`, list affected files
   - **Phase B (Execution)**: at least one task per affected file, mark parallelizable ones with [P]
   - **Phase C (Verification)**: at least one task per spec acceptance criterion
   - **Phase D (Closeout)**: leave the template's items as-is; `/implement` handles them
5. **Task granularity**:
   - One task should complete in 1–3 tool calls
   - Too big → split; too small → merge
6. **Dependencies**: use `→` for hard dependencies (`B1 → B2`) and `[P]` for parallelizable
7. Show tasks.md to user; **wait for confirmation**:
   - "OK" → run `/analyze`
   - "missed X" / "reorder" → revise
8. Commit: `tasks(<id>): <total> items, <N> parallel groups`
