#!/usr/bin/env bash
# Anti-Slop Design Skills installer (macOS / Linux / Git Bash on Windows)
# Copies skills/ and agents/ into your Claude Code config dir (~/.claude by default).
# Override the target with:  CLAUDE_HOME=/path/to/.claude ./install.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
SKILLS_DST="$CLAUDE_HOME/skills"
AGENTS_DST="$CLAUDE_HOME/agents"

echo "Anti-Slop Design Skills -> $CLAUDE_HOME"
mkdir -p "$SKILLS_DST" "$AGENTS_DST"

copied=0
for dir in "$SCRIPT_DIR"/skills/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  if [ -e "$SKILLS_DST/$name" ]; then
    echo "  overwrite skill: $name"
  else
    echo "  install   skill: $name"
  fi
  rm -rf "${SKILLS_DST:?}/$name"
  cp -R "$dir" "$SKILLS_DST/$name"
  copied=$((copied + 1))
done

for file in "$SCRIPT_DIR"/agents/*.md; do
  [ -f "$file" ] || continue
  name="$(basename "$file")"
  if [ -e "$AGENTS_DST/$name" ]; then
    echo "  overwrite agent: $name"
  else
    echo "  install   agent: $name"
  fi
  cp "$file" "$AGENTS_DST/$name"
  copied=$((copied + 1))
done

echo
echo "Done. Installed/updated $copied item(s)."
echo "Skills are available now. Agents become dispatchable on your next Claude Code session."
echo "Optional: paste docs/claude-md-snippet.md into your CLAUDE.md to wire the workflow."
