# Skill Criteria — Common

Criteria that apply to all skills regardless of context (cc, copilot, or dual).

---

## S-01 — Valid YAML frontmatter [critical]

**Check**: Each SKILL.md has valid YAML frontmatter with opening and closing `---` delimiters.
**Tool**: `scripts/check-yaml-frontmatter.sh <file> name description`
**Pass**: `{"valid": true, ...}`
**Fail message**: `<file>` has invalid or missing YAML frontmatter — the skill cannot be discovered by the agent.
**Action**: Add valid frontmatter with at least `name` and `description` fields.

---

## S-02 — Description is a trigger [critical]

**Check**: The `description` field is present, non-empty, and written as a trigger (tells the agent WHEN to use the skill, not just WHAT it does).
**Heuristic**: The description should contain intent-oriented language. Look for patterns like "use when", "use this", "triggers", "whenever", "for tasks". Flag if the description only describes the skill without indicating when to use it.
**Pass**: Description contains at least one trigger-oriented phrase.
**Fail message**: `<skill>` description reads as a summary, not a trigger — the agent may not know when to invoke it.
**Action**: Rewrite the description to start with "Use this skill when..." or include explicit trigger phrases.

---

## S-03 — Description length [warning]

**Check**: The `description` field is under 1024 characters.
**Threshold**: 1024 characters (hard limit from Claude Code parser).
**Pass**: Description length ≤ 1024 characters.
**Fail message**: `<skill>` description is `<n>` characters (max: 1024) — it will be truncated or rejected.
**Action**: Shorten the description. Focus on when to trigger, not implementation details.

---

## S-04 — Skill is a directory [info]

**Check**: The skill is a directory containing SKILL.md, not a standalone SKILL.md file.
**Pass**: SKILL.md is inside a named directory (e.g., `.claude/skills/my-skill/SKILL.md`).
**Fail message**: `<file>` is a standalone SKILL.md — consider wrapping it in a directory to support references, scripts, and assets.
**Action**: Move SKILL.md into a named directory.

---

## S-05 — Gotchas section present [info]

**Check**: The SKILL.md body contains a section named "Gotchas", "Pitfalls", "Caveats", or equivalent.
**Heuristic**: Search for headings containing: "gotcha", "pitfall", "caveat", "watch out", "common mistake".
**Pass**: At least one such heading found.
**Fail message**: `<skill>` has no Gotchas section — documenting common mistakes helps the agent avoid known failure modes.
**Action**: Add a `## Gotchas` section listing known pitfalls.

---

## S-06 — No overly prescriptive step-by-step [info]

**Check**: The SKILL.md does not contain rigidly numbered step-by-step instructions that constrain the agent unnecessarily.
**Heuristic**: Flag if the body contains more than 5 consecutively numbered steps (e.g., "1.", "2.", "3.", "4.", "5.", "6.") in a single section. Short numbered lists (≤ 5) are fine.
**Pass**: No section with more than 5 consecutive numbered steps.
**Fail message**: `<skill>` has overly prescriptive step-by-step instructions — this reduces the agent's ability to adapt to context. Prefer goals and constraints over rigid sequences.
**Action**: Replace long step-by-step sequences with objectives, constraints, and decision criteria.

---

## S-07 — Bundled resources for large skills [info]

**Check**: If SKILL.md exceeds 50 lines, the skill directory should contain at least one of: `references/`, `scripts/`, `examples/`, or `assets/`.
**Tool**: `scripts/count-lines.sh <SKILL.md>`
**Threshold**: 50 lines.
**Pass**: SKILL.md ≤ 50 lines, OR at least one resource directory exists.
**Fail message**: `<skill>` SKILL.md has `<n>` lines with no bundled resources — consider splitting detailed content into reference files to keep SKILL.md lean.
**Action**: Extract detailed instructions, examples, or schemas into `references/` files.

---

## S-08 — Evals present [warning]

**Check**: The skill directory contains an `evals/` directory with at least one file.
**Pass**: `evals/` exists and contains at least one file.
**Fail message**: `<skill>` has no evals — there is no way to verify the skill works correctly or to improve it systematically.
**Action**: Create an `evals/` directory with at least one eval testing the skill's core functionality.

---

## S-09 — Dangerous skills have invocation guard [warning]

**Check**: Skills whose name or description suggests destructive operations (deploy, delete, destroy, drop, purge, reset) should have safeguards.
**Heuristic**: If the skill name or description matches any of: "deploy", "delete", "destroy", "drop", "purge", "reset", "migrate", check for presence of confirmation/guard language in the body (e.g., "confirm", "dry-run", "require approval", "never do").
**Pass**: Skill is not dangerous, OR dangerous skill has safeguard language.
**Fail message**: `<skill>` appears to perform destructive operations but has no safeguard — the agent may execute dangerous actions without confirmation.
**Action**: Add a confirmation step, dry-run mode, or explicit boundaries to prevent accidental destructive operations.

---

## S-10 — No duplication with global instructions [warning]

**Check**: The SKILL.md does not duplicate content already present in the workspace's instruction files (CLAUDE.md, copilot-instructions.md).
**Heuristic**: Compare the SKILL.md body with instruction files. Flag if more than 30% of non-empty lines in SKILL.md also appear verbatim in an instruction file.
**Pass**: Less than 30% overlap.
**Fail message**: `<skill>` duplicates `<n>%` of its content with `<instruction-file>` — duplicated rules waste context window and may diverge over time.
**Action**: Remove duplicated content from SKILL.md. Reference the instruction file instead, or move shared rules to instructions and keep only skill-specific content in SKILL.md.
