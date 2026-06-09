#!/usr/bin/env bash
# Install one or more Claude Code skills into ~/.claude/skills/
# Usage:
#   ./install.sh                    # install all
#   ./install.sh stitch seo-audit   # install selected

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
SKILLS_DEST="$HOME/.claude/skills"

if [ ! -d "$SKILLS_SRC" ]; then
  echo "Error: $SKILLS_SRC does not exist." >&2
  exit 1
fi

mkdir -p "$SKILLS_DEST"

if [ "$#" -eq 0 ]; then
  SKILLS=()
  while IFS= read -r dir; do
    SKILLS+=("$(basename "$dir")")
  done < <(find "$SKILLS_SRC" -mindepth 1 -maxdepth 1 -type d)
else
  SKILLS=("$@")
fi

for name in "${SKILLS[@]}"; do
  src="$SKILLS_SRC/$name"
  dest="$SKILLS_DEST/$name"
  if [ ! -d "$src" ]; then
    echo "✗ skill not found: $name" >&2
    continue
  fi
  if [ -e "$dest" ]; then
    echo "↻ overwriting $dest"
    rm -rf "$dest"
  fi
  cp -R "$src" "$dest"
  echo "✓ installed: $name → $dest"
done

echo ""
echo "Done. Start a new Claude Code session and run /help to see your skills."
