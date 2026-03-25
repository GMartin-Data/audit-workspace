# Project Conventions

## Stack

- Python 3.12+, FastAPI, SQLAlchemy 2.x
- Package manager: uv
- Database: PostgreSQL 15

## Commands

### Test
```bash
uv run pytest
```

### Build / Lint
```bash
uv run ruff check . && uv run ruff format --check .
```

### Run locally
```bash
uv run uvicorn app.main:app --reload
```

## Coding Standards

Use type hints on all function signatures because mypy runs in CI
and catches type errors before they reach production.

### Preferred patterns

```python
# Good: explicit return type, dependency injection
def get_user(user_id: int, db: Session = Depends(get_db)) -> User:
    return db.query(User).filter(User.id == user_id).first()
```

### Patterns to avoid

```python
# Bad: no type hints, global db access
def get_user(user_id):
    return db.query(User).filter(User.id == user_id).first()
```

## Architecture

Use the repository pattern for data access because it decouples
business logic from the database layer, making tests faster and
migrations safer.

```
app/
├── api/          # Route handlers
├── models/       # SQLAlchemy models
├── repositories/ # Data access layer
├── services/     # Business logic
└── schemas/      # Pydantic models
```

## Git

- Conventional commits (feat/fix/refactor/test/docs/chore)
- Rebase before merge to keep linear history
- PR required, at least one approval

## Do NOT

- Commit .env files or secrets
- Use `SELECT *` in production queries because it breaks when columns are added
- Skip type hints on public functions
