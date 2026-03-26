#!/bin/sh
# Inventory AI configuration files in a workspace.
# Output: one line per file — CATEGORY|STATUS|PATH
# Usage: list-workspace-files.sh [workspace-path]
set -eu

WS="${1:-.}"

# Helper: print present or absent line
check_file() {
  category="$1"
  filepath="$2"
  if [ -f "$WS/$filepath" ]; then
    echo "$category|present|$filepath"
  else
    echo "$category|absent|$filepath"
  fi
}

check_dir() {
  category="$1"
  dirpath="$2"
  if [ -d "$WS/$dirpath" ]; then
    echo "$category|present|$dirpath/"
  else
    echo "$category|absent|$dirpath/"
  fi
}

# --- Instructions ---
check_file instructions CLAUDE.md
check_file instructions .github/copilot-instructions.md
check_file instructions AGENTS.md

# Claude Code rules directory
check_dir instructions .claude/rules

# Nested CLAUDE.md files (excluding root and .claude/skills)
if [ -d "$WS" ]; then
  find "$WS" -name CLAUDE.md -not -path "$WS/CLAUDE.md" \
    -not -path "*/.claude/skills/*" \
    -not -path "*/node_modules/*" \
    -not -path "*/.git/*" 2>/dev/null | while read -r f; do
    rel="${f#"$WS"/}"
    echo "instructions|present|$rel"
  done
fi

# Copilot path-specific instructions
if [ -d "$WS/.github/instructions" ]; then
  find "$WS/.github/instructions" -name '*.instructions.md' 2>/dev/null | while read -r f; do
    rel="${f#"$WS"/}"
    echo "instructions|present|$rel"
  done
fi

# --- Skills ---
# Claude Code skills
if [ -d "$WS/.claude/skills" ]; then
  find "$WS/.claude/skills" -name SKILL.md 2>/dev/null | while read -r f; do
    rel="${f#"$WS"/}"
    echo "skills|present|$rel"
  done
fi

# Copilot / shared skills
for skills_dir in .copilot/skills .github/skills; do
  if [ -d "$WS/$skills_dir" ]; then
    find "$WS/$skills_dir" -name SKILL.md 2>/dev/null | while read -r f; do
      rel="${f#"$WS"/}"
      echo "skills|present|$rel"
    done
  fi
done

# --- Agents ---
# Claude Code agents
if [ -d "$WS/.claude/agents" ]; then
  find "$WS/.claude/agents" -name '*.md' 2>/dev/null | while read -r f; do
    rel="${f#"$WS"/}"
    echo "agents|present|$rel"
  done
fi

# Copilot agents
if [ -d "$WS/.github/agents" ]; then
  find "$WS/.github/agents" -name '*.agent.md' 2>/dev/null | while read -r f; do
    rel="${f#"$WS"/}"
    echo "agents|present|$rel"
  done
fi

# TODO Sprint 3: hooks, mcp
# TODO Sprint 4: prompts
