# Agent Criteria — Common

Criteria that apply to all agent definitions regardless of context (cc, copilot, or dual).

---

## A-01 — Valid YAML frontmatter [critical]

**Check**: Each agent file has valid YAML frontmatter with opening and closing `---` delimiters.
**Tool**: `scripts/check-yaml-frontmatter.sh <file>`
**Pass**: `{"valid": true, ...}`
**Fail message**: `<file>` has invalid or missing YAML frontmatter — the agent cannot be discovered or configured.
**Action**: Add valid frontmatter. For Claude Code agents, include at least `name`. For Copilot agents (.agent.md), include `name` and `description`.

---

## A-02 — Description is specific [critical]

**Check**: The agent has a description that clearly defines its purpose. The description must not be a generic placeholder.
**Heuristic**: Flag if description matches vague patterns: "helpful assistant", "general purpose", "does everything", "assists with tasks", or is empty.
**Pass**: Description is present, non-empty, and not a generic placeholder.
**Fail message**: `<file>` has a vague or missing description — the agent's purpose is unclear, leading to misuse or under-use.
**Action**: Write a specific description that defines the agent's scope, expertise, and when to use it.

---

## A-03 — Tool restrictions defined [warning]

**Check**: The agent explicitly restricts which tools it can use, via `tools`, `allowedTools`, or `disallowedTools` fields in frontmatter, or equivalent constraints in the body.
**Heuristic**: Search frontmatter for `tools`, `allowedTools`, `disallowedTools`. If not in frontmatter, search body for sections about tool access, permissions, or restrictions.
**Pass**: At least one tool restriction mechanism found.
**Fail message**: `<file>` has no tool restrictions — the agent can use any tool, which may be broader than its purpose requires.
**Action**: Add explicit tool restrictions. Use `allowedTools` for a whitelist or `disallowedTools` for a blacklist.

---

## A-04 — Read-only agents cannot write [warning]

**Check**: If an agent's name or description suggests it is read-only (reviewer, analyzer, auditor, reporter, checker, linter), it should not have Write or Edit in its allowed tools.
**Heuristic**: If the agent name or description matches read-only patterns ("review", "analyze", "audit", "report", "check", "lint", "inspect"), check that `Write` and `Edit` are not in allowed tools. If `disallowedTools` is used, check that `Write` and `Edit` are listed.
**Pass**: Agent is not read-only, OR read-only agent excludes Write/Edit.
**Fail message**: `<file>` appears to be a read-only agent but has Write/Edit access — this violates the principle of least privilege.
**Action**: Add `Write` and `Edit` to `disallowedTools`, or remove them from `allowedTools`.

---

## A-05 — Boundaries defined [warning]

**Check**: The agent defines what it should NOT do, via a "never do", "do not", "boundaries", "restrictions", or "limitations" section.
**Heuristic**: Search body headings and content for: "never", "do not", "don't", "must not", "boundaries", "restrictions", "limitations", "out of scope", "forbidden".
**Pass**: At least one boundary statement found.
**Fail message**: `<file>` has no explicit boundaries — the agent may take actions outside its intended scope.
**Action**: Add a boundaries section defining what the agent must never do.

---

## A-07 — Feature-specific persona [info]

**Check**: The agent has a specific persona tied to a feature or domain, rather than being a generic assistant.
**Heuristic**: Flag if the agent name is generic ("assistant", "helper", "bot", "agent") without a qualifying domain word. Names like "code-reviewer", "db-migration-agent", "test-writer" are specific.
**Pass**: Agent name or description indicates a specific domain or feature.
**Fail message**: `<file>` has a generic persona — feature-specific agents produce better results than generic ones because they have clearer scope and expertise.
**Action**: Narrow the agent's focus to a specific feature or domain.
