---
name: formatter
description: "Use this skill to format code files according to project standards. Triggers when the user asks to format, lint, or clean up code style."
---

# Formatter

Format code files using the project's configured formatters.

## Process

Run the appropriate formatter based on file type:
- Python: `ruff format <file>`
- SQL: `sqlfluff fix <file>`

## Gotchas

- Never format generated files (migrations, lock files)
- Always run linter after formatting to catch remaining issues
