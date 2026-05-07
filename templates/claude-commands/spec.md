---
description: Start a Tier 2 or Tier 3 spec flow; write spec.md
argument-hint: [tier: lite|heavy] [short-topic]
allowed-tools: Read, Write, Edit, Bash(git checkout:*), Bash(git branch:*), Bash(git status:*), Bash(date:*), Bash(ls:*), Glob
---

Start a spec flow.

## Procedure

1. Verify working tree is clean (`git status`). If dirty → **stop** and tell the user to commit or stash first.
2. Get current year-month: `date +%Y-%m` (assume `2026-05`).
3. List existing NNN numbers under `.specify/specs/2026-05/`, take the next one (start from 001).
4. Determine tier:
   - **If the input contains a `https://claude.ai/share/...` URL → route to `/spec-dialogue` instead** (this is a special Tier 2 lite flow with dialogue subtype). Stop this command.
   - User specified tier in args → use it
   - Not specified → **classify and propose**: judge from content whether it's lite or heavy. **If heavy, get explicit user confirmation first** (constitution Article 1).
5. Create the folder: `.specify/specs/2026-05/NNN-<topic-slug>/`
6. Open the branch:
   - lite → `lit/2026-05-NNN-<topic-slug>`
   - heavy → `heavy/2026-05-NNN-<topic-slug>`
7. Copy the matching template:
   - lite → `.specify/templates/spec-lite-template.md` → `spec.md` in the new folder
   - heavy → `.specify/templates/spec-heavy-template.md` → `spec.md` in the new folder
8. **Fill in spec.md** based on what the user just dropped — populate Source, Intent, Scope, etc.
9. Show spec.md to the user and **wait for confirmation**:
   - "OK, go to plan" → run `/plan`
   - heavy tier → "OK, go to clarify" → run `/clarify`
   - "change X" → revise and re-show
10. Commit the phase output: `spec(<id>): start - <topic>`

## Notes

- spec.md must include the user's **original raw input** (in the Source field). Don't summarize.
- Use the user's wording when filling the spec; don't over-interpret.
- List **expected affected notes** and verify they exist via Glob.
- For heavy tier, remind the user there will be 6 checkpoints ahead.
