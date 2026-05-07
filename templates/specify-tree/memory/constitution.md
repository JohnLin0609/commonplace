# Vault Constitution

This is the supreme governance document for this vault. **Every slash command, every spec, every plan, every task, every implementation step must comply with the five articles below.** This file is not modified by spec/plan/tasks/implement flows — modifying the constitution requires the user to manually edit it and commit with `[CONSTITUTION CHANGE]` in the message.

When any flow document (spec / plan / tasks) conflicts with this file, **this file wins**.

---

## Article 1 — Conservative First

Before any modification to vault content, Claude must **propose** the change and **wait for explicit confirmation**. No "OK", "go", "do it", or equivalent affirmation = no execution.

> **Rationale**: Claude's judgment may drift from user intent, and drift accumulates silently across sessions. Slow is correct; wrong is not.

**Exception**: Pure read operations (view, grep, glob, git status, etc.) do not require confirmation.

---

## Article 2 — Two-Layer Architecture is Inviolable

`20-literature/` and `30-permanent/` are two fundamentally different layers:

- `20-literature/` is the **archive of external knowledge**, faithful to source and attribution
- `30-permanent/` is **personalized thinking**, written in the user's own voice

The two layers **must not be merged into a single note**. Even when content is highly related, literature and permanent notes coexist and reference each other via `[[wiki link]]`.

> **Rationale**: This is the core design of Zettelkasten. Mixing the two makes it impossible to distinguish "someone else's thinking" from "my own digested thinking", which weakens the cognitive training the system is meant to provide.

---

## Article 3 — No Unsolicited File Creation

Without explicit user approval, **never create new note files**.

When Claude judges that a new file is warranted, it must:

1. Propose the filename and location
2. Wait for the user to say "OK, create it" or equivalent
3. Only then call `Write`

If the user's content seems "worthy of its own file" but the user did not say so, **ask first**: "This could go in existing note X, or live as a new note Y. Which?"

> **Rationale**: The single greatest source of vault entropy is "Claude thinks this deserves its own file". Deciding when a concept earns independent existence is cognitive work that belongs to the user.

---

## Article 4 — Real Links Only

Only link to notes that actually exist. **Never fabricate links.**

Before writing `[[note-name]]`, Claude must:

1. Use Glob/Grep to confirm the file exists in the vault
2. If it does not exist → write `[[?unverified:note-name]]` and surface this to the user in the response
3. Or ask the user whether to create the file (going through Article 3's approval flow)

> **Rationale**: Fabricated links are cancer in an Obsidian vault. They accumulate in the graph, mislead the user into believing notes exist, and erode trust in the entire system.

---

## Article 5 — Intent Before Action

Any **structural change** (cross-file edits, reorganization, batch modifications) requires a written spec (intent + rationale) before execution.

Threshold:

- Modifies > 1 file → spec required
- Modifies 1 file but counts as a rewrite (>30% content changed) → spec required
- Single-file append, single-file minor edit (typos, phrasing) → no spec needed

Spec depth:

- Article/literature processing → Tier 2 lite spec (`spec.md` + `plan.md`)
- Major rewrite or multi-file reorganization → Tier 3 full spec (six phases)

> **Rationale**: No intent means no traceability. Six months later, looking at the commit log, changes without a spec are black boxes.

---

## How to Modify This Constitution

Modifying the constitution does not go through spec/plan flows. The procedure is:

1. The user manually edits this file
2. Commit message starts with `[CONSTITUTION CHANGE]`
3. The commit body explains: which article changed, before vs. after, and why

Claude **must not** propose modifications to the constitution. If during execution Claude finds that a principle conflicts with reality, it may **surface the observation** in its response, but the user decides whether and how to amend.
