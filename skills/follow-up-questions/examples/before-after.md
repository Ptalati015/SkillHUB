# follow-up-questions: before and after

## Example 1: a LinkedIn post

**Prompt:** "Write a LinkedIn post about my new side project."

### Before (no skill)

Claude writes right away. You get a 300-word post with a big opening line, a stack of emojis, five hashtags, and a tone you'd never use. The next three messages go to fixing it.

### After (with the skill)

Claude asks first:

```
1. Goal: (a) get beta users (Recommended) (b) find a cofounder (c) just share it
2. Tone: (a) casual (b) professional (c) punchy
3. Length: (a) short, under 100 words (b) medium, around 200
4. Also want: (a) a one-line version for X (b) a comment with the link (c) nothing else
```

You reply: `1a 2a 3a 4b`

The first draft is short, casual, asks for beta users, and comes with a ready comment for the link.

## Example 2: a code question

**Prompt:** "Add search to my app."

### Before (no skill)

Claude picks a search library you don't use, adds a new dependency, and rewrites a component you didn't want touched.

### After (with the skill)

Claude asks first:

```
1. Search what: (a) one list on the page (b) a database table (c) the whole site
2. Type: (a) simple text match (Recommended) (b) fuzzy match (c) full-text search
3. Dependencies: (a) none, plain code (b) a small library is fine
4. Also want: (a) filters (b) highlight matches (c) recent searches
```

You reply: `1b 2a 3a 4b`

Claude adds a plain text match against the table, with highlighted matches, and no new packages.
