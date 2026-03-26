# Skill Criteria — Claude Code Only

Criteria that apply only when context is `cc` or `dual`.

---

## S-11 — Fork context for heavy skills [info]

**Check**: Skills that perform heavy, long-running, or isolated tasks should use `context: fork` to run in a subagent with a fresh context window.
**Heuristic**: If the skill name or description suggests a heavy task (benchmark, migrate, refactor, generate, bulk, batch, scan, audit), check the SKILL.md body or frontmatter for `context: fork` or references to subagent isolation.
**Pass**: Skill is not heavy, OR heavy skill mentions fork/subagent context.
**Fail message**: `<skill>` appears to perform heavy work but does not use `context: fork` — it may pollute the main conversation's context window.
**Action**: Add `context: fork` to the skill's configuration or document why it should run in the main context.
