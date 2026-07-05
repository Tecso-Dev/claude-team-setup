#!/usr/bin/env bash
# TECSO Claude Code team setup — installs all skills into ~/.claude/skills
# Usage:  ./install.sh          (adds new skills, never touches existing ones)
#         ./install.sh --force  (also overwrites existing skills with repo versions)
set -euo pipefail

SRC="$(cd "$(dirname "$0")/skills" && pwd)"
DEST="${HOME}/.claude/skills"
FORCE="${1:-}"

mkdir -p "$DEST"

installed=0; updated=0; skipped=0
for dir in "$SRC"/*/; do
  name="$(basename "$dir")"
  if [ -d "$DEST/$name" ]; then
    if [ "$FORCE" = "--force" ]; then
      rm -rf "$DEST/$name"
      cp -R "$dir" "$DEST/$name"
      updated=$((updated+1))
    else
      skipped=$((skipped+1))
    fi
  else
    cp -R "$dir" "$DEST/$name"
    installed=$((installed+1))
  fi
done

echo "✅ Skills — installed: $installed, updated: $updated, skipped (already present): $skipped"
echo "   Total now in ~/.claude/skills: $(ls "$DEST" | wc -l | tr -d ' ')"
echo
echo "Restart Claude Code to load them. Then finish the per-person steps in README.md"
echo "(gh auth login, Magic MCP, claude-mem)."
