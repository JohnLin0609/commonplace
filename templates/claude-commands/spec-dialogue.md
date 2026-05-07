---
description: Ingest a Claude.ai web dialogue from a share link into 20-literature/dialogues/
argument-hint: <claude-share-link> [optional topic-slug]
allowed-tools: Read, Write, Edit, Bash(git checkout:*), Bash(git branch:*), Bash(git status:*), Bash(date:*), Bash(ls:*), Glob, Grep, WebFetch
---

Ingest a Claude.ai dialogue (Tier 2 lite-spec, dialogue subtype).

## Argument

`$1` — required, a Claude.ai share URL (e.g. `https://claude.ai/share/abc-...`)
`$2` — optional, a short topic slug for filename (else infer from dialogue content)

## Procedure

### Phase 0 — Preflight

1. Verify `$1` looks like a Claude.ai share link (`https://claude.ai/share/...`). If not → **stop** and ask the user to paste the actual share link.
2. Working tree must be clean (`git status`). If not → stop and ask user to commit/stash.
3. Confirm `20-literature/dialogues/` exists; create if not.

### Phase 1 — Snapshot (do this BEFORE anything else, since the link can be revoked)

4. Use `WebFetch` on `$1` with HTML extraction in markdown mode.
5. Inspect the extracted content:
   - Does it contain alternating user/assistant turns? → success path
   - Does it look like a login wall, error page, or rendering failure? → fall back: tell the user the fetch couldn't extract the conversation, and ask them to paste the dialogue content directly into chat. Once they do, proceed as if fetched.
6. Parse turns. Each user turn becomes `**You:** <content>`. Each Claude turn becomes `**Claude:** <content>`. Separate turns with `---` on its own line.
7. Get current year-month: `date +%Y-%m`. Get next NNN under `.specify/specs/<YYYY-MM>/` for spec folder.
8. Determine topic slug:
   - If user provided `$2`, use it
   - Else, propose 2-3 candidates derived from the dialogue (use first user turn + key phrases). Ask user to pick or override.
9. Compose filename: `claude-<topic-slug>-<YYYY-MM-DD>.md` under `20-literature/dialogues/`
10. Write the dialogue note using `templates/literature-dialogue.md` as the base:
    - Set `source: $1`
    - Set `accessed: <today>`
    - Fill `Context` block (date, source, turn count, word count estimate)
    - **Paste the parsed transcript verbatim** under the `## Transcript` section
    - Leave `Summary`, `verified`, `related` for the next phases
11. Commit immediately: `snapshot literature/dialogues/<filename>: raw transcript captured`

This snapshot is now safe even if the link dies.

### Phase 2 — Spec (now run a Tier 2 lite-spec flow)

12. Create the spec folder `.specify/specs/<YYYY-MM>/<NNN>-<topic-slug>/`
13. Create `lit/<YYYY-MM>-<NNN>-<topic-slug>` branch
14. Write `spec.md` (using `.specify/templates/spec-lite-template.md`):
    - **Source field**: link to the just-created dialogue note (not the raw share URL)
    - **Intent**: ask user — why is this dialogue worth keeping? what's the takeaway? (1-3 sentences)
    - **Scope**: at minimum, finalize the Summary block in the dialogue note. Optionally, create or update a `30-permanent/<topic>.md`.
15. Show spec.md, wait for confirmation.

### Phase 3 — Summary block (hybrid)

16. Read the transcript. Identify candidate highlights (3-6 bullets covering: the technical conclusion, key gotchas, decisions made, things flagged for verification).
17. Present candidates as a multi-select to the user via `ask_user_input_v0`. User picks the ones to keep, optionally adds free-text bullets.
18. Write the chosen bullets into the dialogue note's `## Summary` section.
19. Commit: `summary literature/dialogues/<filename>: N bullets selected`

### Phase 4 — Related dialogues

20. Search `20-literature/dialogues/` for files with overlapping tags or topic words (use Grep on filenames and frontmatter `tags`).
21. If matches found → propose adding their filenames to `related:` in the new note's frontmatter. Get user confirmation.
22. **Do not** auto-modify the older notes' `related:` (constitution Article 1: no unsolicited modification). Mention to the user that they may want to manually add bidirectional links.
23. If `related:` was updated, commit: `link literature/dialogues/<filename>: related to N other dialogues`

### Phase 5 — Permanent note (optional)

24. Ask the user: "Want to also start a permanent note distilling your own takeaways from this dialogue? (separate file in `30-permanent/`)"
25. If yes → continue with normal Tier 2 plan flow targeting a new or existing permanent note. The permanent note `related: []` should include `[[<dialogue-filename>]]`.
26. If no → skip directly to closeout.

### Phase 6 — Closeout

27. If the lit branch has work beyond the snapshot commit (i.e. permanent note also created), squash-merge to main.
28. If only the dialogue note + summary exist, squash-merge anyway (one final commit on main referencing the spec archive).
29. Delete the lit branch.
30. Move `.specify/specs/<YYYY-MM>/<NNN>-<topic-slug>/` to `.specify/archive/<YYYY-MM>/`.
31. Final main commit message format:

   ```
   [Tier 2 dialogue] <topic>
   spec: .specify/archive/<YYYY-MM>/<NNN>-<topic-slug>/
   files: 20-literature/dialogues/<filename>.md (+ optional permanent)
   verified: false (set true/partial after manual review)
   ```

## Notes

- Constitution Article 4 (real links): the `[[...]]` you put in `related:` must reference files that actually exist. Verify with Glob.
- Constitution Article 3 (no unsolicited file creation): the dialogue note itself is the one new file authorized by this command (because the user explicitly invoked /spec-dialogue with a link). Anything beyond that — new permanent note, new MOC — needs a separate confirmation.
- Don't try to "clean up" the transcript. Keep typos, dead-ends, and false starts. The point is fidelity.
- If WebFetch fails entirely, manual paste is the supported fallback. Don't try to reconstruct from memory.
