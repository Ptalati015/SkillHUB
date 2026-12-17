# spec-driven-dev: before and after

## Example 1: a feature in a repo

**Prompt:** "Add dark mode to my app."

### Before (no skill)

Claude starts editing right away. It picks its own colors, changes a dozen files, misses the settings page and says it's done. A day later you notice the toggle forgets your choice on reload, and the fix touches the same files again.

### After (with the skill)

Claude reads the README and the theme files first, then asks once:

```
1. Default: (a) follow the system setting (Recommended) (b) always light (c) always dark
2. Where's the toggle: (a) Settings page (b) header (c) both
3. Branch and PR: (a) new branch, PR when done (b) new branch, no PR
```

You reply `1a 2a 3a`. Claude writes `specs/2026-12-17-dark-mode.md`:

```
R1. A toggle in Settings switches light / dark
R2. Default follows the system setting
R3. The choice survives a reload
R4. All pages use the existing color tokens, no new hard-coded colors
Assumed: no change to the logo (correct me if wrong)
Out of scope: email templates
Verify: run the test suite; screenshots of 3 pages in both modes at desktop and mobile width
```

You add "the logo needs a light version too" and say go. Claude updates the spec first, builds on a branch, and reports R1 to R5 as verified, with the screenshots.

## Example 2: no code

**Prompt:** "Update the About section of my site with my new resume." (resume attached)

### Before (no skill)

Claude rewrites the section in one go. It adds a number that isn't in the resume, and keeps a job date from the old site that the resume has changed.

### After (with the skill)

Claude compares the resume with the current page and lists what it found in the spec:

```
R1. About names the current role and the last two roles, with dates from the resume
R2. No numbers that aren't in the resume
Conflict: the site says one start date for your last job, the resume says another. Which is right?
TODO: a one-line summary of what you want to do next (not in the resume)
```

You answer the conflict and fill the TODO in one message. The rewrite uses only facts you gave it.
