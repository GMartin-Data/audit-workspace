#!/bin/sh
# Count lines in a file. Outputs 0 if file does not exist.
# Usage: count-lines.sh <file-path>
set -eu

if [ $# -eq 0 ]; then
  echo "Usage: count-lines.sh <file-path>" >&2
  exit 1
fi

if [ -f "$1" ]; then
  wc -l < "$1" | tr -d ' '
else
  echo "0"
fi
