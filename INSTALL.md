# Install — commonplace skill (v3, global mode)

A Claude Code skill that lets you operate on a knowledge vault from **any directory**. Stores vault location(s) in a per-machine config and routes every operation against the active vault using absolute paths.

## Prerequisites

- Claude Code (recent version, supports skills under `~/.claude/skills/`)
- `git` available on PATH
- A POSIX shell:
  - **Linux / macOS**: bash is built-in
  - **Windows**: install **Git for Windows** (includes Git Bash), or use **WSL**
- Obsidian recommended (not required — the vault is just markdown files)

## Install — Method 1: git clone (recommended)

This way you get easy updates via `git pull` and your install can be cloned onto every machine you use.

**Linux / macOS / WSL**

```bash
git clone https://github.com/<your-username>/commonplace.git ~/.claude/skills/commonplace
chmod +x ~/.claude/skills/commonplace/scripts/*.sh
chmod +x ~/.claude/skills/commonplace/templates/specify-tree/scripts/*.sh
```

**Windows (Git Bash)**

```bash
git clone https://github.com/<your-username>/commonplace.git "$USERPROFILE/.claude/skills/commonplace"
# chmod is unnecessary on NTFS; Git Bash runs .sh anyway
```

## Install — Method 2: zip download

For one-off installs without git:

**Linux / macOS / WSL**

```bash
mkdir -p ~/.claude/skills
unzip commonplace.zip -d ~/.claude/skills/
chmod +x ~/.claude/skills/commonplace/scripts/*.sh
chmod +x ~/.claude/skills/commonplace/templates/specify-tree/scripts/*.sh
```

**Windows (Git Bash)**

```bash
mkdir -p "$USERPROFILE/.claude/skills"
unzip commonplace.zip -d "$USERPROFILE/.claude/skills/"
```

## Verify

In any directory, start Claude Code:

```bash
claude
```

Then ask:

> What can the commonplace skill do?

Claude should describe the skill (loaded from your global skills directory).

## First use — automatic setup wizard

In any directory:

```bash
claude
```

Then say:

> Log this thought: testing the new vault setup

The skill detects no config exists and walks you through setup:

1. Asks: existing vault, or create new?
2. Asks for the path (absolute)
3. Validates
4. Asks for nickname (default: `default`)
5. Writes `config.json`
6. Resumes your original "log" request

After setup, `~/.claude/skills/commonplace/config.json` exists with one vault marked active.

## Subsequent use — from any directory

```bash
cd ~/projects/some-game-mod    # or wherever you are
claude
```

Then any of:

> Log: ECS hot-reload race condition — state survives reload but listeners reattach, causing duplicate firing

> Spec this: https://claude.ai/share/abc-123

> I want to rewrite my habit-formation note around the four-step model

> Promote yesterday's atomic-habits fragment

> Use work

> List vaults

The skill resolves the active vault from config and operates with absolute paths. No `cd` required.

## Multi-vault

Add a second vault:

> Add a new vault called work at /home/me/code/work-notes

Switch:

> Use work

See `reference/multi-vault.md` inside the skill for full details.

## Per-vault local mode (still available)

If you `cd` into a vault, the per-vault `.claude/commands/` (installed at vault init) provides `/spec`, `/plan`, `/save`, etc. operating on the local vault. Both modes coexist — they touch the same files, serialized through git.

## Update the skill

### If installed via git clone (recommended path)

```bash
cd ~/.claude/skills/commonplace
git pull
```

`config.json` is `.gitignore`d, so it survives. If you've locally modified skill files and have a conflict, resolve it like any git conflict.

### If installed via zip

Replace the folder. **Back up `config.json` first** — it lives inside the skill folder:

```bash
# Linux/Mac/WSL
cp ~/.claude/skills/commonplace/config.json ~/commonplace-config.bak.json
rm -rf ~/.claude/skills/commonplace
unzip commonplace.zip -d ~/.claude/skills/
chmod +x ~/.claude/skills/commonplace/scripts/*.sh
chmod +x ~/.claude/skills/commonplace/templates/specify-tree/scripts/*.sh
cp ~/commonplace-config.bak.json ~/.claude/skills/commonplace/config.json
```

## Uninstall

```bash
rm -rf ~/.claude/skills/commonplace
```

Does not delete any vault on disk.

## Troubleshooting

- **Skill not detected**: confirm path is exactly `~/.claude/skills/commonplace/SKILL.md` (case-sensitive on Linux/Mac)
- **Setup wizard re-runs every time**: `config.json` is missing or has invalid JSON; check with `cat ~/.claude/skills/commonplace/config.json`
- **`init-vault.sh: command not found` on Windows**: run from Git Bash, not PowerShell or cmd
- **Can't fetch a Claude.ai share link**: skill falls back to manual paste — just paste the conversation when prompted
- **Active vault path moved**: tell the skill the new path; it updates config in place
- **Two machines disagree on which vault is active**: configs are per-machine by design; not a bug
