# Instruction Criteria — Claude Code Only

Criteria that apply only when context is `cc` or `dual`.

---

## I-10 — Use rules files for large CLAUDE.md [info]

**Check**: If CLAUDE.md exceeds 100 lines, `.claude/rules/` should contain at least one .md file.
**Tool**: `scripts/count-lines.sh CLAUDE.md`
**Threshold**: 100 lines.
**Pass**: CLAUDE.md ≤ 100 lines, OR `.claude/rules/` contains at least one .md file.
**Fail message**: CLAUDE.md has `<n>` lines with no .claude/rules/ files — consider splitting topic-specific rules into separate rule files for better maintainability.
**Action**: Extract domain-specific sections (e.g., python.md, testing.md, git.md) into `.claude/rules/` and keep CLAUDE.md as a high-level overview.

---

## I-13 — Nested CLAUDE.md convention [info]

**Check**: CLAUDE.md files in subdirectories should not duplicate root CLAUDE.md content.
**Heuristic**: If nested CLAUDE.md files exist, compare line-by-line with root CLAUDE.md. Flag if more than 30% of non-empty lines are identical.
**Pass**: No nested CLAUDE.md, or nested files have less than 30% overlap with root.
**Fail message**: `<nested-file>` shares `<n>%` of its content with root CLAUDE.md — nested files should contain only directory-specific overrides, not repeat global rules.
**Action**: Remove duplicated content from nested files. Use them only for directory-specific conventions (e.g., test conventions in tests/CLAUDE.md).
