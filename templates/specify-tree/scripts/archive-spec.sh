#!/usr/bin/env bash
# archive-spec.sh — Move a completed spec into .specify/archive/.
#
# Usage (from vault root):
#   ./.specify/scripts/archive-spec.sh 2026-05/007-rewrite-habit-formation
#
# Run this after the squash-merge has landed on main.

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <year-month/spec-id>" >&2
  echo "Example: $0 2026-05/007-rewrite-habit-formation" >&2
  exit 1
fi

SPEC_REL="$1"

VAULT_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$VAULT_ROOT"

SRC=".specify/specs/$SPEC_REL"
DST_DIR=".specify/archive/$(dirname "$SPEC_REL")"
DST="$DST_DIR/$(basename "$SPEC_REL")"

if [ ! -d "$SRC" ]; then
  echo "Error: $SRC does not exist" >&2
  exit 1
fi

if [ -d "$DST" ]; then
  echo "Error: $DST already exists, refusing to overwrite" >&2
  exit 1
fi

# Sanity: should be on main when archiving
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
if [ "$CURRENT_BRANCH" != "main" ]; then
  echo "Warning: currently on '$CURRENT_BRANCH', not 'main'. Continue? (y/N)" >&2
  read -r ANSWER
  if [ "$ANSWER" != "y" ]; then
    echo "Cancelled."
    exit 0
  fi
fi

mkdir -p "$DST_DIR"
git mv "$SRC" "$DST"

echo "✅ Archived: $DST"
echo ""
echo "Suggested next step:"
echo "  git commit -m \"archive($(basename "$SPEC_REL")): moved to .specify/archive/\""
