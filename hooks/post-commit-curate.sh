#!/bin/bash
# Post-commit hook that reminds about documentation curation
# Requires "decision": "block" for the reason to be shown (per issue #3983)

# Read stdin (hook passes JSON with tool_input)
INPUT=$(cat)

# Check if this was a git commit command
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
if ! echo "$COMMAND" | grep -q 'git commit'; then
    exit 0
fi

# Try to find the working directory - either from explicit cd or from cwd
# First check if command starts with "cd /path &&"
if echo "$COMMAND" | grep -qE '^cd [^ ]+ &&'; then
    TARGET_DIR=$(echo "$COMMAND" | sed -E 's/^cd ([^ ]+) &&.*/\1/')
    if [ -d "$TARGET_DIR" ]; then
        cd "$TARGET_DIR" || exit 0
    fi
else
    # Fall back to session cwd
    CWD=$(echo "$INPUT" | jq -r '.cwd // empty')
    if [ -n "$CWD" ] && [ -d "$CWD" ]; then
        cd "$CWD" || exit 0
    fi
fi

# Get the current branch
BRANCH=$(git branch --show-current 2>/dev/null)

# Skip if no branch or detached HEAD
if [ -z "$BRANCH" ]; then
    exit 0
fi

# Count commits: for main use today's commits, for other branches use commits ahead of main
if [ "$BRANCH" = "main" ] || [ "$BRANCH" = "master" ]; then
    # On main: count commits made today
    AHEAD=$(git log --oneline --since="midnight" 2>/dev/null | wc -l | tr -d ' ')
else
    # On feature branch: count commits ahead of main/master
    AHEAD=$(git rev-list --count main..HEAD 2>/dev/null || git rev-list --count master..HEAD 2>/dev/null || echo "0")
fi

if [ "$AHEAD" -gt 0 ]; then
    # Must use "decision": "block" for reason to be visible
    jq -n --arg msg "📚 Branch '$BRANCH' has $AHEAD commit(s) today. Consider running /curate-docs to capture learnings." \
       '{"decision": "block", "reason": $msg}'
fi

exit 0
