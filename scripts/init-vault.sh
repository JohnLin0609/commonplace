#!/usr/bin/env bash
# init-vault.sh — Scaffold a new SDD vault from bundled templates.
#
# Usage:
#   ~/.claude/skills/commonplace/scripts/init-vault.sh [vault-dir]
#
# If vault-dir is omitted, uses the current working directory.

set -euo pipefail

# Resolve skill root and templates dir
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TEMPLATES="$SKILL_DIR/templates"

# Resolve vault dir
VAULT_DIR="${1:-$PWD}"
if [ ! -d "$VAULT_DIR" ]; then
  echo "Error: $VAULT_DIR is not a directory" >&2
  exit 1
fi
VAULT_DIR="$(cd "$VAULT_DIR" && pwd)"

# Refuse to re-init
if [ -f "$VAULT_DIR/.specify/memory/constitution.md" ]; then
  echo "Error: Vault already initialized at $VAULT_DIR" >&2
  echo "       (.specify/memory/constitution.md exists)" >&2
  echo "       To upgrade, see reference/upgrade.md in the skill." >&2
  exit 1
fi

# Verify templates exist
for required in vault-root specify-tree claude-commands note-templates; do
  if [ ! -d "$TEMPLATES/$required" ]; then
    echo "Error: Skill is broken — missing $TEMPLATES/$required" >&2
    exit 1
  fi
done

cd "$VAULT_DIR"

echo "→ Initializing SDD vault at $VAULT_DIR"

# 1. Create directory structure
echo "  Creating directory structure..."
mkdir -p 00-inbox 10-daily 20-literature 20-literature/dialogues 30-permanent 40-projects 50-areas 60-archive
mkdir -p templates
mkdir -p .archive
mkdir -p .claude/commands
mkdir -p .specify/memory .specify/templates .specify/scripts .specify/specs .specify/archive

# 2. Copy vault root files
echo "  Installing CLAUDE.md, AGENTS.md, README.md, .gitignore..."
cp "$TEMPLATES/vault-root/CLAUDE.md" .
cp "$TEMPLATES/vault-root/AGENTS.md" .
cp "$TEMPLATES/vault-root/README.md" .
cp "$TEMPLATES/vault-root/gitignore" .gitignore

# 3. Copy .specify/ tree
echo "  Installing .specify/ tree (constitution, templates, scripts)..."
cp "$TEMPLATES/specify-tree/memory/constitution.md" .specify/memory/
cp "$TEMPLATES/specify-tree/templates/"* .specify/templates/
cp "$TEMPLATES/specify-tree/scripts/"*.sh .specify/scripts/
chmod +x .specify/scripts/*.sh

# 4. Copy slash commands
echo "  Installing slash commands..."
cp "$TEMPLATES/claude-commands/"*.md .claude/commands/

# 5. Copy note templates
echo "  Installing note templates..."
cp "$TEMPLATES/note-templates/"*.md templates/

# 6. Add .gitkeep to empty dirs so git tracks them
for d in 00-inbox 10-daily 20-literature 20-literature/dialogues 30-permanent 40-projects 50-areas 60-archive .archive .specify/specs .specify/archive; do
  touch "$d/.gitkeep"
done

echo ""
echo "✅ Vault initialized."
echo ""
echo "Next steps:"
echo "  1. Initialize git:"
echo "       cd \"$VAULT_DIR\""
echo "       git init"
echo "       git add ."
echo "       git commit -m \"Initial vault setup\""
echo ""
echo "  2. Open in Obsidian:"
echo "       Settings → Templates → set Template folder to 'templates'"
echo ""
echo "  3. Restart Claude Code in this directory so it picks up CLAUDE.md"
echo "     and the new slash commands (/spec, /plan, /save, etc.)"
echo ""
echo "  4. Read README.md for the full operating manual."
