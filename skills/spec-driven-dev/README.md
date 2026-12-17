# spec-driven-dev

**Week 2** · LinkedIn post: [Week 2 post](https://lnkd.in/p/givZeDvA)

Makes Claude write a short spec and get your OK before it builds anything bigger than a one-line fix, then check its work against that spec.

## Why it helps

On a multi-step change, Claude usually starts coding right away. Then a detail you forgot to mention shows up, and both the plan and the code get redone. Or it finishes, says "done", and you find the gap a day later. With this skill, Claude collects what it needs in one round, writes it down as a spec you can fix in a minute, and only then builds. At the end it reports each requirement as checked, with how it checked it.

What it does:

- Reads what's already there (README, CLAUDE.md, your files) before asking anything
- Asks for everything it's missing in one message, not a drip of questions
- Offers 3 to 6 directions first when you only have a loose idea
- Writes a short spec: requirements you can test, decisions, assumptions, what's out of scope
- Marks unknown facts as `[TODO]` instead of making them up
- Builds on a branch, runs your repo's own checks, and reports each requirement as pass or fail
- Never merges before you've approved the result

## Before and after

**Prompt:** "Add dark mode to my app."

**Before:** Claude edits a dozen files, picks its own colors, skips the settings page, and says it's done. Later you find that the toggle forgets your choice on reload.

**After:** Claude reads the repo, asks one short round of questions, then shows a spec like this:

```
R1. A toggle in Settings switches light / dark
R2. Default follows the system setting
R3. The choice survives a reload
R4. All pages use the existing color tokens, no new hard-coded colors
Assumed: no change to the logo (correct me if wrong)
Out of scope: email templates
```

You change one line, say go, and get a branch plus a report: R1 to R4 each marked as verified, with how.

More examples, including one with no code: [examples/before-after.md](examples/before-after.md)

## Install

The skill is one file, [SKILL.md](SKILL.md). It works best in Claude Code, where it can write the spec to your repo and build on a branch. In Claude.ai it keeps the spec in the chat.

### Claude.ai (web, desktop and mobile apps)

1. Turn on code execution: **Settings > Capabilities**, then enable **Create and edit files**. On Team and Enterprise plans, an owner enables skills for the organization.
2. Download [spec-driven-dev.zip](../../dist/spec-driven-dev.zip). It holds a `spec-driven-dev` folder with `SKILL.md` inside, which is the layout Claude.ai expects.
3. Go to **Customize > Skills**, click **+**, then **Create skill**, then **Upload a skill**, and choose the ZIP.
4. Make sure the switch next to the skill is on.

Building your own ZIP? Zip the folder, not the file. The ZIP's root must be the `spec-driven-dev` folder, and the folder name must match the `name` in SKILL.md.

### Claude Code

Personal (works in every project on your machine):

```bash
npx degit Ptalati015/SkillHUB/skills/spec-driven-dev ~/.claude/skills/spec-driven-dev
```

One project only (commit it to share with your team):

```bash
npx degit Ptalati015/SkillHUB/skills/spec-driven-dev .claude/skills/spec-driven-dev
```

No Node? Create the folder `~/.claude/skills/spec-driven-dev/` and save [SKILL.md](SKILL.md) in it.

Claude Code picks the skill up on its own when a change touches several files or needs your decisions. You can also run it by hand by typing `/spec-driven-dev`.

### Claude API

Custom skills also work in the API with the code execution tool. See Anthropic's guide: https://platform.claude.com/docs/en/build-with-claude/skills-guide

## Try it

In a repo, type `/spec-driven-dev` followed by a change you've been putting off, for example "add CSV export to the reports page." You should get one round of questions, then a short spec in `specs/`, and no code until you approve it.

## Make it yours

- **Spec location:** change `specs/<yyyy-mm-dd>-<short-slug>.md` in Phase 3 to wherever your team keeps design docs.
- **Your checks:** in Phase 6, name your own test, lint or screenshot commands so Claude always runs them.
- **Not a web project?** Remove the Lighthouse and screenshot lines in Phase 6.
- **PR rule:** put "open a PR when done" or "merge after I approve" in your CLAUDE.md, and the skill follows it.

## License

MIT. Use it, change it, share it.
