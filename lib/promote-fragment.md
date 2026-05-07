# Promote Daily Fragment

Move a fragment from a daily note into a topic note in `30-permanent/`. Adapts `/promote` for global mode.

## Triggers

- "promote daily fragment from <date>"
- "move yesterday's idea about X to permanent"
- "promote that <topic> fragment"

## Procedure

1. Identify source: which daily file, which fragments?
   - User specifies date → `<vault>/10-daily/<YYYY-MM-DD>.md`
   - User says "yesterday" → compute yesterday's date
   - User says nothing → ask
2. Use `Bash grep` to find candidate lines matching the user's keyword. List to user, confirm which fragments to move.
3. Find target note in `<vault>/30-permanent/`:
   ```bash
   ls "<vault>/30-permanent/" | grep -i "<topic>"
   ```
   - Found one → confirm with user
   - Found multiple → list, ask
   - Found none + 1-2 fragments to move → ask whether to create a new permanent note (constitution Article 3)
   - Found none + ≥3 fragments to move into one new file → **stop** and propose Tier 2 flow (route to `lib/start-spec.md`):
     > Promoting 3+ fragments to a new file involves new file creation + multi-file modification. That's Tier 2 territory. Switch to spec flow?

4. After confirmation:
   - In target permanent note: add new section, **copy** content over (preserve original wording)
   - In daily note: replace original line with `- [[moved to 30-permanent/<filename>]]`
5. Commit both files in one commit:
   ```bash
   git -C "<vault>" add 10-daily/<date>.md 30-permanent/<file>.md
   git -C "<vault>" commit -m "promote daily fragment: <brief> → permanent/<file>"
   ```

## Output

> ✓ Promoted on vault: **default**
>
> Source: `10-daily/2026-05-06.md` (1 line)
> Destination: `30-permanent/atomic-habits.md` (new "## 2026-05-06" section)
> Daily now has back-link to the permanent note.
