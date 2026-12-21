---
name: learn
description: Save a lesson or rule into the project's CLAUDE.md so future sessions follow it. Use it on your own, without being asked for /learn, whenever the user corrects a repeated mistake or states a lasting rule - "don't do the same mistake again", "you did this wrong again", "always/never do X", "remember this".
argument-hint: "[the rule to save, or leave empty to pick lessons from this session]"
---

# Learn: save a lesson to CLAUDE.md

Turn what went wrong (or right) in this session into a short rule that every future session reads.

## 1. Find the lesson

- If the user gave text after `/learn`, that is the lesson.
- If not, look back over this session for: corrections the user made, commands that failed before the right one worked, wrong assumptions about the project, and preferences the user stated. Pick at most 3 that will matter again. Skip one-off details.

## 2. Write it as a rule

- One line each, an instruction, specific: name the command, file or folder.
  - Good: `Run tests with npm test -- --watch=false (plain npm test hangs).`
  - Bad: `Be careful with tests.`
- Add a short reason after the rule only when it isn't obvious.
- Never save secrets, passwords, API keys or tokens.

## 3. Pick the file

- Default: `CLAUDE.md` in the project root (the git root, otherwise the current folder). Create it if it does not exist.
- Only about this user's own machine (local paths, personal setup): `CLAUDE.local.md` in the project root, and make sure it is listed in `.gitignore`.
- For every project: `~/.claude/CLAUDE.md`, but only when the user says so.

## 4. Add it without clutter

- Read the file first.
- If a rule already covers it, sharpen that line instead of adding a new one. If a rule contradicts it, replace that line and tell the user.
- Otherwise add the line under a `## Lessons` section at the end; create the section if it is missing.
- If the file is over ~200 lines, tell the user and offer to merge or trim old lessons. A long CLAUDE.md costs tokens in every session.

## 5. Report

Show the exact lines added or changed and the file they went into. Nothing more.
