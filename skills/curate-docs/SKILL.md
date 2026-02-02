---
name: curate-docs
description: Curate project documentation after completing a feature. Updates CLAUDE.md, creates/updates skills, and maintains docs/. Invoke after any significant work.
---

> **Optional:** Get auto-reminded to run this after 3+ commits on feature branches.
> [Set up the hook](https://github.com/evoleinik/curate-docs#optional-auto-reminder-hook)

# Curate Documentation

Run this after completing a feature to capture learnings for the next session.

## Step 1: Gather Context

First, understand what was done:

```bash
# Recent commits
git log --oneline -10

# Files changed in last few commits
git diff --stat HEAD~3

# Current CLAUDE.md
cat CLAUDE.md | head -100
```

## Step 2: Identify What to Capture

Ask yourself these questions about the work just completed:

### For CLAUDE.md (essential, every-session context)
- [ ] New commands that will be used frequently?
- [ ] New gotchas that caused confusion/wasted time?
- [ ] New key files that are central to the codebase?
- [ ] Changed merchants, models, or configuration?

### For Skills (on-demand workflows)
- [ ] New multi-step workflow discovered? (debugging, deployment, testing)
- [ ] Procedure that requires specific sequence of steps?
- [ ] Task that will be repeated but not every session?

### For docs/ (reference material)
- [ ] Architecture decisions that need explanation?
- [ ] System design that's not obvious from code?
- [ ] API contracts or data flows?
- [ ] Deep dives into subsystems?

## Step 3: Categorize Learnings

Use this decision tree:

```
Is this needed EVERY session?
  YES → CLAUDE.md (keep it short!)
  NO → Is this a repeatable workflow/procedure?
    YES → Create/update a skill in .claude/skills/
    NO → Is this reference material for deep understanding?
      YES → Add to docs/
      NO → Don't document (it's in the code or not worth capturing)
```

## Step 4: Update Documentation

### CLAUDE.md Rules
- Max ~100-150 lines (trim aggressively)
- Tables over prose
- Commands over explanations
- Gotchas = things that wasted time
- Point to skills/docs for details

### Skill Rules
- One skill per workflow
- Start with `---` frontmatter (name, description)
- Step-by-step with code blocks
- Include troubleshooting section

### docs/ Rules
- One file per topic
- Can be longer/detailed
- Include diagrams if helpful
- Link from CLAUDE.md or skills

## Step 5: Curate, Don't Append

**CRITICAL**: Don't just add - also remove and refactor:

- [ ] Remove outdated information (fixed bugs, old workarounds)
- [ ] Merge duplicates
- [ ] Move detailed content from CLAUDE.md → docs/
- [ ] Delete skills for one-time tasks
- [ ] Keep CLAUDE.md under 150 lines

## Step 6: Commit

```bash
git add CLAUDE.md .claude/skills/ docs/
git commit -m "docs: curate learnings from [feature name]"
git push
```

## Example Outputs

### CLAUDE.md Addition (2-3 lines max)
```markdown
## Gotchas
- **New gotcha** - Brief explanation of what went wrong
```

### New Skill
```markdown
---
name: new-workflow
description: When to use this workflow
---

# New Workflow

## Step 1: Do X
...
```

### New Doc
```markdown
# Subsystem Architecture

## Overview
How it works at a high level...

## Data Flow
1. User does X
2. System does Y
...
```

## Anti-Patterns

❌ Don't document things that are obvious from code
❌ Don't create skills for one-time tasks
❌ Don't add to CLAUDE.md if it's only needed occasionally
❌ Don't write prose when a table works
❌ Don't keep outdated information "just in case"
