---
description: (Tier 3) Cross-check spec/plan/tasks consistency and vault impact
allowed-tools: Read, Write, Glob, Grep, Bash(git status:*), Bash(git diff:*)
---

Generate the analyze report for the active spec.

## Procedure

1. Confirm we're on a heavy branch.
2. Read `spec.md`, `plan.md`, `tasks.md`, and `.specify/memory/constitution.md`.
3. Copy `.specify/templates/analyze-template.md` to the spec folder as `analyze-report.md`.
4. **A — Internal consistency**:
   - For every "will do" in spec, check if plan covers it
   - For every file in plan, check if tasks cover it
   - Reverse: any tasks doing things plan didn't list (scope creep)?
5. **B — Constitution compliance**: walk all five articles; flag any violations
6. **C — Vault impact** (most valuable part):
   - Use Grep to find **backlinks** to affected notes (`grep -r "\[\[xxx\]\]" .`); list which notes link to them
   - Check whether the plan would break those backlinks (renames, alias changes)
   - Use Grep to detect potential orphans (notes nobody links to)
   - Use Grep to count tag additions/removals/modifications, compare against existing tag system
7. **D — Risk assessment**: list each finding with severity
8. **E — Recommendations**:
   - **Must address** (blockers for implement) — list
   - **Should address** — list
   - **Can ignore** — list
9. Show analyze-report.md to user; **wait for confirmation**:
   - "OK, go to implement" → run `/implement`
   - "address X first" → loop back to plan or tasks
10. Commit: `analyze(<id>): <N> blockers, <M> recommendations`

## Useful commands

- `grep -rn "\[\[atomic-habits\]\]" 30-permanent/ 40-projects/` — find who links to "atomic-habits"
- `grep -rh "^tags:" 30-permanent/ | tr ',' '\n' | sort | uniq -c | sort -rn` — tag frequency stats
- `git diff --name-only main..HEAD` — files modified on this branch
