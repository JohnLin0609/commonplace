---
description: (Tier 3) Run structured Q&A to clarify the active spec
allowed-tools: Read, Edit, Bash(git status:*), Glob, Grep
---

For the currently active heavy-tier spec, run a clarification round.

## Procedure

1. Confirm we're on a heavy branch (`git status`); otherwise **stop**.
2. Locate the active spec folder (derive from branch name `heavy/YYYY-MM-NNN-<topic>`).
3. Read its `spec.md`.
4. Identify **ambiguous or uncovered points**, candidates:
   - Scope boundaries unclear (which notes are affected? which are not?)
   - Term ambiguity ("reorganize" — what specifically?)
   - Conflict risk (an action in spec might collide with an existing note)
   - Hidden assumptions (spec assumes X but it's actually a question for the user)
   - Constitution edges (does this brush against two-layer, no-create, or other red lines?)
5. **Ask 3–5 questions at once** using the elicitation tool so the user can answer in one round.
6. After answers come in, **write the Q&A into spec.md's "Clarifications" section**.
7. If answers change the spec's Scope or Acceptance Criteria, **update those sections** accordingly.
8. Show the updated spec.md to the user for confirmation.
9. Commit: `clarify(<id>): <N> Q&A items`
10. On user "OK, go to plan", proceed to `/plan`.

## Question principles

- One concern per question
- 3–4 mutually exclusive options when possible
- For genuinely open-ended questions (where the user must think), use plain-text questions, don't force options
- **Don't ask "why"** (motivation already lives in spec)
- **Do ask**: how to do it, where the boundaries are, how conflicts get resolved

## Examples (rewrite scenario)

- "Existing notes mention X with different wording — unify or preserve?"
- "Keep the original version under `.archive/`?"
- "May headings be reorganized during rewrite?"
- "Of the two literature notes the permanent currently cites, which is the primary basis?"
