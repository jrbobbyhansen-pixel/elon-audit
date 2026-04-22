#!/usr/bin/env bash
# elon-audit install script
# Installs the elon-audit Claude Code skill to ~/.claude/skills/elon-audit/

set -e

SKILL_DIR="$HOME/.claude/skills/elon-audit"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing elon-audit skill..."

mkdir -p "$SKILL_DIR"
cp "$SCRIPT_DIR/SKILL.md" "$SKILL_DIR/SKILL.md"

echo ""
echo "elon-audit installed to $SKILL_DIR"
echo ""
echo "Start a new Claude Code session and use /elon-audit from inside any project directory."
