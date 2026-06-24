# Example Project — Project Memory

> Replace this with your project's real details. Keep it concise — it loads every session.

## What this is
A short, plain-English description of the project, its stack, and its purpose.

## Commands
- Install: `npm install`
- Run dev: `npm run dev`
- Test: `npm test`            ← always run before claiming a task is done
- Lint/format: `npm run lint`

## Conventions
- Source in `src/`, tests in `tests/` mirroring the source layout.
- New features REQUIRE a test (happy path + one error case).
- Prefer small, composable modules over large files.

## Architecture (5-line version)
Describe the request/data flow in a few lines, then point to deeper docs:
See @docs/architecture.md for details.

## Gotchas
- Never edit files in `dist/` or `src/generated/` — they're built artifacts.
- Secrets live in `.env` (gitignored) — never read or print them.
