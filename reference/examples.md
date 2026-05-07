# Walkthrough Examples

End-to-end examples of how each tier plays out in conversation.

## Example 1 — Tier 1 (fleeting)

**User**: "Just thought: focus is a function of constraints, not willpower. Log this somewhere."

**Claude**:
> This sounds like a fleeting reflection. I'll classify it as Tier 1 and append it to today's daily note (`10-daily/2026-05-07.md`) under "Thoughts and Fragments". OK?

**User**: "OK"

**Claude**:
> [appends `- 14:23 Focus is a function of constraints, not willpower.` to the daily note]
> [commits with message: `log daily/2026-05-07: focus is a function of constraints`]
> Done.

---

## Example 2 — Tier 2 (literature)

**User**: "Read this great piece on James Clear's site about identity-based habits. URL: https://jamesclear.com/identity-based-habits — main idea is that habits are votes for the identity you want to become. The key quote is 'Every action you take is a vote for the type of person you wish to become.'"

**Claude**:
> This is article content with substantive material from an external source — Tier 2 (literature). I'll start the spec flow:
>
> 1. Check working tree clean ✓
> 2. Create `.specify/specs/2026-05/004-clear-identity-habits/`
> 3. Open branch `lit/2026-05-004-clear-identity-habits`
> 4. Initialize `spec.md` with your content
>
> Here's the spec.md draft — please confirm:
>
> [shows spec.md with Source containing the user's quote and URL, Intent inferred but to be confirmed, Scope: literature note + possibly permanent note on identity-based habits]

**User**: "Looks good, but add a permanent note on 'identity-based habits' linking to my existing permanent on `[[habit-formation]]`."

**Claude**:
> Updated spec.md to include creating `30-permanent/identity-based-habits.md` with a link to `[[habit-formation]]` (verified to exist). OK to commit spec and go to /plan?

**User**: "Go"

**Claude**:
> [commits `spec(004): start - Clear identity-based habits`]
> [shows plan.md: literature note creation, permanent note creation, link to habit-formation]
> [verifies all `[[]]` targets]

**User**: "OK, execute"

**Claude**:
> [creates literature note, shows diff]

**User**: "Good"

**Claude**:
> [creates permanent note, shows diff]

**User**: "Good"

**Claude**:
> [verifies, squash-merges to main, deletes branch, moves spec to archive]
> Done. Final commit on main:
> ```
> [Tier 2] literature/clear-identity-habits + permanent/identity-based-habits
> spec: .specify/archive/2026-05/004-clear-identity-habits/
> phases: spec → plan → execute
> files affected: 2
> ```

---

## Example 3 — Tier 3 (major rewrite)

**User**: "My `30-permanent/habit-formation.md` is a mess — it's grown organically over months and the structure doesn't reflect how I think about habits anymore. I want to reorganize it around the four-step model: cue / craving / response / reward."

**Claude**:
> This sounds like a Tier 3 major rewrite — full restructuring of an existing permanent note, likely impacting backlinks. **Enter Tier 3 flow with six checkpoints?**

**User**: "Yes"

**Claude**:
> Starting Tier 3.
>
> [creates `.specify/specs/2026-05/008-rewrite-habit-formation/`, opens `heavy/2026-05-008-rewrite-habit-formation` branch]
> [populates spec.md with intent, scope, acceptance criteria]
>
> Here's the spec — checkpoint 1 of 6. Confirm?

**User**: "OK"

**Claude**:
> [commits spec]
> Now /clarify — I have 4 questions:
>
> 1. The current note has a section on "willpower". Where does that fit in the four-step model? (cue / craving / response / reward / drop the section)
> 2. Backlinks: 7 notes link to the existing headings. Update those backlinks too, or leave them and add a redirect comment?
> 3. Keep the original under `.archive/` for reference?
> 4. Personal voice in the original — preserve quirks of phrasing, or normalize?

**User**: [answers]

**Claude**:
> [updates spec.md Clarifications section]
> Checkpoint 2 done. Next is /plan.

[... continues through plan, tasks, analyze, implement, with user confirming each ...]

> Final commit on main:
> ```
> [Tier 3] rewrite permanent/habit-formation as four-step model
> spec: .specify/archive/2026-05/008-rewrite-habit-formation/
> phases: spec → clarify → plan → tasks → analyze → implement
> files affected: 4 (1 rewrite, 3 backlink updates)
> merged from: heavy/2026-05-008-rewrite-habit-formation
> ```

---

## Example 4 — Constitution conflict

**User**: "Just paste my notes into the existing literature/atomic-habits.md and merge in my own thoughts under each quote."

**Claude**:
> This conflicts with **Article 2** (two-layer architecture is inviolable). The literature note holds the source faithfully; your thoughts belong in a permanent note that links to it.
>
> Options:
> 1. Add your thoughts to a separate `30-permanent/atomic-habits-reflections.md` (or similar), each thought referencing the relevant quote in literature
> 2. Amend Article 2 (commit message starts with `[CONSTITUTION CHANGE]`) to allow inline reflections — I'd recommend against this but it's your call
>
> Which?

**User**: "Option 1"

**Claude**: [proceeds with Tier 2 flow]

---

## Example 5 — Ingesting a Claude.ai dialogue

**User**: "Just had a great chat with web Claude about React Server Components. Save this: https://claude.ai/share/abc-123-def"

**Claude**:
> Detected a Claude.ai share link — this is a Tier 2 dialogue subtype. Routing to `/spec-dialogue`.
>
> [WebFetch on the share link]
> [parses 14 alternating turns]
>
> Phase 1 — snapshot:
> - Filename: `claude-react-server-components-2026-05-07.md`
> - Location: `20-literature/dialogues/`
> - Length: 14 turns, ~5,200 words
> - Frontmatter set: source, accessed, verified=false, source_status=active
>
> Committing the raw transcript now (locks in content even if the share link is later revoked).
> [commit: `snapshot literature/dialogues/claude-react-server-components-2026-05-07: raw transcript captured`]

**Claude** (continues):
> Phase 2 — spec. What's the intent of saving this dialogue? (1-3 sentences for the spec.md)

**User**: "I want to remember the trade-offs between RSC and traditional SSR for my own future reference. Also flagged some things I need to verify against the official Next.js docs."

**Claude**:
> [populates spec.md, opens lit branch, commits]
> [commit: `spec(004): start - react server components dialogue`]
>
> Phase 3 — summary highlights. Reading the transcript, I see candidates:

**Claude** then asks (via ask_user_input_v0 multi-select):
> 1. RSC let you render React on the server with no JS sent to client
> 2. Trade-off: zero interactivity unless you mark a component as `"use client"`
> 3. RSC vs SSR: SSR runs once per request and hydrates; RSC streams server-rendered output
> 4. Open question: how RSC interacts with React's `useEffect` (Claude's answer felt hand-wavy)
> 5. Bundle size benefit is genuine but harder to measure than docs claim
> 6. Server Actions != Server Components (Claude conflated these once mid-conversation — to verify)

