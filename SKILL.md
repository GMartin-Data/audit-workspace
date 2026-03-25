---
name: audit-workspace
description: >
  Audit workspace AI configuration against best practices for Claude Code,
  GitHub Copilot, or both. Use when the user says: "audit this workspace",
  "check my config", "is my CLAUDE.md correct?", "best practices check",
  "what's missing in my workspace?", "is my project ready for AI?",
  "review my copilot setup", "audit my instructions". Produces a structured
  compliance report with score, findings by severity, and prioritized next steps.
  Do NOT use for creating or writing configuration files — only for auditing
  existing (or missing) ones.
---

# Audit Workspace

Audit AI configuration files in a workspace against best practices.
Sprint 1 scope: instruction files only.

## Context Detection

Run `scripts/detect-context.sh <workspace-path>` to get one of: `cc`, `copilot`, `dual`, `none`.

Load references based on context:
- **Always**: `references/common/criteria-instructions.md`
- **cc or dual**: also load `references/cc/criteria-instructions-cc.md`
- **copilot or dual**: also load `references/copilot/criteria-instructions-cop.md`
- **cc or copilot (not dual)**: also load `references/dual/criteria-interop.md`
- **none**: only common criteria apply (I-01 will fire as critical)

## Inventory

Run `scripts/list-workspace-files.sh <workspace-path>` to get a table of `CATEGORY|STATUS|PATH` lines.

Group results by category. For Sprint 1, only the `instructions` category is audited.

## Audit Process

For each instruction file with status `present`:
1. Read the file content.
2. Count lines with `scripts/count-lines.sh <file>`.
3. Apply every criterion from the loaded references. Each criterion documents its own check logic, patterns, thresholds, and messages.

For absent files, check whether their absence triggers a criterion (e.g., I-01 if no instruction file exists at all).

Collect findings as: `{criterion_id, severity, file, message, action}`.

## Report Format

Output the report in this exact structure:

```
AUDIT REPORT — <project-name> — <date>
DETECTED CONTEXT: <Claude Code | Copilot | Dual | None>

GLOBAL SCORE: <score>/100

INVENTORY
  <status>  <path>
  ...

FINDINGS
  🔴 CRITICAL (<count>)
    [<id>] <file> — <message>
    → <corrective action>

  🟡 WARNING (<count>)
    [<id>] <file> — <message>
    → <corrective action>

  🔵 INFO (<count>)
    [<id>] <file> — <message>
    → <corrective action>

NEXT STEPS
  1. <highest priority action>
  2. ...
  3. ...
```

Omit empty severity sections. Limit NEXT STEPS to 3–5 items, ordered by impact.

If context is `dual`, add an INTEROPERABILITY section between FINDINGS and NEXT STEPS with cross-tool recommendations.

## Scoring

```
score = max(0, 100 - (critical_count * 10) - (warning_count * 3) - (info_count * 1))
```

## Gotchas

- **Self-audit trap**: Never audit files under the skill's own directory. If the workspace contains this skill, exclude it.
- **Cross-context bleed**: Never apply cc-only criteria to a copilot-only context or vice versa. The context detection output is the single source of truth.
- **Absent ≠ finding**: A missing `.github/copilot-instructions.md` in a cc-only project is not a finding (except via I-09 as info).
- **Score floor**: The score cannot go below 0.
- **One finding per violation**: If a file triggers I-02 (too long), count it once even if it's 500 lines over the threshold.

## References

| Path | Content | When to load |
|------|---------|--------------|
| `references/common/criteria-instructions.md` | I-01 to I-08 | Always |
| `references/cc/criteria-instructions-cc.md` | I-10, I-13 | cc or dual |
| `references/copilot/criteria-instructions-cop.md` | I-11, I-12 | copilot or dual |
| `references/dual/criteria-interop.md` | I-09 | cc-only or copilot-only |

## Scripts

| Script | Purpose |
|--------|---------|
| `scripts/detect-context.sh [path]` | Detect cc/copilot/dual/none |
| `scripts/list-workspace-files.sh [path]` | Inventory AI config files |
| `scripts/count-lines.sh <file>` | Count lines in a file |
