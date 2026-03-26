---
applyTo: "**/*.py"
---

- Use type hints on all function signatures and return types
- Import order: stdlib, third-party, local (enforced by ruff isort)
- Use pathlib.Path instead of os.path for file operations
- Prefer f-strings over .format() for string interpolation
- Use `from __future__ import annotations` for forward references
