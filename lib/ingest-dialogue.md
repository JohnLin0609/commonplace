# Ingest Dialogue (Tier 2 dialogue subtype)

Ingest a Claude.ai web conversation share link into the active vault. Adapts the original `/spec-dialogue` flow for global mode.

## Triggers

- Input contains `https://claude.ai/share/...`
- "spec this conversation: <link>"
- "save this dialogue: <link>"
- "ingest <link>"

## Procedure

This is the global-mode version of the per-vault `/spec-dialogue` command. Same six phases, but all paths are absolute under the active vault.

### Phase 0 — Preflight

1. Active vault loaded (per `lib/load-active-vault.md`).
2. URL must match `https://claude.ai/share/...`. If not, treat as Tier 2 article instead (route to `lib/start-spec.md`).
3. Working tree must be clean: `git -C "<vault>" status --short`. If not, stop and ask user to commit/stash.
4. Confirm `<vault>/20-literature/dialogues/` exists. Create if missing (this is a new file scaffolding action — explain to user, get confirmation).

### Phase 1 — Snapshot (do this BEFORE anything else)

5. `WebFetch` the share link with markdown extraction.
6. Inspect output:
   - Has alternating user/assistant turns → success
   - Login wall, error page, rendering failure → fall back: "I couldn't extract the transcript automatically. Please paste the dialogue here." Wait for user paste; treat as fetched content from then on.
7. Parse turns. Each user turn → `**You:** <content>`. Each Claude turn → `**Claude:** <content>`. Separate with `---`.
8. Resolve next NNN under `<vault>/.specify/specs/<YYYY-MM>/`:
   ```bash
   ls "<vault>/.specify/specs/$(date +%Y-%m)/" 2>/dev/null | grep -E '^[0-9]{3}-' | sort | tail -1
   ```
9. Determine topic slug:
   - User provided in trigger ("save dialogue: <link> as react-rsc") → use it
   - Else propose 2-3 candidates from first user turn + key phrases. Ask user.
10. Compose filename: `<vault>/20-literature/dialogues/claude-<topic-slug>-<YYYY-MM-DD>.md`
11. Write the dialogue note from `<vault>/templates/literature-dialogue.md`:
    - `source: <share-link>`
    - `accessed: <today>`
    - Fill `Context` block (date, source, turn count from parse, word count estimate)
    - Paste parsed transcript verbatim under `## Transcript`
    - Leave `Summary`, `verified: false`, `related: []` for next phases
12. Commit immediately:
    ```bash
    git -C "<vault>" add 20-literature/dialogues/<filename>
    git -C "<vault>" commit -m "snapshot literature/dialogues/<filename>: raw transcript captured"
    ```

The snapshot is now durable — the share link can die without losing content.

### Phase 2 — Spec

13. Create `<vault>/.specify/specs/<YYYY-MM>/<NNN>-<topic-slug>/`
14. Open branch `lit/<YYYY-MM>-<NNN>-<topic-slug>`:
    ```bash
    git -C "<vault>" checkout -b "lit/<YYYY-MM>-<NNN>-<topic-slug>"
    ```
15. Write `spec.md` from `<vault>/.specify/templates/spec-lite-template.md`:
    - **Source field**: link to the dialogue note created in Phase 1 (relative path)
    - **Intent**: ask user — why save this? what's the takeaway? (1-3 sentences)
    - **Scope**: at minimum, finalize Summary block. Optionally, create/update permanent note.
16. Show spec.md to user, wait for confirmation.

### Phase 3 — Summary block (hybrid)

17. Re-read transcript. Identify candidate highlights (3-6 bullets — technical conclusion, key gotchas, decisions, things to verify).
18. Use `ask_user_input_v0` multi-select. User picks + can override with free-text.
19. Write chosen bullets into the dialogue note's `## Summary` section.
20. Commit:
    ```bash
    git -C "<vault>" add 20-literature/dialogues/<filename>
    git -C "<vault>" commit -m "summary literature/dialogues/<filename>: N bullets selected"
    ```

### Phase 4 — Related dialogues

21. Search existing dialogues for topic overlap:
    ```bash
    grep -l -i "<keyword1>\|<keyword2>" "<vault>/20-literature/dialogues/"*.md 2>/dev/null
    ```
    Also check `tags:` frontmatter overlap.
22. If matches → propose adding to NEW note's `related:`. Confirm with user.
23. **Do not** auto-modify older notes' `related:` (constitution Article 1). Tell user they may want to add bidirectional links manually.
24. If updated:
    ```bash
    git -C "<vault>" add 20-literature/dialogues/<filename>
    git -C "<vault>" commit -m "link literature/dialogues/<filename>: related to N other dialogues"
    ```

### Phase 5 — Permanent note (optional)

25. Ask: "Want a permanent note distilling your takeaways? (separate file in `30-permanent/`)"
26. Yes → continue with regular Tier 2 plan flow against new/existing permanent note. Permanent's `related: []` should include the dialogue file.
27. No → skip to closeout.

### Phase 6 — Closeout

28. Squash-merge to main:
    ```bash
    git -C "<vault>" checkout main
    git -C "<vault>" merge --squash "lit/<YYYY-MM>-<NNN>-<topic-slug>"
    ```
29. Show staged content. Confirm.
30. Commit. Format:
    ```
    [Tier 2 dialogue] <topic>

    spec: .specify/archive/<YYYY-MM>/<NNN>-<topic-slug>/
    files: 20-literature/dialogues/<filename>.md (+ optional permanent)
    verified: false (set true/partial after manual review)
    ```
31. Delete branch:
    ```bash
    git -C "<vault>" branch -D "lit/<YYYY-MM>-<NNN>-<topic-slug>"
    ```
32. Move spec to archive:
    ```bash
    git -C "<vault>" mv ".specify/specs/<YYYY-MM>/<NNN>-<topic-slug>" ".specify/archive/<YYYY-MM>/"
    git -C "<vault>" commit -m "archive(<YYYY-MM>-<NNN>-<topic-slug>): moved to .specify/archive/"
    ```

## Output to user (final)

> ✓ Dialogue ingested into vault: **default**
>
> File: `20-literature/dialogues/claude-react-rsc-2026-05-07.md` (5 phases ran on lit branch, squash-merged to main)
> Spec: `.specify/archive/2026-05/004-react-rsc/`
> Verified status: `false` — set true/partial after fact-checking
>
> Linked to 2 prior dialogues. You may want to add back-references in those manually.

## See also

- `reference/dialogue-subtype.md` — full subtype reference
- `lib/start-spec.md` — for non-dialogue Tier 2/3
