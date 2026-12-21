---
name: kickoff
description: Set up a new or existing project for Claude Code - git, .gitignore, CLAUDE.md, a test command and a formatter hook.
argument-hint: "[what the project is, e.g. 'todo app, React + FastAPI']"
disable-model-invocation: true
---

# Kickoff: set up a project the smart way

Run this once, at the start of a project. Each step checks what already exists first. Improve what is there; never replace it.

## 1. Understand the project

- Folder has code: read the manifests, README and folder layout.
- Folder is empty: use the text after `/kit:kickoff`. If there is none, ask in one message: what it is, which stack (or "you pick"), and whether they want a GitHub repo. Pick the most common, well-documented stack for the job unless they named one.

## 2. Git

- Not a repo yet: `git init`.
- `.gitignore` for the stack. It must include `.env`, `.env.*` (but keep `.env.example`), `.claude/settings.local.json` and `CLAUDE.local.md`.

## 3. Scaffold (empty folder only)

Use the stack's official generator (e.g. `npm create vite@latest`, `uv init`), never a hand-made template. Keep it minimal: one working page or endpoint.

## 4. Tests

- Find the existing test command. If there is none, add the stack's standard runner (Vitest, pytest, go test...) and one smoke test.
- Run it once and make sure it passes.

## 5. CLAUDE.md

Write it short, under 60 lines (if one exists, improve it instead of rewriting it):
- What the project is, in one line.
- Commands: install, dev, test, lint, build.
- Folder layout, one line per main folder.
- Rules: "Run `<test command>` before saying a task is done." and "Never commit `.env` or secrets."

## 6. Formatter hook

Only if the project has a formatter (Prettier, Ruff, Black, gofmt...): add a `PostToolUse` hook to `.claude/settings.json` with the matcher `Edit|Write` that formats the edited file. The hook gets JSON on stdin, and the file is in `tool_input.file_path`. Parse it with a runtime the project already uses (node or python). Then edit one file to check the hook works.

## 7. First commit

`git add -A` and commit "Project kickoff". Ask before creating a GitHub repo or pushing, and ask whether it should be public or private.

## 8. Report

One short list of what was set up and the commands to run. Then run the `kit:trim` skill in auto mode, so this project only loads the tools it needs.
