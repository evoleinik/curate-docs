# curate-docs

Curate project documentation after completing a feature. Captures tacit knowledge that isn't in the code.

## Install

```bash
npx skills add evoleinik/curate-docs
```

## What It Does

After you finish feature work, run `/curate-docs` to:

1. **Identify what to capture** - gotchas, workflows, architecture decisions
2. **Categorize it** - CLAUDE.md vs skills vs docs/
3. **Curate, don't append** - remove outdated, merge duplicates
4. **Commit** - structured documentation update

## The Problem It Solves

Code alone isn't enough. Tacit knowledge includes:
- How to run things (commands, env setup)
- What goes wrong (gotchas that wasted time)
- Why things are the way they are (architecture decisions)
- How to debug (tracing, logging queries)

This skill captures that knowledge in the right place:

| Location | Purpose | Loaded |
|----------|---------|--------|
| `CLAUDE.md` | Essential, every-session | Automatically |
| `.claude/skills/` | On-demand workflows | When invoked |
| `docs/` | Deep reference | When read |

## Optional: Auto-Reminder Hook

Get reminded to run `/curate-docs` after commits on any branch.

### 1. Copy the hook script

```bash
mkdir -p ~/.claude/hooks
curl -o ~/.claude/hooks/post-commit-curate.sh \
  https://raw.githubusercontent.com/evoleinik/curate-docs/main/hooks/post-commit-curate.sh
chmod +x ~/.claude/hooks/post-commit-curate.sh
```

### 2. Add to settings.json

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Bash",
      "hooks": [{
        "type": "command",
        "command": "bash ~/.claude/hooks/post-commit-curate.sh"
      }]
    }]
  }
}
```

### How the hook works

- Triggers after any `git commit` command
- **Main/master branch**: counts commits made today
- **Feature branches**: counts commits ahead of main
- Shows reminder when there's work to potentially document
- Uses `{"decision": "block", "reason": "..."}` format (required for PostToolUse visibility)

## License

MIT
