---
description: Promote a fragment from a daily note into a topic note
argument-hint: [daily-date YYYY-MM-DD] [keyword or line excerpt]
allowed-tools: Read, Edit, Glob, Grep, Bash(git add:*), Bash(git commit:*)
---

Move fragments matching "$2" from `10-daily/$1.md` into the corresponding topic note.

## Procedure

1. Read `10-daily/$1.md`, find lines matching "$2", **show them to the user for confirmation**.
2. Use Glob/Grep in `30-permanent/` to find the corresponding topic note.
   - Found → list candidates, ask which one
   - Not found, and only 1–2 fragments to move → ask whether to create a new permanent note (constitution Article 3 flow)
   - **Not found, and ≥3 fragments to move into one new file** → **stop** and propose switching to Tier 2 `/spec` flow (since this involves new file creation + multi-file modification)
3. After user confirmation:
   - In the target note, add a new section and **copy** the content over
   - In the daily note, replace the original line with `- [[moved to 30-permanent/<filename>]]`
4. Commit both file changes: `promote daily fragment: <brief> → permanent/<filename>`
