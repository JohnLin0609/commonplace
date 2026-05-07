# Tier Classification — Decision Guide

When the user drops content, classify into Tier 1, 2, or 3. This file covers edge cases.

## Decision tree

```
Is the content > 3 lines AND from an external source (article, paper, URL)?
├── Yes → Tier 2 (literature)
└── No
    ├── Does the user use words like "rewrite/restructure/reorganize/refactor/redo"?
    │   └── Yes → Tier 3 (must propose and confirm)
    ├── Would handling this touch > 3 existing files OR rewrite > 30% of an existing note?
    │   └── Yes → Tier 3 (must propose and confirm)
    └── Otherwise → Tier 1 (fleeting)
```

## Tier 1 examples (fleeting)

- "Remind me to email Bob tomorrow" → daily todo
- "Just realized X means Y" → permanent or daily depending on whether X already has a note
- A single quote with no further context — "log this in daily"
- A casual reflection on something already noted

## Tier 2 examples (literature)

- "Just read this article on habit formation, [URL], here's the gist..."
- "Quote from Atomic Habits, p.114: ..."
- A blog post the user pastes
- A research paper abstract worth keeping
- **Claude.ai dialogue** (share link) — this is the **dialogue subtype**, route to `/spec-dialogue`

The two-layer treatment (literature note + permanent note) is what defines Tier 2.

### Detecting the dialogue subtype

If the user's input contains a `https://claude.ai/share/...` URL, **immediately route to `/spec-dialogue`**. This is still Tier 2, but uses a different template, folder, and phase flow. See `dialogue-subtype.md` for details.

## Tier 3 examples (major rewrite)

- "I want to merge `30-permanent/habit-formation.md` and `30-permanent/atomic-habits.md` into one"
- "Reorganize the entire `30-permanent/` by topic instead of source"
- "Rewrite `30-permanent/writing-process.md` as a four-step model"
- "I'm changing my tag system from flat to hierarchical"
- "Move all notes about X out of `40-projects/` and into `50-areas/`"

## Edge cases

### A long input that's just brain-dumped fragments

If the user pastes 500 words but they're personal scribbles (not a coherent external source), this is **Tier 1, possibly multiple Tier 1s**. Break into individual fragments and process each.

### A short input that triggers a structural concern

User says: "this should probably go in atomic-habits, but maybe also restructure that note's table of contents". The first half is Tier 1; the second half mentions restructure. **Ask**: do you want me to just append (Tier 1) or also restructure the note (Tier 3)?

### "I want to add this article AND restructure my note around it"

This is Tier 3 because the restructuring is the load-bearing part. The article ingestion happens inside the Tier 3 flow (in the plan, you'd note "create literature note for the article" and "modify permanent note" as separate plan items).

### "Just promote my daily fragments from last week"

If only 1–2 fragments → use `/promote` directly (sub-Tier-1 flow).
If many fragments going into a new permanent → escalate to Tier 2.
If many fragments being reorganized across multiple permanent notes → Tier 3.

### Ambiguous content type

When you genuinely can't tell if something is a fleeting thought or wants the literature treatment, **ask the user**:

> "This could go as a fragment in today's daily, or as a literature note with its own folder. Which?"

Don't guess. The user's choice trains your future judgment in this vault.
