---
name: trim
description: Fit the active plugins and MCP servers to the current project - keep the few it needs and switch the rest off for this project only, to save tokens. Use when the user types /kit:trim, when a "kit auto-trim" message at session start asks for it, asks which plugins or MCPs this project needs, or wants to cut token use from tools the project does not use.
---

# Trim: only the tools this project needs

Every enabled plugin adds skill descriptions, hooks and MCP servers to every session. Switch off what this project doesn't use, for this project only. Nothing is uninstalled, and other projects keep everything.

**Auto mode:** the kit's session-start hook asks for this the first time a project has a `CLAUDE.md`. In auto mode, skip the question in step 3: apply the clear "off" and "on" verdicts yourself, leave every "your call" item as it is, and keep the step 5 report short.

## 1. Profile the project

Read `CLAUDE.md`, the README, manifests (`package.json`, `requirements.txt`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `docker-compose.yml`), the key *names* in `.env.example`, the top-level folders and `git remote -v`. Write a one-line profile, e.g. "Next.js frontend + Neon Postgres, hosted on Vercel, GitHub remote".

## 2. List what is active

- Plugins: `claude plugin list --json`. For each enabled one, `claude plugin details <id>` gives its skills, hooks, MCP servers and always-on token cost.
- MCP servers: `claude mcp list` (it health-checks each server, so it can take a while). Sources: the project's `.mcp.json`, user servers, plugin servers, and claude.ai connectors (shown as `claude.ai <name>`).
- Never print `~/.claude.json`: it holds account data. Read only the names you need from it.

## 3. Decide, then ask

Give a verdict per item: keep, off, or on (installed but disabled, and the project needs it, e.g. a browser-testing plugin for a frontend). Base each verdict on evidence from step 1, e.g. Neon only if the project uses `@neondatabase/*` or a neon.tech URL; GitHub only with a github.com remote.

Plugins the user relies on everywhere (workflow and process plugins) are their call: mark them "your call", don't switch them off on your own.

Show one table: name | kind (plugin / MCP / connector) | always-on tokens | verdict | reason. Change nothing until the user says yes (in auto mode, apply only the clear verdicts). Never switch off this plugin (`kit`).

## 4. Apply, for this project only

All of these write to `.claude/settings.local.json`, which is personal and not committed. Check that it and `.claude/kit-trimmed` are in `.gitignore` (if the project uses git) and add them if not.

- Plugin off or on: `claude plugin disable <id> --scope local` or `claude plugin enable <id> --scope local`, run from the project root.
- Server from the project's `.mcp.json`: add its name to `"disabledMcpjsonServers": ["name"]`.
- No claude.ai connector needed at all: `"disableClaudeAiConnectors": true`.
- A user-level MCP server, a single connector, or one MCP server of a plugin you keep: no settings key covers these. Claude Code stores this toggle in `~/.claude.json` and rewrites that file while it runs, so don't edit it. List the exact names and ask the user to switch them off in `/mcp` (stored per project).

Last, write `.claude/kit-trimmed`: one line with the date and the project profile. It tells the session-start hook this project is done, even when nothing needed changing.

## 5. Report

List what changed, roughly how many always-on tokens it saves, and what the user still has to toggle in `/mcp`. Changes apply from the next session, so tell them to restart Claude Code. To undo: `claude plugin enable <id> --scope local`, or delete the lines from `.claude/settings.local.json`. To re-trim after the project changes, run `/kit:trim`. If a switched-off tool is needed later, `kit:find-tools` switches it back on.
