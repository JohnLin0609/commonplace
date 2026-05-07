#!/usr/bin/env bash
# create-spec.sh — Create a new spec folder and matching git branch.
#
# Usage:
#   ./create-spec.sh lite "clear-atomic-habits"
#   ./create-spec.sh heavy "rewrite-habit-formation"

set -euo pipefail

if [ $# -lt 2 ]; then
  echo "Usage: $0 <lite|heavy> <topic-slug>" >&2
  exit 1
fi

TIER="$1"
TOPIC="$2"

if [ "$TIER" != "lite" ] && [ "$TIER" != "heavy" ]; then
  echo "Error: tier must be 'lite' or 'heavy', got '$TIER'" >&2
  exit 1
fi

# Find vault root (this script lives at .specify/scripts/)
VAULT_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$VAULT_ROOT"

# Working tree must be clean
if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "Error: working tree is not clean. Commit or stash first." >&2
  git status --short >&2
  exit 1
fi

YEAR_MONTH="$(date +%Y-%m)"
SPECS_DIR=".specify/specs/$YEAR_MONTH"
mkdir -p "$SPECS_DIR"

# Find next number for this year-month
LAST_NUM=$(ls -1 "$SPECS_DIR" 2>/dev/null | grep -E '^[0-9]{3}-' | sort | tail -1 | cut -d- -f1 || echo "000")
NEXT_NUM=$(printf "%03d" $((10#$LAST_NUM + 1)))

SPEC_ID="$NEXT_NUM-$TOPIC"
SPEC_PATH="$SPECS_DIR/$SPEC_ID"

if [ -d "$SPEC_PATH" ]; then
  echo "Error: $SPEC_PATH already exists" >&2
  exit 1
fi

mkdir -p "$SPEC_PATH"

# Copy template
if [ "$TIER" = "lite" ]; then
  cp .specify/templates/spec-lite-template.md "$SPEC_PATH/spec.md"
  BRANCH="lit/$YEAR_MONTH-$SPEC_ID"
else
  cp .specify/templates/spec-heavy-template.md "$SPEC_PATH/spec.md"
  BRANCH="heavy/$YEAR_MONTH-$SPEC_ID"
fi

# Create branch
git checkout -b "$BRANCH"

echo ""
echo "✅ Spec created:"
echo "   path:   $SPEC_PATH/"
echo "   branch: $BRANCH"
echo "   tier:   $TIER"
echo ""
echo "Next: edit $SPEC_PATH/spec.md and fill in the content"
