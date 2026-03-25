# Instruction Criteria — Copilot Only

Criteria that apply only when context is `copilot` or `dual`.

---

## I-11 — Path-specific instructions have valid applyTo [warning]

**Check**: Files under `.github/instructions/` with the `.instructions.md` extension must have YAML frontmatter containing a valid `applyTo` field.
**Heuristic**: For each `.instructions.md` file:
1. Check for YAML frontmatter delimiters (`---` at line 1 and a closing `---`).
2. Within the frontmatter, check for `applyTo:` with a non-empty value (glob pattern).
**Pass**: All `.instructions.md` files have valid `applyTo` frontmatter.
**Fail message**: `<file>` is missing `applyTo` frontmatter — Copilot will not apply these instructions to the correct files.
**Action**: Add YAML frontmatter with `applyTo` glob pattern, e.g.:
```yaml
---
applyTo: "**/*.py"
---
```

---

## I-12 — AGENTS.md present for coding agent [info]

**Check**: If Copilot coding agent markers are detected, AGENTS.md should exist.
**Markers**: `.github/agents/` directory exists, or a GitHub Actions workflow references `copilot`.
**Pass**: No coding agent markers found, OR AGENTS.md exists at the workspace root.
**Fail message**: Copilot coding agent detected but no AGENTS.md found — the agent has no high-level project guidance.
**Action**: Create an AGENTS.md at the workspace root with project overview, setup instructions, and coding conventions for the autonomous agent.
