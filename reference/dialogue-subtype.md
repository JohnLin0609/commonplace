# Dialogue Subtype Reference

Specific guidance for ingesting Claude.ai web dialogues into the vault.

## What this is for

Many users have substantive technical discussions with web Claude (claude.ai). Those conversations are valuable — they contain half-digested thinking, architectural decisions, technical investigations. This subtype lets you preserve them inside the SDD vault without violating the two-layer architecture.

## Why a subtype, not a new tier

The user chose **Path A — treat as literature** (in earlier design conversation). This means dialogues live in `20-literature/` like any external source. But because the *shape* is different (Q&A, two participants, possibly inaccurate Claude statements), they get:

- A dedicated subfolder: `20-literature/dialogues/`
- A dedicated template: `templates/literature-dialogue.md`
- Dedicated frontmatter fields: `subtype: dialogue`, `participants`, `verified`, `source_status`
- A dedicated slash command: `/spec-dialogue`

Constitution is **not** modified. The two-layer architecture still applies — your distilled thinking still belongs in a separate `30-permanent/` note (optional but encouraged).

## File naming

```
20-literature/dialogues/claude-<topic-slug>-<YYYY-MM-DD>.md
```

Example: `claude-react-server-components-2026-05-07.md`

The `claude-` prefix and date suffix make sorting and filtering trivial.

## Frontmatter contract

```yaml
---
created: 2026-05-07
type: literature
subtype: dialogue
source: https://claude.ai/share/abc-...
source_status: active   # active | expired | revoked
accessed: 2026-05-07
participants: [user, claude]
verified: false   # false | partial | true
tags: [literature, dialogue, <domain-tag>]
related: []   # [[other-dialogue-files]]
aliases: []
---
```

### Field semantics

- **`source`** — the share link. Always populated, even though it may expire.
- **`source_status`** — initial value `active`. Update to `expired` if you click the link later and it 404s. Update to `revoked` if you intentionally revoked it on claude.ai.
- **`verified`** — defaults to `false`. You manually set this to `true` (everything in the dialogue is correct based on your fact-checking) or `partial` (some claims verified, some not). Never auto-set.
- **`related`** — other dialogues on overlapping topics. Bidirectional linking is your responsibility — `/spec-dialogue` populates the new note's `related` but does not modify older notes.

## Body structure

```markdown
# <topic>

## Summary
- <user-curated highlight 1>
- <user-curated highlight 2>

## Context
- **Date discussed**: 2026-05-07
- **Source**: [Claude.ai share](<link>)
- **Length**: 18 turns, ~6,400 words
- **Topic in one phrase**: <handful of words>

## Transcript

---

**You:** <verbatim>

**Claude:** <verbatim>

---

**You:** ...
```

Transcript is **verbatim, including dead-ends, false starts, retries**. Do not summarize, do not edit, do not "improve". The Summary block exists precisely so you don't have to re-read the transcript later.

## The `/spec-dialogue` flow (six phases)

1. **Preflight** — validate URL, working tree, folder existence
2. **Snapshot** — `WebFetch` the share link, parse turns, write the dialogue note. Commit immediately. This locks in the content even if the share link is later revoked.
3. **Spec** — write `spec.md` capturing your *intent* (why this dialogue is worth keeping)
4. **Summary** — Claude proposes 3-6 candidate highlights from the transcript; you pick + tweak
5. **Related** — Claude greps existing dialogues for topic overlap; proposes adding to `related:`
6. **Permanent (optional)** — Claude asks if you want to also start a permanent note distilling your own takeaways. If yes, regular Tier 2 plan flow continues.

After all phases: squash-merge to main, delete branch, archive spec.

## Web Fetch failures

If `WebFetch` cannot extract the conversation (login wall, SPA rendering issue, format change), the fallback is:

1. Tell the user: "I couldn't extract the transcript automatically. Please paste the dialogue content here."
2. User pastes the conversation as plain text
3. Claude parses turns from the pasted text, proceeds normally

Do not attempt to reconstruct from memory or summarize — the value is in fidelity.

## Verification workflow (post-ingestion)

After a dialogue is in the vault, you may at any time:

1. Open the file in Obsidian
2. Re-read the transcript and check Claude's claims against authoritative sources
3. Update `verified:` to `partial` (with notes elsewhere, e.g. in the related permanent note) or `true`

There is no enforced verification deadline. Some dialogues you'll never verify; that's fine — the `verified: false` default is a passive warning to your future self.

## When to escalate to Tier 3

Most dialogue ingestion is Tier 2 lite. **Escalate to Tier 3** if:

- The dialogue triggers a major rewrite of an existing permanent note (the dialogue is the *cause*, the rewrite is the work)
- You want to merge insights from multiple dialogues into a restructured permanent note
- The ingestion will touch >3 existing files

In those cases, do `/spec-dialogue` first to land the literature note, then **separately** propose Tier 3 for the downstream restructuring.

## Privacy / public repo caveat

If your vault is in a **public** git repo, dialogues may contain sensitive technical decisions, work context, or proprietary information. Consider:

```gitignore
# In .gitignore, before pushing public:
20-literature/dialogues/
```

This keeps dialogues local to your machine while sharing the rest of the vault. You lose history sync for those files; that's the trade-off.
