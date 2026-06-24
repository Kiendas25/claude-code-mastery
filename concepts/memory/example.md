# 🧠 Memory & CLAUDE.md — Worked Example

A lean, high-signal **project `CLAUDE.md`** plus a **personal** one — and the quick ways to maintain them.

## 1. Project memory — `./CLAUDE.md` (commit this)

```markdown
# Acme API — Project Memory

## What this is
A FastAPI service that powers the Acme mobile app. Postgres + SQLAlchemy.

## Commands
- Install: `uv sync`
- Run dev: `make dev`  (http://localhost:8000)
- Test: `pytest -q`            ← always run before claiming done
- Lint/format: `ruff check . && ruff format .`

## Conventions
- Routes live in `app/routers/`, one file per resource.
- Pydantic models in `app/schemas/`; DB models in `app/models/`.
- Prefer dependency injection over module-level globals.
- New endpoints REQUIRE a test in `tests/` covering the happy path + one error.

## Architecture (the 5-line version)
Request → router → service layer (`app/services/`) → repository → DB.
Business logic goes in services, never in routers. See @docs/architecture.md.

## Gotchas
- `app/legacy/` is frozen — do not modify, we're deleting it in Q3.
- Migrations are manual: `alembic revision --autogenerate` then review by hand.
- Never edit `app/generated/` — it's regenerated from the OpenAPI spec.
```

Why it's good: it's all **non-obvious** operational knowledge, it tells Claude *how to verify*, it points to deeper docs via `@import` instead of duplicating them, and it fits on one screen.

## 2. Personal memory — `~/.claude/CLAUDE.md`

```markdown
# Personal preferences
- Explain your plan briefly before large multi-file changes.
- Prefer small, focused commits; never push unless I ask.
- When you finish, show me the exact command you ran to verify.
```

These apply to **every** project and stay out of the team's repo.

## 3. Maintain it fast

```
/init                         # draft a CLAUDE.md from the current repo
# always run pytest -q before saying a task is done   ← '#' appends this as a memory
/memory                       # open memory files to edit/prune
```

## 4. Verify

After editing, start a fresh task and confirm Claude follows it:

```
> add a DELETE endpoint for widgets
```

It should put the route in `app/routers/`, add a test, and run `pytest -q` — because the memory told it to.

➡️ Back to [best practices](best-practices.md) · Pair memory with [settings & permissions](../settings-permissions/best-practices.md).
