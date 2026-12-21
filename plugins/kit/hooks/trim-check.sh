#!/bin/sh
# Once per project: when it has a CLAUDE.md but no trim marker, ask Claude to run kit:trim in auto mode.
# Prints nothing otherwise, so trimmed projects pay no tokens.
dir="${CLAUDE_PROJECT_DIR:-$(pwd)}"
[ "$dir" = "$HOME" ] && exit 0
[ -f "$dir/CLAUDE.md" ] || exit 0
[ -f "$dir/.claude/kit-trimmed" ] && exit 0
echo "kit auto-trim: this project has a CLAUDE.md but has not been trimmed yet. Before the user's first task, run the kit:trim skill in auto mode, then continue with what the user asked."
