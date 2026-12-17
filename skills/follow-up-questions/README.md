# follow-up-questions

**Week 1** · LinkedIn post: [Week 1 post](https://lnkd.in/p/g5Yc4mih)

Makes Claude ask you 2 to 4 quick multiple-choice questions before it starts any task, so it stops guessing what you meant.

## Why it helps

Most prompts leave out things you already know: who it's for, how long, what tone, what "done" looks like. Without this skill, Claude fills those gaps with guesses and you spend the next few messages correcting it. With it, you answer in a few seconds (something like `1a 2c 3b`) and the first result is much closer to what you wanted.

What it does:

- Asks only about the gaps that would change the result, and never about something you already said
- Gives every question options to pick from, with its recommended option first
- Adds one "have you thought about this?" question to widen the idea
- Skips the questions when you say "just do it", "go" or "no questions"
- Builds right away once you answer, without repeating your answers back

## Before and after

**Prompt:** "Write a LinkedIn post about my new side project."

**Before:** Claude writes a long, generic post with emojis and five hashtags in a tone you'd never use.

**After:** Claude asks first:

```
1. Goal: (a) get beta users (Recommended) (b) find a cofounder (c) just share it
2. Tone: (a) casual (b) professional (c) punchy
3. Length: (a) short, under 100 words (b) medium, around 200
4. Also want: (a) a one-line version for X (b) a comment with the link (c) nothing else
```

You reply `1a 2a 3a 4b`, and the first draft is close to done.

More examples: [examples/before-after.md](examples/before-after.md)

## Install

The skill is one file, [SKILL.md](SKILL.md). Pick where you use Claude.

### Claude.ai (web, desktop and mobile apps)

1. Turn on code execution: **Settings > Capabilities**, then enable **Create and edit files**. On Team and Enterprise plans, an owner enables skills for the organization.
2. Download [follow-up-questions.zip](../../dist/follow-up-questions.zip). It holds a `follow-up-questions` folder with `SKILL.md` inside, which is the layout Claude.ai expects.
3. Go to **Customize > Skills**, click **+**, then **Create skill**, then **Upload a skill**, and choose the ZIP.
4. Make sure the switch next to the skill is on.

Building your own ZIP? Zip the folder, not the file. The ZIP's root must be the `follow-up-questions` folder, and the folder name must match the `name` in SKILL.md.

### Claude Code

Personal (works in every project on your machine):

```bash
npx degit Ptalati015/SkillHUB/skills/follow-up-questions ~/.claude/skills/follow-up-questions
```

One project only (commit it to share with your team):

```bash
npx degit Ptalati015/SkillHUB/skills/follow-up-questions .claude/skills/follow-up-questions
```

No Node? Create the folder `~/.claude/skills/follow-up-questions/` and save [SKILL.md](SKILL.md) in it.

Claude Code picks the skill up on its own when a request matches. You can also run it by hand by typing `/follow-up-questions`.

### Claude API

Custom skills also work in the API with the code execution tool. See Anthropic's guide: https://platform.claude.com/docs/en/build-with-claude/skills-guide

## Try it

Send Claude any request, for example "Plan a team offsite" or "Write a README for my repo." You should get a short numbered list of questions with lettered options before any work starts.

## Make it yours

- **Too many questions?** In SKILL.md, change "Every request" under **When to run** to something narrower, like "requests that ask for a draft, a plan or code."
- **Your own topics:** add a section under **Question banks** for the kind of work you do most, with the options you usually want.
- **Fewer questions:** change "2 to 4" to "1 to 2."

## License

MIT. Use it, change it, share it.
