# Instruction Criteria — Common

Criteria that apply regardless of context (cc, copilot, or dual).

---

## I-01 — Instruction file exists [critical]

**Check**: At least one instruction file exists in the workspace.
**Files**: CLAUDE.md, .github/copilot-instructions.md, AGENTS.md
**Pass**: At least one file exists and is non-empty.
**Fail message**: No instruction file found — the AI agent has no project-specific guidance.
**Action**: Create a CLAUDE.md (Claude Code) or .github/copilot-instructions.md (Copilot) with project conventions, test commands, and coding standards.

---

## I-02 — Instruction file size [warning]

**Check**: Each instruction file is under 200 lines.
**Tool**: `scripts/count-lines.sh <file>`
**Threshold**: 200 lines per file.
**Pass**: All instruction files are ≤ 200 lines.
**Fail message**: `<file>` has `<n>` lines (recommended max: 200).
**Action**: Split large files into modular rule files (.claude/rules/ for CC, .github/instructions/ for Copilot).

---

## I-03 — Test command present [critical]

**Check**: At least one instruction file contains an executable test command.
**Patterns** (case-insensitive search):
- `npm test`, `yarn test`, `pnpm test`, `npx vitest`, `npx jest`
- `pytest`, `uv run pytest`, `python -m pytest`
- `go test`, `cargo test`, `make test`
- `./gradlew test`, `mvn test`, `dotnet test`
- `rspec`, `bundle exec rspec`
- `php artisan test`, `mix test`
**Pass**: At least one pattern matches in any instruction file.
**Fail message**: No test command found in instruction files — the agent cannot verify its changes.
**Action**: Add a test command section (e.g., `## Test` followed by the command).

---

## I-04 — Build command present [warning]

**Check**: At least one instruction file contains a build or lint command.
**Patterns** (case-insensitive search):
- `npm run build`, `yarn build`, `pnpm build`
- `make`, `cmake`, `cargo build`, `go build`
- `docker build`, `docker compose`
- `./gradlew build`, `mvn package`, `dotnet build`
- `ruff check`, `eslint`, `flake8`, `pylint`, `rubocop`
**Pass**: At least one pattern matches.
**Fail message**: No build or lint command found — the agent may produce code that doesn't compile or pass linting.
**Action**: Add a build/lint command section to an instruction file.

---

## I-05 — No contradictions between files [warning]

**Check**: Instruction files do not contain conflicting directives.
**Heuristic**: Compare key directives across files. Look for contradictions such as:
- Tabs vs spaces
- Semicolons required vs forbidden
- Single quotes vs double quotes
- Conflicting naming conventions (camelCase vs snake_case for the same language)
**Pass**: No obvious contradictions found.
**Fail message**: Contradiction detected — `<file_a>` says `<directive_a>` while `<file_b>` says `<directive_b>`.
**Action**: Align the conflicting directives or scope them to different directories/languages.

---

## I-06 — Rationale included [info]

**Check**: Instruction files explain the reasoning behind rules.
**Patterns** (look for at least one occurrence across all files):
- `because`, `parce que`, `afin de`, `pour que`
- `so that`, `in order to`, `the reason`, `this ensures`, `this prevents`
**Pass**: At least one rationale pattern found.
**Fail message**: No rationale found — instructions say *what* but not *why*, which makes the agent more likely to ignore or misapply rules.
**Action**: Add brief explanations (e.g., "Use snake_case because the existing codebase follows this convention").

---

## I-07 — Code examples present [info]

**Check**: Instruction files contain code examples showing preferred or avoided patterns.
**Heuristic**: Look for:
- Fenced code blocks (triple backticks)
- Keywords near code: "preferred", "avoid", "do", "don't", "good", "bad", "example"
**Pass**: At least one fenced code block found in any instruction file.
**Fail message**: No code examples found — concrete examples are more effective than abstract rules for guiding agent behavior.
**Action**: Add preferred/avoid code examples for key conventions.

---

## I-08 — No vague directives [warning]

**Check**: Instruction files do not contain vague, unactionable directives.
**Forbidden patterns** (case-insensitive, match as standalone phrases):
- "be helpful", "be concise", "be smart", "be efficient"
- "write good code", "write clean code"
- "follow best practices", "use common sense"
**Pass**: None of the forbidden patterns found.
**Fail message**: Vague directive found in `<file>`: "`<phrase>`" — this adds no value because the agent already defaults to this behavior.
**Action**: Replace with specific, measurable directives (e.g., replace "write clean code" with "functions must be under 30 lines, with a single responsibility").
