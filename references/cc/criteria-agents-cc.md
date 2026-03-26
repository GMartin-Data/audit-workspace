# Agent Criteria — Claude Code Only

Criteria that apply only when context is `cc` or `dual`.

---

## A-08 — Explicit permission mode [warning]

**Check**: If an agent has access to dangerous tools (Bash, Write, Edit without restrictions), it should declare an explicit `permissionMode` in its frontmatter or configuration.
**Heuristic**: If the agent's tools include `Bash` without restrictions or `Write`/`Edit` broadly, check for `permissionMode` in frontmatter or body. Values: `default`, `acceptEdits`, `bypassPermissions`.
**Pass**: Agent has no dangerous tools, OR `permissionMode` is explicitly set.
**Fail message**: `<file>` has access to dangerous tools but no explicit `permissionMode` — the permission behavior is implicit and may surprise users.
**Action**: Add `permissionMode` to the agent frontmatter. Use `default` for interactive approval, `acceptEdits` for auto-approving edits, or document why bypass is appropriate.

---

## A-10 — Cost-efficient model for exploration subagents [info]

**Check**: Subagents used for exploration, search, or read-only tasks should specify a lighter model (haiku or sonnet) rather than defaulting to opus.
**Heuristic**: If the agent name or description suggests exploration/search ("explore", "search", "find", "scan", "list", "index"), check for `model` field in frontmatter or body.
**Pass**: Agent is not an exploration type, OR a non-opus model is specified.
**Fail message**: `<file>` is an exploration agent with no model override — it defaults to the most expensive model. Using `model: haiku` or `model: sonnet` would reduce costs without impacting quality for search tasks.
**Action**: Add `model: haiku` or `model: sonnet` to the agent configuration.
