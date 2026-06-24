# 🧩 Skills — Best Practices

> Packaged expertise Claude loads **on demand**. A skill is a folder with a `SKILL.md`; Claude reads the `description`, decides if it's relevant, and only then pulls in the full content.

Skills live in:
- **Personal:** `~/.claude/skills/<name>/SKILL.md`
- **Project:** `.claude/skills/<name>/SKILL.md`
- **Plugins:** bundled and shared via a plugin

```markdown
---
name: changelog-writer
description: Use when adding an entry to CHANGELOG.md or preparing release notes from recent commits
---

# Changelog Writer
## Overview
...
```

## The golden rule: the description IS the skill's discoverability

Claude decides whether to load a skill **from the `description` alone**. Get it right:

| ✅ Do | ❌ Don't |
|---|---|
| Start with **"Use when…"** and list concrete triggers | Write "A skill for changelogs" (no trigger) |
| Describe the *situation/symptoms* that should activate it | Describe internal mechanics |
| Write in **third person** | "I help you write changelogs" |
| Include keywords users would phrase | Use only abstract jargon |
| **Describe ONLY when to use it** | **Summarize the workflow/steps** |

> ⚠️ **Never summarize the workflow in the description.** If the description says *"…reviews twice: spec then quality,"* Claude may follow the description and skip reading the skill — doing the work *once*. Triggers only. The steps live in the body.

## Progressive disclosure (keep `SKILL.md` lean)

Claude loads `SKILL.md` first, then supporting files only when needed:

```
my-skill/
  SKILL.md          # overview + when-to-use + quick reference (LEAN)
  reference.md      # 100+ lines of detail, loaded on demand
  example.py        # a reusable script/template
```

- Inline the small stuff (principles, <50-line snippets).
- Move heavy reference (long API tables, big examples) into separate files and **link with relative paths** — never `@file` (that force-loads and burns context).

## Naming

Use **verb-first or gerund** names that say what you do:
- ✅ `condition-based-waiting`, `writing-skills`, `root-cause-tracing`
- ❌ `async-helpers`, `skill-stuff`, `utils`

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| One excellent example | Five mediocre, multi-language examples |
| Tables and quick-reference for scanning | Walls of prose |
| A "Common mistakes" section | Assume the reader won't hit edge cases |
| Keep frontmatter ≤ 1024 chars | Stuff the description with a manual |

## Skill vs. command vs. agent

- **Skill** = auto-loaded *knowledge/technique* (no explicit trigger needed).
- **Command** = a prompt *you* invoke with `/name`.
- **Agent** = a separate execution context for a delegated task.

## Common pitfalls

- **Vague description** → skill never loads. This is the #1 failure.
- **Bloated `SKILL.md`** → wastes context every time it loads. Push detail to supporting files.
- **`@`-links in SKILL.md** → force-load files immediately, defeating progressive disclosure.
- **Project conventions disguised as a skill** → put those in `CLAUDE.md` instead.

➡️ See the [worked example](example.md) · This very repo is a skill — see [`SKILL.md`](../../SKILL.md).
