#!/bin/sh
# Check that a markdown file has valid YAML frontmatter with required fields.
# Usage: check-yaml-frontmatter.sh <file> [required-field ...]
# Output: JSON on stdout — {"valid": true/false, "fields": {"name": "value", ...}, "errors": [...]}
# Exit: always 0 (result is in the JSON, not the exit code)
set -eu

if [ $# -eq 0 ]; then
  echo '{"valid": false, "fields": {}, "errors": ["Usage: check-yaml-frontmatter.sh <file> [required-field ...]"]}'
  exit 0
fi

FILE="$1"
shift

if [ ! -f "$FILE" ]; then
  echo "{\"valid\": false, \"fields\": {}, \"errors\": [\"File not found: $FILE\"]}"
  exit 0
fi

# Check first line is ---
FIRST_LINE=$(head -n 1 "$FILE")
if [ "$FIRST_LINE" != "---" ]; then
  echo '{"valid": false, "fields": {}, "errors": ["No opening --- delimiter"]}'
  exit 0
fi

# Find closing --- (skip first line)
CLOSE_LINE=0
LINE_NUM=0
while IFS= read -r line; do
  LINE_NUM=$((LINE_NUM + 1))
  if [ "$LINE_NUM" -gt 1 ] && [ "$line" = "---" ]; then
    CLOSE_LINE=$LINE_NUM
    break
  fi
done < "$FILE"

if [ "$CLOSE_LINE" -eq 0 ]; then
  echo '{"valid": false, "fields": {}, "errors": ["No closing --- delimiter"]}'
  exit 0
fi

# Extract frontmatter fields (simple key: value parsing, single-line only)
FIELDS=""
ERRORS=""
VALID=true

# Parse key: value pairs between line 2 and CLOSE_LINE-1
LINE_NUM=0
while IFS= read -r line; do
  LINE_NUM=$((LINE_NUM + 1))
  [ "$LINE_NUM" -le 1 ] && continue
  [ "$LINE_NUM" -ge "$CLOSE_LINE" ] && break

  # Skip empty lines and comments
  case "$line" in
    ""|\#*) continue ;;
  esac

  # Extract key: value (skip multiline indicators like > or |)
  KEY=$(echo "$line" | sed -n 's/^\([a-zA-Z_-]*\):.*/\1/p')
  VALUE=$(echo "$line" | sed -n 's/^[a-zA-Z_-]*: *//p')

  if [ -n "$KEY" ]; then
    # Strip surrounding quotes from value
    VALUE=$(echo "$VALUE" | sed 's/^["'"'"']\(.*\)["'"'"']$/\1/')
    if [ -n "$FIELDS" ]; then
      FIELDS="$FIELDS, \"$KEY\": \"$VALUE\""
    else
      FIELDS="\"$KEY\": \"$VALUE\""
    fi
  fi
done < "$FILE"

# Check required fields
for REQ in "$@"; do
  FOUND=false
  case "$FIELDS" in
    *"\"$REQ\":"*) FOUND=true ;;
  esac
  if [ "$FOUND" = false ]; then
    VALID=false
    if [ -n "$ERRORS" ]; then
      ERRORS="$ERRORS, \"Missing required field: $REQ\""
    else
      ERRORS="\"Missing required field: $REQ\""
    fi
  fi
done

echo "{\"valid\": $VALID, \"fields\": {$FIELDS}, \"errors\": [$ERRORS]}"
