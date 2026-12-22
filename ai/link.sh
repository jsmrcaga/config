#!/usr/bin/env bash

set -e

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_skills() {
	local NAME="$1"
	local TARGET_DIR="$2"

	mkdir -p "$TARGET_DIR"

	echo "$1: Looking skills in $CURRENT_DIR/skills/*/"

	for dir in "$CURRENT_DIR"/skills/*/; do
		[ -d "$dir" ] || continue

		local dir="${dir%/}"
		local skill_name=$(basename "$dir")
		local target_link="$TARGET_DIR/$skill_name"

		ln -sfn "$dir" "$target_link"
		echo "    Linked $skill_name to $target_link !"
	done

	echo "$1: Done linking skills"
}


link_agents() {
	local NAME="$1"
	local TARGET_DIR="$2"

	mkdir -p "$TARGET_DIR"

	echo "$1: Looking agents in $CURRENT_DIR/agents/*"

	for file in "$CURRENT_DIR"/agents/*; do
		[ -f "$file" ] || continue

		local agent_name=$(basename "$dir")
		local target_link="$TARGET_DIR/$agent_name"

		ln -sfn "$dir" "$target_link"
		echo "    Linked $agent_name to $target_link !"
	done

	echo "$1: Done linking agents"
}

link_claude() {
	mkdir -p "$HOME/.claude"
	# Agents: ~/.claude/agents
	link_agents Claude "$HOME/.claude/agents"
	# Skills: ~/.claude/skills/<name>/SKILL.md
	link_skills Claude "$HOME/.claude/skills"
	# Instructions:$ ~/.claude/CLAUDE.md
	ln -sfn "$CURRENT_DIR/global-instructions/INSTRUCTIONS.md" "$HOME/.claude/CLAUDE.md"
}

link_copilot() {
	mkdir -p "$HOME/.copilot"
	# Agents: ~/.copilot/agents/
	link_agents "GitHub Copilot" "$HOME/.copilot/agents"
	# Skills: ~/.copilot/skills/<skill-name>/SKILL.md
	link_skills "GitHub Copilot" "$HOME/.copilot/skills"
	# Instructions: ~/.copilot/copilot-instructions.md
	ln -sfn "$CURRENT_DIR/global-instructions/INSTRUCTIONS.md" "$HOME/.copilot/copilot-instructions.md"
}

link_claude
echo ""
link_copilot
