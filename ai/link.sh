#!/usr/bin/env bash

set -e

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_claude() {
	mkdir -p "$HOME/.claude"
	# ~/.claude/agents
	# ~/.claude/skills/<name>/SKILL.md
	ln -s "$CURRENT_DIR/global-instructions/INSTRUCTIONS.md" "$HOME/.claude/CLAUDE.md"
}

link_copilot() {
	mkdir -p "$HOME/.copilot"
	# ~/.copilot/skills/<skill-name>/SKILL.md
	ln -s "$CURRENT_DIR/global-instructions/INSTRUCTIONS.md" "$HOME/.copilot/copilot-instructions.md"
}

link_claude
link_copilot
