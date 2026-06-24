# 🗺️ Plan Mode — Worked Example

Using plan mode to safely scope a **multi-file refactor**: *"Extract our auth logic into a reusable module."*

## 1. Enter plan mode

Press **Shift+Tab** until the input shows **plan mode** (or launch with `claude --permission-mode plan`).

## 2. Ask for exploration + a plan

```
> We want to extract all authentication logic into a single `auth/` module.
  Explore how auth is currently spread across the codebase, then propose a
  plan with trade-offs. Don't change anything yet.
```

Claude reads the relevant files (read-only) and comes back with something like:

```
## Goal
Consolidate auth (currently in 6 files) into a cohesive `src/auth/` module.

## Affected areas
- src/middleware/authCheck.js     (move → src/auth/middleware.js)
- src/utils/jwt.js                (move → src/auth/jwt.js)
- src/routes/login.js             (import from new module)
- 3 call sites importing the above

## Steps
1. Create src/auth/ with jwt.js, middleware.js, index.js (barrel export).
2. Move logic; keep function signatures identical.
3. Update the 3 import sites.
4. Run the test suite; add a test for the barrel export.

## Verification
`npm test` must stay green; no behavior change expected.

## Risks / open questions
- jwt.js has a circular import with config.js — break it during the move?
```

## 3. Iterate on the plan (still no edits)

```
> Good. Yes, break the circular import. Also keep backward-compatible
  re-exports from the old paths for one release. Update the plan.
```

You're shaping the **design** while it's still cheap to change — nothing has been written.

## 4. Approve → implement

Approve the plan. Claude exits plan mode and executes exactly what you agreed, step by step. Because verification was baked into the plan, it runs `npm test` as part of finishing.

## 5. Make it your default for big work

`.claude/settings.json`
```json
{ "permissions": { "defaultMode": "plan" } }
```

Now risky work starts in plan mode automatically; you opt into edits by approving.

## Why this beat "just do it"

The circular-import risk surfaced **in the plan**, not after 20 edits. Five minutes of planning saved an afternoon of untangling.

➡️ Back to [best practices](best-practices.md) · Plan mode is step 2 of the [default workflow](../workflows/best-practices.md).
