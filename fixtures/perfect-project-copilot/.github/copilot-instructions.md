# Project Conventions

## Stack
- Python 3.12+, Django 5.x, PostgreSQL 15
- Package manager: pip + pip-compile

## Commands

### Test
```bash
python manage.py test
```

### Lint
```bash
ruff check . && ruff format --check .
```

## Coding Standards

Use type hints on all function signatures because the team uses
mypy in CI to catch type errors before they reach production.

### Preferred
```python
def get_order(order_id: int) -> Order:
    return Order.objects.get(pk=order_id)
```

### Avoid
```python
def get_order(order_id):
    return Order.objects.get(pk=order_id)
```

## Architecture

Use Django's MVT pattern. Keep views thin — business logic goes
in services/ because it makes testing easier and avoids fat views.

## Do NOT
- Commit .env files or secrets
- Use raw SQL when the ORM can do the job
- Skip migrations in pull requests
