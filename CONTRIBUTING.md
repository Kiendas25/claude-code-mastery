# Contributing to Claude Code Mastery

Thanks for helping build the go-to resource for mastering Claude Code! Contributions of every size are welcome — fixing a typo, sharpening a best practice, adding an example, or proposing a whole new concept page.

## ⚠️ First: replace the placeholders

This repo ships with `your-username` placeholders in badge and link URLs (in [`README.md`](README.md)). After you fork or create the GitHub repo, do a find-and-replace of `your-username/claude-code-mastery` with your actual `owner/repo`. The dynamic badges (stars, last commit) only render once the repo exists on GitHub.

## Repo structure

```
claude-code-mastery/
├── SKILL.md            # Skill entry point — keep it LEAN (index + pointers)
├── README.md           # Human landing page — badges + master table
├── concepts/<name>/    # One folder per concept:
│   ├── best-practices.md   #   principles, do/don't, pitfalls
│   └── example.md          #   one concrete, copy-pasteable example
├── tutorials/          # Numbered, start-to-finish walkthroughs
├── videos/             # Curated index of talks/videos (links only)
└── implementation/     # A full working .claude/ reference setup
```

**Where does my contribution go?**

| You want to… | Put it in… |
|---|---|
| Improve guidance on an existing concept | `concepts/<name>/best-practices.md` |
| Add/replace the worked example | `concepts/<name>/example.md` |
| Write a guided, multi-step lesson | `tutorials/NN-title.md` (+ link from `tutorials/`) |
| Share a great talk or video | `videos/README.md` |
| Add a reusable config/snippet | `implementation/` |
| Add a brand-new concept | New `concepts/<name>/` folder **+** a row in the README table **+** a row in `SKILL.md` |

## Style guide

- **Be accurate.** Verify against the [official docs](https://docs.claude.com/en/docs/claude-code) before documenting behavior. When in doubt, link the doc.
- **Best-practices files**: lead with the principle, then a `Do / Don't` table, then pitfalls. Keep it skimmable.
- **Example files**: *one* excellent, complete, copy-pasteable example beats five fragments. Show the real file contents and explain *why*.
- **Show, don't just tell.** Prefer real config blocks, file trees, and commands over prose.
- **Keep `SKILL.md` lean.** It's an index. Deep content lives in `concepts/`. If you add a concept, add a single table row — don't paste the whole guide into `SKILL.md`.
- **Voice**: practical, friendly, no hype. Assume a smart reader who is new to the *feature*, not to engineering.

## Verifying links (especially videos)

We do **not** publish guessed or unverified deep URLs. For the `videos/` index:

- Prefer stable destinations (official channels, docs, conference playlists).
- If you add a specific video, confirm the link resolves and mark the source/date.
- Anything unconfirmed should be labeled `⚠️ verify link` so a maintainer can check it.

## Pull request process

1. Fork and create a branch: `git checkout -b add-<thing>`.
2. Make your change following the structure and style above.
3. If you added a concept, update **both** the README table and `SKILL.md`.
4. Open a PR with a clear description of what and why. Screenshots welcome for README/visual changes.

## Code of conduct

Be kind, be constructive, assume good faith. We're all here to get better at this.
