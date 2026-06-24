# 🔄 Workflows — Worked Example

A full **Explore → Plan → Implement → Verify** run for a real task: *"Add rate limiting to our API."* This combines plan mode, subagents, hooks, and a review agent.

## The run

### 1. Explore (read-only, in a subagent)

```
> Use a subagent to find where our HTTP routes and middleware are defined,
  and summarize how requests currently flow. Don't change anything.
```

A subagent reads the codebase and returns a short map — *your main context stays clean* and you didn't burn it on file dumps.

### 2. Plan (plan mode)

Enter plan mode (press **Shift+Tab** to cycle to "plan mode", or start with `--permission-mode plan`):

```
> Propose a plan to add token-bucket rate limiting to the API: where the
  middleware goes, config, and how we'll test it. No edits yet.
```

Claude researches and presents a plan. You review and approve it before a single file changes. (See [plan mode](../plan-mode/best-practices.md).)

### 3. Implement (TDD, small steps)

```
> Approved. First write a failing test for the rate limiter (429 after N
  requests). Then implement the middleware to make it pass.
```

Because a **PostToolUse hook** auto-formats and a **test command** is wired up, each edit stays clean and you can run the suite at will. (See [hooks](../hooks/example.md).)

### 4. Verify (gate "done")

```
> Run the test suite and show me the output.
> Use the code-reviewer agent to review the diff.
```

The [`code-reviewer` agent](../agents/example.md) checks the change read-only and returns a severity-grouped report. Only when tests pass **and** review is clean do you commit.

```
> Commit with a clear message. Do not push.
```

## Why this works

| Step | Primitive used | Payoff |
|---|---|---|
| Explore | Subagent | Findings without context bloat |
| Plan | Plan mode | Catch a wrong design *before* 30 edits |
| Implement | TDD + hooks | Correct-by-construction, auto-formatted |
| Verify | Review agent + tests | "Done" = tested **and** reviewed |

## Bonus: parallel fan-out

When tasks are truly independent, fan out — each in its own git worktree:

```
> We have 3 independent bugs (#101, #102, #103). Create a git worktree per
  bug and fix each in isolation, then summarize all three diffs.
```

Each fix gets an isolated working directory, so there's no cross-contamination — then you review and merge them one by one.

➡️ Back to [best practices](best-practices.md) · Walk it interactively in [Tutorial 03](../../tutorials/03-building-an-agentic-workflow.md).
