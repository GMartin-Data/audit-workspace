# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [sprint-2] — 2026-03-26

### Added
- 5 reference files: common skills (S-01–S-10), common agents (A-01–A-07), CC skills (S-11), CC agents (A-08, A-10), Copilot agents (A-06, A-09)
- check-yaml-frontmatter.sh script for validating YAML frontmatter with required fields
- list-workspace-files.sh extended with skills and agents inventory
- SKILL.md updated to cover instructions, skills, and agents
- 4 new fixtures: perfect-project-copilot, skill-no-description, agent-no-boundaries, agent-readonly-with-write
- perfect-project-cc enriched with a skill including evals/
- 4 evals (ids 15–18): skill-no-description, agent-no-boundaries, skill-with-evals, agent-readonly-with-write

### Validated
- Tested on code_assistant (cc, has coach-pedagogique skill) — criteria S-05, S-06, S-08, S-10 correctly applied
- No regression on instruction criteria (Sprint 1)

### Known limitations
- skill-creator benchmark not run (requires API key)
- S-03 threshold set to 1024 chars (Claude Code hard limit) — the PRD suggested 200 chars which was too restrictive

## [sprint-1] — 2026-03-26

### Added
- SKILL.md with context detection and instruction audit (13 criteria, 106 lines)
- 3 POSIX scripts: detect-context.sh, list-workspace-files.sh, count-lines.sh
- 4 reference files: common (I-01–I-08), cc (I-10, I-13), copilot (I-11, I-12), dual (I-09)
- 3 test fixtures: empty-project, oversized-instructions (313 lines), perfect-project-cc
- 14 evals in evals.json: 4 trigger positive, 4 trigger negative, 4 quality, 2 negative
- trigger-eval-set.json for run_eval.py compatibility

### Fixed
- YAML multiline `>` in frontmatter breaks Claude Code skill discovery — switched to single-line quoted description
- .gitignore scoped to root `/.claude/` only, with exception for fixtures

### Known limitations
- I-03 test command patterns do not include framework-specific commands (dbt build, nx test, etc.) — to address in a future sprint
- `claude -p` requires `--add-dir <skill-path>` to grant read access to skill files outside the workspace
- run_eval.py trigger detection tests the `.claude/commands/` mechanism, not the real skill loading — not representative for skills in `.claude/skills/`
