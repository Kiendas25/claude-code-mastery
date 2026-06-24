# 🔄 Workflows — Best Practices

> The primitives (agents, commands, skills, hooks) are Lego bricks. **Workflows** are how you assemble them into a reliable way of shipping work. This is where Claude Code goes from "autocomplete" to "agentic engineering."

## The default loop: Explore → Plan → Implement → Verify

The single most reliable pattern:

1. **Explore** — let Claude read the relevant code first (often via a [subagent](../agents/best-practices.md) so your main context stays clean). *Don't* let it start editing yet.
2. **Plan** — switch to [plan mode](../plan-mode/best-practices.md) and agree on the approach before any change.
3. **Implement** — make the change in small, reviewable steps.
4. **Verify** — run tests/build; a [hook](../hooks/best-practices.md) or [review agent](../agents/example.md) gates "done."

> "Done" means *tested and checked*, not *asserted*. Make verification a structural gate, not a vibe.

## A pattern for every situation

| Situation | Pattern |
|---|---|
| Risky or large change | **Plan-first** — plan mode, approve, then implement |
| New feature / bugfix | **TDD loop** — write a failing test → implement → green → refactor |
| Several independent tasks | **Parallel subagents** — fan out, then aggregate |
| Quality gate before merge | **Builder + reviewer** — one agent builds, a read-only agent reviews |
| Parallel feature branches | **Git worktrees** — isolated working dirs, no stash churn |
| UI work | **Screenshot → iterate** — give Claude the rendered result to refine against |

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Keep context **clean** — `/clear` between unrelated tasks | Let one session accumulate five tasks of cruft |
| Push exploration into **subagents** | Pollute the main thread with giant file dumps |
| **Plan before** big/irreversible changes | Let Claude free-edit a large refactor unplanned |
| Parallelize only **independent** work | Run agents in parallel on shared state |
| Commit in **small, verified steps** | Batch a huge change into one unreviewed commit |
| Make tests/build the **gate** | Trust "looks done" without running anything |

## Keeping context sharp

Context is a budget. Spend it well:
- `/clear` to reset between unrelated tasks.
- Delegate heavy reading to subagents (they return a summary, not the whole repo).
- Use [`CLAUDE.md`](../memory/best-practices.md) so you don't re-explain the project every session.
- Use [plan mode](../plan-mode/best-practices.md) to think before spending context on edits.

## Parallelism, safely

Fan out **only** when tasks don't share state. Two agents editing the same files race. For parallel *feature* work, give each its own **git worktree** so they have isolated working directories.

## Common pitfalls

- **Skipping verification** — the most expensive habit. Always run the check.
- **Parallelizing dependent work** — leads to conflicts and corruption.
- **Context bloat** — a 200-message session makes Claude worse. Reset.
- **No plan for big changes** — you discover the design was wrong after 30 edits.

➡️ See the [worked example](example.md) for a full end-to-end run.
