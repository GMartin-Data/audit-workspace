# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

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
