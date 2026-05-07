# Log Fragment (Tier 1)

Quick capture of a fragment into the active vault. The most common operation.

## Triggers

- "log: <text>"
- "log this: <text>"
- "remember: <text>"
- "save to my notes: <text>"
- "記一下:<text>"
- A bare short input that doesn't match any other intent

When unsure if it's Tier 1 vs Tier 2 (literature), **ask**.

## Procedure

### 1. Detect topic anchoring

Read the user's content. Decide:

- **Has explicit topic anchor**: user mentions a concrete concept, project, or note name → append to the corresponding existing note in `<vault>/30-permanent/` (or wherever the topic lives)
- **Vague**: pure thought, no anchor → append to today's daily note in `<vault>/10-daily/`

When ambiguous, propose: "I see this could go in `[[atomic-habits]]` or in today's daily — which?"

### 2. Resolve target file (absolute path)

For daily:
```
<vault>/10-daily/<YYYY-MM-DD>.md
```

If it doesn't exist, **ask** to create. Do not auto-create — that violates constitution Article 3 (no unsolicited file creation), even for the daily note.

If creating: use `<vault>/templates/daily.md` as the base, fill in `{{date:...}}` variables.

For topic anchor:
```
<vault>/30-permanent/<topic>.md
```

Verify exists via `Bash`:
```bash
test -f "<vault>/30-permanent/<topic>.md"
```

If not found, search nearby:
```bash
ls "<vault>/30-permanent/" | grep -i "<topic-keyword>"
```

Show candidates to user, ask which (or none).

### 3. Format the fragment

Use this format:

```
- HH:MM <text>
```

Time uses 24h, system local time. Use `Bash`:
```bash
date +"%H:%M"
```

For topic-anchored fragments, also include date as a sub-section if appending to a permanent note:

```markdown
## 2026-05-07

- 14:23 <text>
```

For daily notes, append under the existing `## Thoughts and Fragments` (or equivalent) section.

### 4. Show the proposed change

Before writing:

> Active vault: **default** at `/home/me/code/obsidian-vault`
>
> Will append to `10-daily/2026-05-07.md`:
> ```
> - 14:23 ECS hot-reload race condition: state survives across reload but listeners are reattached, causing duplicate event firing
> ```
>
> OK?

Wait for confirmation. (Constitution Article 1.)

### 5. Write and commit

```bash
# Use Edit or Write with absolute path
# Then:
git -C "<vault>" add <relative-path-from-vault-root>
git -C "<vault>" commit -m "log daily/2026-05-07: <brief>"
```

Commit message format follows the vault's CLAUDE.md Tier 1 convention:

```
<verb> <target>: <brief description>
```

Examples:
- `log daily/2026-05-07: ECS hot-reload race condition`
- `append permanent/atomic-habits: 1% rule reflection`

### 6. Confirm

> ✓ Logged to `10-daily/2026-05-07.md`
> Commit: a3f8c12 log daily/2026-05-07: ECS hot-reload race condition

## Edge cases

### Multiple fragments at once

User dumps three fragments in one message. Process as **separate Tier 1 commits** (one per fragment, per CLAUDE.md). Confirm once for the batch:

> Will create 3 commits:
> 1. `<file>`: ...
> 2. `<file>`: ...
> 3. `<file>`: ...
>
> Proceed all? Or one-at-a-time?

### Fragment is actually article-length

If the user "logs" something that's clearly a substantive article quote (3+ paragraphs, named source, etc.), **stop and propose Tier 2 instead**:

> This looks more like literature (multi-paragraph, has source). Switch to `lib/start-spec.md` (Tier 2)?

### Topic anchor exists in multiple files

If grep returns multiple matching permanent notes, list them and ask. Do not pick the first match.

### Vault has uncommitted changes

If `git -C <vault> status` shows dirty working tree, **stop**:

> Vault has uncommitted changes. I won't add to a dirty tree. Please commit or stash first, or tell me which untracked files belong to my fragment.

This protects the user from accidentally bundling their previous work into a new commit.
