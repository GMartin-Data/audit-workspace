#!/bin/sh
# Detect AI tool context in a workspace.
# Output: one word on stdout — cc, copilot, dual, or none.
# Usage: detect-context.sh [workspace-path]
set -eu

WS="${1:-.}"

has_cc=0
has_copilot=0

# Claude Code markers
if [ -f "$WS/CLAUDE.md" ] || [ -d "$WS/.claude" ]; then
  has_cc=1
fi

# Copilot markers
if [ -f "$WS/.github/copilot-instructions.md" ] \
  || [ -d "$WS/.github/agents" ] \
  || [ -f "$WS/.vscode/mcp.json" ]; then
  has_copilot=1
fi

if [ "$has_cc" -eq 1 ] && [ "$has_copilot" -eq 1 ]; then
  echo "dual"
elif [ "$has_cc" -eq 1 ]; then
  echo "cc"
elif [ "$has_copilot" -eq 1 ]; then
  echo "copilot"
else
  echo "none"
fi
