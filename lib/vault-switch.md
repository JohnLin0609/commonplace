# Vault Switch

Handles persistent active-vault changes and multi-vault management.

## Subroutines covered

- Switch active vault: `use <name>` / `switch to <name>`
- Add a new vault to config: `add vault <name> at <path>`
- Remove a vault: `remove vault <name>`
- List vaults: `list vaults` / `which vaults do I have`
- Status: `what vault am I on` / `current vault`

## Switch active

User says: "use work" or "switch to work" or `/commonplace use work`.

1. Read config.
2. If `vaults["work"]` doesn't exist → list available vaults and ask which.
3. Validate `vaults["work"].path` still exists and contains constitution.
4. Update `config.active = "work"`. Write back.
5. Confirm:
   > ✓ Active vault is now **work** at `<path>`
   > Constitution last modified: <git log -1 of constitution.md, if available>

The switch is **persistent**. Subsequent invocations use this until the user switches again.

## Add a new vault

User says: "add a new vault called <name> at <path>".

1. Read config.
2. If `vaults[<name>]` already exists → tell user, ask whether to overwrite or pick different name.
3. Validate path exists and has `.specify/memory/constitution.md`.
   - If path doesn't exist or lacks constitution → offer to scaffold a new one via `lib/setup-wizard.md`'s "create new" path
4. Add entry. Do **not** automatically switch active to the new vault — ask: "Switch active to <name> now? (y/N)"
5. Write config.

## Remove a vault

User says: "remove vault <name>".

1. Confirm: "This removes the entry from config but does NOT delete files at `<path>`. Proceed?"
2. If `<name>` is currently active, ask: "It's the active vault. After removal, which vault should become active? Pick from: <list>"
3. Update config.

## List vaults

User says: "list vaults".

Output format:

```
Configured vaults (3):

* default     /home/me/code/obsidian-vault          ← active
  work        /home/me/code/work-notes
  reading     /home/me/code/reading-vault           (path missing!)
```

Mark active with `*`. Mark broken paths with `(path missing!)`.

## Status

User asks: "which vault am I on" or "current vault".

Output:

```
Active vault: default
Path:         /home/me/code/obsidian-vault
Last commit:  2026-05-07 14:23  log daily/2026-05-07: ...
On branch:    main (clean)
In-progress specs: none
```

Use `git -C <vault> log -1`, `git -C <vault> status`, and `ls <vault>/.specify/specs/` to gather these.

## Edge cases

- User tries to switch to the currently active vault: tell them "already active", do nothing.
- User runs `use` without an argument: list vaults and ask which.
- User has only one vault and says "use default" where default is active: tell them, no-op.
