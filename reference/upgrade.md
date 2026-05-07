# Upgrading an Existing Vault

If you initialized a vault with an older version of `commonplace`, here's how to upgrade.

## Diff-based upgrade (recommended)

Only update what changed in the skill. Don't blanket-overwrite — your CLAUDE.md and constitution.md may have been customized.

### 1. Inspect what's bundled in the current skill

```bash
ls ~/.claude/skills/commonplace/templates/vault-root/
ls ~/.claude/skills/commonplace/templates/specify-tree/memory/
ls ~/.claude/skills/commonplace/templates/claude-commands/
```

### 2. Compare with your vault

For each file:

```bash
diff ~/.claude/skills/commonplace/templates/vault-root/CLAUDE.md \
     <vault>/CLAUDE.md
```

### 3. Selective merge

For files you've **not** customized → safe to copy from skill:

```bash
cp ~/.claude/skills/commonplace/templates/claude-commands/spec.md \
   <vault>/.claude/commands/spec.md
```

For files you've customized → manually merge upstream changes:

- Open both side by side
- Decide which sections to take from the skill update vs. keep your version
- Commit with `[UPGRADE]` tag in the message

### 4. Constitution

**Don't auto-overwrite the constitution.** It's the supreme document and you may have amended it. Compare diffs and decide article by article.

## Forcing a clean re-init

If you want a completely fresh setup and you know your customizations are minor:

```bash
# Backup first
tar czf vault-backup-$(date +%Y%m%d).tar.gz <vault>

# Save off your custom files
mkdir /tmp/vault-custom
cp <vault>/CLAUDE.md /tmp/vault-custom/
cp <vault>/.specify/memory/constitution.md /tmp/vault-custom/

# Run init in a fresh dir, copy notes back
mkdir <vault>-new
~/.claude/skills/commonplace/scripts/init-vault.sh <vault>-new
cp -r <vault>/{00-inbox,10-daily,20-literature,30-permanent,40-projects,50-areas,60-archive} <vault>-new/
cp -r <vault>/.specify/{specs,archive} <vault>-new/.specify/

# Manually re-apply your CLAUDE.md / constitution customizations from /tmp/vault-custom/
```

## What changed between versions

The skill itself doesn't currently version-tag, so when major changes happen, check the skill's commit history (or your local copy's mtime) against your vault's last commits to find the delta.
