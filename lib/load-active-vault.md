# Load Active Vault

This file describes how the skill resolves the active vault on every invocation. Loaded by `SKILL.md` at Step 1.

## Procedure

1. **Locate config**:
   - Linux/Mac: `~/.claude/skills/commonplace/config.json`
   - Windows native: `%USERPROFILE%\.claude\skills\commonplace\config.json`
   - WSL: `~/.claude/skills/commonplace/config.json` (the WSL home, separate from Windows-side)

   Use `Read` tool with the absolute path. If running inside Claude Code's bash environment, you can also use `cat` via `Bash`.

2. **Detect missing config**:
   - File does not exist → trigger setup wizard (see `lib/setup-wizard.md`)
   - File exists but is not valid JSON → tell user the config is corrupted, show its content, ask whether to re-run setup or fix manually
   - Valid JSON but `vaults` is empty `{}` → trigger setup wizard

3. **Resolve active vault**:
   - Read `config.active` (a vault key, e.g. `"default"`)
   - Look up `config.vaults[<active>]` for the path
   - If `active` references a non-existent key, tell user and list available vaults; ask which to switch to

4. **Validate the path**:
   - The path must exist on disk
   - Must contain `<vault>/.specify/memory/constitution.md`
   - If validation fails, tell user the vault is missing or not initialized; ask whether to re-run setup or correct the path

5. **Load vault context**:
   - Read `<vault>/.specify/memory/constitution.md`
   - Read `<vault>/CLAUDE.md`
   - Optionally check for in-progress specs: `<vault>/.specify/specs/<YYYY-MM>/*` — if any folders exist there, briefly note them in your response so user remembers

6. **Set the working context**:
   - Use `<vault>` as the absolute base path for all subsequent file operations in this turn
   - For all git operations use `git -C <vault>` form, e.g. `git -C /home/me/code/obsidian-vault status`

## Caching note

There is no cross-turn caching. Each invocation reloads config + constitution + CLAUDE.md. This is intentional — the user might change config or constitution between turns.

## Active vault display

Whenever the skill performs a modifying operation, surface the active vault to the user, e.g.:

> Operating on vault: **default** at `/home/me/code/obsidian-vault`

This is part of Step 5 output discipline in SKILL.md.

## Errors and edge cases

- **Config exists but corrupted JSON** → don't auto-fix. Show the user, ask what to do.
- **Active vault path moved** → ask user for new path, update config.
- **Constitution missing inside vault** → the vault is broken or not initialized. Offer to run init via `lib/setup-wizard.md`'s "scaffold a new vault" path.
- **CLAUDE.md missing but constitution exists** → very unusual. Warn user; may need to copy from `templates/vault-root/CLAUDE.md`.
