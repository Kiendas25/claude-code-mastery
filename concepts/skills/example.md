# 🧩 Skills — Worked Example

A small, well-formed **`changelog-writer`** skill showing the structure and a good `description`.

## 1. Create the folder + file

```
~/.claude/skills/
  changelog-writer/
    SKILL.md
```

`SKILL.md`:

```markdown
---
name: changelog-writer
description: >
  Use when adding an entry to CHANGELOG.md, drafting release notes, or
  summarizing recent commits for a release. Triggers on "update the changelog",
  "release notes", or preparing a version bump.
---

# Changelog Writer

## Overview
Turn merged work into a clean, user-facing changelog entry that follows
[Keep a Changelog](https://keepachangelog.com) and semantic versioning.

## When to use
- Cutting a release or bumping a version
- A PR/feature just merged and needs a changelog line
- Converting raw `git log` into human-readable notes

## Workflow
1. Get the changes since the last tag:
   `git log $(git describe --tags --abbrev=0)..HEAD --oneline`
2. Group entries under: **Added · Changed · Fixed · Removed · Security**
3. Write each line for *users*, not commit-by-commit. Lead with the impact.
4. Put new entries under an `## [Unreleased]` heading at the top.

## Style
- Imperative, present tense: "Add dark mode" not "Added dark mode toggle PR #12"
- One line per change; link issues/PRs at the end of the line
- Omit internal noise (lint, formatting, version-bump commits)

## Example output
```
## [Unreleased]
### Added
- Dark mode toggle in settings (#142)
### Fixed
- Crash when importing empty CSV files (#150)
```
```

## 2. Why this is a good skill

| Choice | Reason |
|---|---|
| `description` starts with **"Use when…"** and lists triggers | Claude can reliably decide to load it |
| Description states **when**, not the steps | Avoids the trap where Claude follows the description and skips the body |
| Body has a clear workflow + style + one example | Enough to act, nothing bloated |
| Lives in `~/.claude/skills/` | Available across all your projects |

## 3. Use it

No slash command needed — just work naturally:

```
> Update the changelog for the work we just merged.
```

Claude matches the `description`, loads the skill, runs the `git log`, and drafts grouped, user-facing entries.

## 4. Verify

```
/skills            # confirm changelog-writer appears with its description
> draft release notes since the last tag
```

If it doesn't trigger, sharpen the `description` — add the exact phrases you'd use.

➡️ Back to [best practices](best-practices.md) · Authoring skills well is itself a skill: see the official [skill-creator](https://docs.claude.com/en/docs/claude-code/skills) docs.