**User**: picks 1, 2, 4, 6

**Claude**:
> [writes those 4 bullets into the dialogue note's Summary section]
> [commit: `summary literature/dialogues/...: 4 bullets selected`]
>
> Phase 4 — related dialogues. Searching `20-literature/dialogues/` for overlapping topics...
> Found:
> - `claude-nextjs-routing-2026-04-22.md` (matched on "next.js")
> - `claude-react-suspense-2026-03-14.md` (matched on "react", "streaming")
>
> Add to `related:`?

**User**: "Both"

**Claude**:
> [updates the new note's `related:` to `[[claude-nextjs-routing-2026-04-22]], [[claude-react-suspense-2026-03-14]]`]
> [commit: `link literature/dialogues/...: related to 2 other dialogues`]
> Note: I haven't modified those older files' `related:`. You may want to add a back-reference manually.
>
> Phase 5 — permanent note. Want me to also start a permanent note distilling your takeaways on RSC architecture?

**User**: "Yes, start `30-permanent/react-server-components.md`"

**Claude**: [continues with normal Tier 2 plan flow targeting the new permanent note]
> [eventually squash-merges everything to main]
> [archives the spec folder]
>
> Final commit on main:
> ```
> [Tier 2 dialogue] react server components
>
> spec: .specify/archive/2026-05/004-react-server-components/
> files: 20-literature/dialogues/claude-react-server-components-2026-05-07.md
>        + 30-permanent/react-server-components.md
> verified: false (set true/partial after manual review)
> ```

**Later (a week passes)**:

**User**: "I checked the Next.js docs about how RSC interacts with useEffect. The dialogue's claim was wrong — useEffect doesn't run on server components at all because they don't have lifecycle. Update the dialogue note to reflect this."

**Claude**:
> Two things to update:
> 1. Set `verified: partial` in the dialogue note's frontmatter (some claims now checked, one was wrong)
> 2. Add a note in the corresponding permanent note about the correction
>
> I won't edit the verbatim transcript (constitution: fidelity preserved). Want me to add a `## Corrections` section above the transcript instead? Or capture the correction only in the permanent note?

**User**: "Corrections section in the dialogue note + update permanent."

**Claude**: [proposes both edits with diffs, gets confirmation, commits separately]
