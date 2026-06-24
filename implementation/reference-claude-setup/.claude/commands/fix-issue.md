---
description: Fetch a GitHub issue, plan a fix, and implement it
argument-hint: [issue-number]
allowed-tools: Bash(gh issue view:*), Read, Grep, Glob, Edit, Write
model: sonnet
---

We are fixing GitHub issue #$1.

## Issue details
!`gh issue view $1`

## Your task
1. Summarize the issue in one sentence and restate the expected behavior.
2. Locate the relevant code (use Grep/Glob) and explain the root cause.
3. Implement the fix with the smallest reasonable change.
4. Add or update a test that would fail without your fix.
5. Report what you changed and how to verify it.

Do not commit or push — leave that to me.
