# Agent Criteria — Copilot Only

Criteria that apply only when context is `copilot` or `dual`.

---

## A-06 — Handoffs between agents [info]

**Check**: If more than one Copilot agent (.agent.md) exists, they should define handoffs to each other for seamless task routing.
**Heuristic**: Count `.agent.md` files in `.github/agents/`. If more than one, check each for `handoff`, `delegate`, `route`, or `transfer` language in the body.
**Pass**: Only one agent exists, OR agents reference each other via handoff language.
**Fail message**: Multiple Copilot agents found but no handoff logic — users must manually switch agents instead of having them route tasks automatically.
**Action**: Add handoff instructions to each agent, describing when to delegate to sibling agents.

---

## A-09 — Org-level agents via .github-private [info]

**Check**: In enterprise context, shared agents should be distributed via the `.github-private` repository rather than duplicated across repos.
**Heuristic**: This is an advisory criterion. Flag if more than 3 agent files exist in `.github/agents/` — this suggests agents that might benefit from org-level sharing.
**Pass**: Fewer than 4 agents, OR this criterion is informational only.
**Fail message**: `<n>` Copilot agents found — in enterprise contexts, consider sharing common agents via the `.github-private` org repository to avoid duplication across repos.
**Action**: Move shared agents to the org's `.github-private` repository and reference them from individual repos.
