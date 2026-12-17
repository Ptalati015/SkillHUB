# SkillHUB

One new custom Claude skill every week, free to use and change. Each skill is a small instruction file that teaches Claude how to handle a certain kind of task, so you get consistent results without rewriting your prompt every time.

New skills are posted on LinkedIn: [Preet Talati on LinkedIn](https://www.linkedin.com/in/preet-talati)

## Skills

| Week | Skill | What it does | Post |
|---|---|---|---|
| 1 | [follow-up-questions](skills/follow-up-questions/) | Asks 2 to 4 quick multiple-choice questions before any task, so Claude stops guessing what you meant | [Week 1 post](https://lnkd.in/p/g5Yc4mih) |
| 2 | [spec-driven-dev](skills/spec-driven-dev/) | Writes a short spec and gets your OK before building, then checks the work against it | [Week 2 post](https://lnkd.in/p/givZeDvA) |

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

## Collab

Have an idea for a skill or want to build one together? DM me on [LinkedIn](https://www.linkedin.com/in/preet-talati).

## License

[MIT](LICENSE)
