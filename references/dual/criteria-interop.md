# Interoperability Criteria — Dual Context

Criteria that detect gaps when only one tool is configured but the other could benefit from configuration too. Apply only when context is NOT already `dual`.

---

## I-09 — Recommend dual-target configuration [info]

**Check**: If one tool is configured but not the other, recommend adding the missing configuration.
**Logic**:
- Context is `cc` and `.github/copilot-instructions.md` is absent → suggest adding it.
- Context is `copilot` and `CLAUDE.md` is absent → suggest adding it.
- Context is `dual` → this criterion is automatically satisfied (skip).
- Context is `none` → not applicable (I-01 already covers this).
**Pass**: Context is `dual` or `none`.
**Fail message**: You have `<present-tool>` configured but not `<missing-tool>`. Consider adding `<missing-file>` to support both Claude Code and Copilot users.
**Action**: Create the missing instruction file. Many conventions (test commands, coding standards, architecture decisions) are shared — start by adapting the existing file.
