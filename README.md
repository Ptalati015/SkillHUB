# SkillHUB

One new custom Claude skill every week, free to use and change. Each skill is a small instruction file that teaches Claude how to handle a certain kind of task, so you get consistent results without rewriting your prompt every time.

New skills are posted on LinkedIn: [Preet Talati on LinkedIn](https://www.linkedin.com/in/preet-talati)

## Skills

| Week | Skill | What it does | Post |
|---|---|---|---|
| 1 | [follow-up-questions](skills/follow-up-questions/) | Asks 2 to 4 quick multiple-choice questions before any task, so Claude stops guessing what you meant | [POST LINK] |

## Install one skill

Every skill folder has its own README with full setup steps. The short version:

**Claude.ai:** download the skill's ZIP from [dist/](dist/), then go to **Customize > Skills**, click **+**, then **Create skill**, then **Upload a skill**. Code execution must be on (**Settings > Capabilities > Create and edit files**).

**Claude Code:** copy just the one skill folder, no full clone needed:

```bash
npx degit Ptalati015/SkillHUB/skills/<skill-name> ~/.claude/skills/<skill-name>
```

## Repo layout

```
SkillHUB/
├── README.md                  this index
├── LICENSE                    MIT
├── skills/
│   └── <skill-name>/
│       ├── SKILL.md           the skill itself (the only file Claude reads)
│       ├── README.md          what it does, why, before/after, install
│       └── examples/          longer before-and-after examples
├── dist/
│   └── <skill-name>.zip       ready to upload to Claude.ai
└── scripts/
    └── package.sh             rebuilds the ZIPs in dist/
```

## Adding a skill (for me, each week)

1. Make `skills/<skill-name>/` with `SKILL.md`, `README.md` and `examples/`.
2. The folder name must match the `name` in SKILL.md: lowercase letters, numbers and hyphens only, and it can't contain "claude" or "anthropic". Keep the `description` under 200 characters so Claude.ai accepts it.
3. Run `./scripts/package.sh` to build the ZIP.
4. Add a row to the table above and link the LinkedIn post once it's up.

## License

[MIT](LICENSE)
