#!/usr/bin/env bash
set -e

SKILL_NAME="style"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/$SKILL_NAME"
REPO="https://github.com/leeorlandi/claude-style-skill"

if [ -d "$DEST" ]; then
  echo "Already installed at $DEST"
  echo "To reinstall: rm -rf $DEST && bash install.sh"
  exit 1
fi

echo "Installing /style skill to $DEST..."
git clone "$REPO" "$DEST"
echo ""
echo "✓ Done. Use /style in any Claude Code session."
echo "  Try: /style set t v=brief +persist"
