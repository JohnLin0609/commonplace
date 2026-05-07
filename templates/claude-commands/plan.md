---
description: Derive plan.md from the active spec (which files, what changes, link verification)
allowed-tools: Read, Write, Edit, Glob, Grep, Bash(git status:*)
---

Generate plan.md for the active spec.

## Procedure

1. Confirm we're on a `lit/*` or `heavy/*` branch; otherwise **stop**.
2. Find the active spec folder and read `spec.md`. For heavy tier, verify the spec's status is `clarifying` or `planning` and the Clarifications section is filled.
3. Copy `.specify/templates/plan-template.md` to the spec folder as `plan.md`.
4. **Populate plan.md from the spec**:
   - List affected files (use Glob to find them)
   - For each file, read existing content (if any) and write specific modifications
   - Identify all `[[]]` link requirements
5. **Link verification**:
   - Use Grep to check existence of each `[[]]` candidate
   - Mark non-existent ones with `❌` and list them in the Link Verification Checklist
   - Specify how to handle each non-existent link (create? change wording? ask?)
6. **Constitution self-check**:
   - Article 2: Are literature and permanent kept separate?
   - Article 3: Any new files in plan? If so, mark them and flag "needs user approval"
   - Article 4: All `[[]]` verified?
7. Show plan.md to the user; **wait for confirmation**:
   - "OK" → heavy goes to `/tasks`, lite proceeds to direct execution (per-file edits + confirmation + commit)
   - "change X" → revise and re-show
8. Commit: `plan(<id>): <N> files affected, <create/edit/rewrite>`

## Lite-tier handling

Tier 2 has no /tasks or /analyze. After plan confirmation, execute directly:

- Modify each file in the order listed in plan
- For each file, show diff first, get confirmation, then write
- Once all done, run the standard implement closeout (squash-merge to main, delete branch, archive spec). See `/implement`.
