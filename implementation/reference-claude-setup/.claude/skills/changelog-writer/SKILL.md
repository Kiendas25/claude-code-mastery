---
name: changelog-writer
description: >
  Use when adding an entry to CHANGELOG.md, drafting release notes, or
  summarizing recent commits for a release. Triggers on "update the changelog",
  "release notes", or preparing a version bump.
---

# Changelog Writer

## Overview
Turn merged work into a clean, user-facing changelog entry following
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
