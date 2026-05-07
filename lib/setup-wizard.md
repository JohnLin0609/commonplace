# Setup Wizard

The first-run setup walk-through. Triggered when `config.json` is missing or `vaults` is empty.

## Goal

End state: `config.json` exists and contains at least one vault marked as `active`. The vault is fully initialized (has `.specify/memory/constitution.md`).

## Procedure

### Step 1 — Greet and explain

Tell the user:

> First-time setup. I'll record where your vault lives so you can drop content from anywhere.
>
> Two options:
> 1. Point me at an **existing** initialized vault (must have `.specify/memory/constitution.md`)
> 2. **Create a new vault** at a path you choose (I'll scaffold the SDD structure)

Use `ask_user_input_v0` to let the user pick.

### Step 2a — Existing vault

If user picks option 1:

1. Ask for the absolute path. Examples to give them:
   - Linux/Mac: `/home/you/code/obsidian-vault`
   - Windows: `C:/Users/you/code/obsidian-vault` (forward slashes work in bash on Windows; backslashes too if quoted)
   - WSL: `/home/you/code/obsidian-vault` (Linux path inside WSL)
2. Validate using `Bash`:
   ```bash
   test -d "<path>" && test -f "<path>/.specify/memory/constitution.md" && echo "OK" || echo "FAIL"
   ```
3. If FAIL → tell user what's missing (path / constitution). Ask to re-enter or switch to "create new" path.
4. Ask for a nickname (default: `default`). Validate: lowercase letters, digits, hyphens only.
5. Write `config.json`:
   ```json
   {
     "vaults": {
       "<nickname>": {
         "path": "<absolute-path>",
         "label": "<optional human label>"
       }
     },
     "active": "<nickname>"
   }
   ```
6. Confirm:
   > ✓ Active vault: **<nickname>** at `<path>`
   >
   > You can now drop content from any directory. Try: "log: testing the setup"

### Step 2b — Create new vault

If user picks option 2:

1. Ask for the absolute path where the new vault should be created. Warn that the script will refuse if the path already contains `.specify/memory/constitution.md` (no overwrite).
2. Run the bundled init script:
   ```bash
   ~/.claude/skills/commonplace/scripts/init-vault.sh "<absolute-path>"
   ```
   Or on Windows with Git Bash, the equivalent path:
   ```bash
   "/c/Users/you/.claude/skills/commonplace/scripts/init-vault.sh" "C:/Users/you/code/obsidian-vault"
   ```
3. After successful scaffolding, also offer to `git init` the new vault:
   ```bash
   cd "<path>" && git init && git add . && git commit -m "Initial vault setup"
   ```
4. Ask for a nickname.
5. Write `config.json` (same structure as 2a step 5).
6. Confirm with the same template as 2a step 6, plus suggestions:
   > Suggested next steps:
   > - Open the vault in Obsidian: Settings → Open folder as vault → `<path>`
   > - Push to a remote: `git -C "<path>" remote add origin <url> && git -C "<path>" push -u origin main`

### Step 3 — Validate by doing

After config is written, take the user's original input (the thing they said when they triggered the skill) and process it as a normal operation. So if they originally said "log: just realized X" but got intercepted by setup, after setup completes, immediately resume:

> Setup done. Now processing your original request: "log: just realized X" — classifying as Tier 1 fragment...

This makes setup feel transparent rather than blocking.

## Special situations

### User already has a vault but skill was reinstalled

Same as 2a. Existing vault detection just looks for the marker file.

### User wants to set up multiple vaults during the wizard

Setup wizard handles ONE vault. After it finishes, the user can add more later via natural language ("add a new vault for work at /path") which routes to `lib/vault-switch.md`'s "add vault" subroutine.

Don't try to handle multi-vault during initial setup — it complicates the wizard for everyone.

### Path with spaces

Quote everything. The init script handles spaces correctly (uses `"$@"`). When advising the user:

> If your path contains spaces (e.g. `Obsidian Vault`), quote it: `init-vault.sh "/home/you/Documents/Obsidian Vault"`. Or rename to avoid spaces.

### Windows path edge cases

- Forward slashes in absolute paths work in Git Bash: `C:/Users/you/...`
- Backslashes need escaping in JSON: `"path": "C:\\Users\\you\\..."`
- WSL paths look like Linux paths: `/home/you/...`
- Don't mix Windows-side and WSL-side paths in the same config — they refer to different filesystems

## Don't

- Don't write config in any location other than the skill's own directory
- Don't auto-detect "likely" vault locations and write them. Always ask explicitly.
- Don't continue the user's original operation **before** config is written and confirmed.
