---
spec: ./spec.md
plan: ./plan.md
tasks: ./tasks.md
created: YYYY-MM-DD
status: report  # report → resolved
---

# Analyze Report — <topic>

Cross-document consistency check produced by `/analyze`.

## A. Internal Consistency (spec ↔ plan ↔ tasks)

- [ ] Every "will do" item in the spec has a corresponding plan entry
- [ ] Every affected file in the plan has corresponding tasks
- [ ] Every action in tasks corresponds to a file explicitly listed in plan
- [ ] No items in tasks that aren't covered in plan (scope creep)
- [ ] No items in plan that aren't covered in spec

**Findings**: <list issues with locations; "none" if clean>

## B. Constitution Compliance

Against `.specify/memory/constitution.md` five articles:

- [ ] Article 1 — Conservative First — does the flow miss any required user-confirmation point?
- [ ] Article 2 — Two-Layer Architecture — any blurring of literature ↔ permanent boundary?
- [ ] Article 3 — No Unsolicited File Creation — every new file in plan has explicit user approval?
- [ ] Article 4 — Real Links — every `[[]]` target verified to exist?
- [ ] Article 5 — Intent Before Action — does the spec clearly express why this change is happening?

**Findings**: <list issues; "none" if clean>

## C. Vault Impact

- [ ] Backlinks (who currently links to affected notes) — would any be broken?
- [ ] Frontmatter `aliases` changes — would they invalidate existing links?
- [ ] Would this create orphan notes (notes nobody links to)?
- [ ] Is there duplicate content with existing permanent notes on the same topic?
- [ ] Would tag changes conflict with or fragment the existing tag system?

**Findings**: <list issues with locations>

## D. Risk Assessment

| Risk | Scope | Likelihood | Mitigation |
|------|-------|------------|------------|
| <description> | <which notes/system> | low/med/high | <how to handle> |

## E. Recommendations

- **Must address before implement**: <list>
- **Should address opportunistically**: <list>
- **Can ignore (low risk, defer)**: <list>

---

## User Decision

To be filled by user:

- [ ] All blockers addressed
- [ ] Approved to enter `/implement`
- Sign-off date: ____
