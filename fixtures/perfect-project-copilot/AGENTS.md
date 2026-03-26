# Agents

This project uses GitHub Copilot coding agent for automated tasks.

## Setup

1. Clone the repository
2. Run `pip install -r requirements.txt`
3. Run `python manage.py migrate`
4. Run `python manage.py test` to verify setup

## Project Structure

```
project/
├── apps/           # Django applications
├── services/       # Business logic layer
├── tests/          # Test suite
└── manage.py       # Django management
```

## Conventions

- Follow PEP 8 and the project's ruff configuration
- Write tests for all new functionality
- Use Django's ORM — avoid raw SQL
- Keep views thin, logic in services/
