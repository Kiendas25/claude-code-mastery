# 🗺️ Plan Mode — Best Practices

> A **read-only** mode where Claude researches and proposes a plan **without touching anything**. You approve the approach *before* a single edit. It's the cheapest way to avoid expensive wrong turns.

## Entering plan mode

- **Interactive:** press **Shift+Tab** to cycle permission modes until you see *plan mode*.
- **At launch:** `claude --permission-mode plan`
- **As a default:** set `"defaultMode": "plan"` in `settings.json` (see [settings](../settings-permissions/best-practices.md)).

In plan mode Claude can read, search, and analyze — but **cannot edit files or run mutating commands**. When ready, it presents a plan and waits for your approval to proceed.

## Why use it

| Benefit | Why it matters |
|---|---|
| **Safety** | No surprise edits while you're still exploring |
| **Better designs** | Forcing a plan surfaces the wrong approach *before* 30 edits |
| **Control** | You approve scope and direction explicitly |
| **Cheaper** | Catching a design flaw in a plan beats unwinding it from code |

## When to use it

- ✅ Non-trivial or multi-file changes
- ✅ Unfamiliar codebases (let Claude map it first)
- ✅ Risky/irreversible work (migrations, refactors, deletions)
- ✅ When you want to review the approach before committing time
- ❌ A trivial one-line fix (the overhead isn't worth it)

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Let it **explore first**, then plan | Demand a plan with zero context |
| **Iterate** on the plan before approving | Rubber-stamp a vague plan |
| Ask for **alternatives + trade-offs** | Accept the first idea blindly |
| Use it as the **default for big work** | Use it for `fix this typo` |
| Read the plan **completely** | Approve, then act surprised |

## A good plan has

1. A one-line restatement of the goal.
2. The files/areas it will touch.
3. The steps, in order.
4. How it will be **verified** (tests/build).
5. Risks or open questions.

If the plan is missing the verification step, ask for it before approving.

## Tip: pair with subagents

For large tasks, have a [subagent](../agents/best-practices.md) do the heavy exploration and report back, then plan from that summary — keeping your main context lean. A dedicated planning agent is a common setup.

## Common pitfalls

- **Approving too fast** — the whole point is to review. Slow down here to save time later.
- **No verification in the plan** — "done" needs a check; require it up front.
- **Plan mode for everything** — match the ceremony to the risk.

➡️ See the [worked example](example.md).
