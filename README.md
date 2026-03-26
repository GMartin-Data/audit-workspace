# audit-workspace

Agent Skill that audits AI workspace configuration (Claude Code / GitHub Copilot) against best practices. Produces a scored compliance report with findings and corrective actions.

## Install

```bash
ln -s /path/to/audit-workspace ~/.claude/skills/audit-workspace
```

## Usage

In any project:

```
> Audit this workspace
```

## What gets audited

| Domain | Criteria | Status |
|--------|----------|--------|
| Instructions (CLAUDE.md, copilot-instructions, rules) | 13 criteria (I-01–I-13) | done |
| Skills (SKILL.md, frontmatter, evals, description) | 11 criteria (S-01–S-11) | done |
| Agents (boundaries, tools, permissions) | 10 criteria (A-01–A-10) | done |
| Hooks | 8 criteria (H-01–H-08) | planned |
| MCP | 6 criteria (M-01–M-06) | planned |
| Prompt files | 6 criteria (P-01–P-06) | planned |

## Scoring

```
score = max(0, 100 - (critical * 10) - (warning * 3) - (info * 1))
```

## Context detection

The skill auto-detects which tools are configured and loads only relevant criteria:

| Context | Detection | Criteria loaded |
|---------|-----------|----------------|
| Claude Code | `.claude/` or `CLAUDE.md` exists | common + cc |
| Copilot | `.github/copilot-instructions.md` or `.github/agents/` exists | common + copilot |
| Dual | Both detected | common + cc + copilot |
| None | Neither detected | common only |
