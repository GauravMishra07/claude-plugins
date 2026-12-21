---
name: add-skill
description: Save a new or changed skill into the user's kit plugin on GitHub (GauravMishra07/claude-plugins) and publish it, so every machine gets it. Use whenever you create or edit a skill for the user, also when skill-creator was used, or when they ask to add a skill to their plugin, kit or repo.
---

# Add skill: every skill goes into the kit

The user's skills live in one public repo, `GauravMishra07/claude-plugins`, as the `kit` plugin. A skill saved anywhere else is lost on other machines.

## 1. Get the repo

- Use `~/claude-plugins` if it exists: run `git pull` there first.
- Otherwise: `git clone https://github.com/GauravMishra07/claude-plugins ~/claude-plugins`.

## 2. Write the skill

- Put it at `plugins/kit/skills/<name>/SKILL.md`, with a short, lowercase, hyphenated name. Draft it with skill-creator if that is available.
- Keep `description` under ~40 words. Descriptions load into every session, so they are the main token cost.
- If the skill is only ever run by typing its command (setup, reports, one-off routines), add `disable-model-invocation: true`. Its description then costs nothing until the user types the command.
- No secrets, personal data or machine-specific paths: the repo is public.
- If the skill was first saved elsewhere (e.g. `~/.claude/skills/<name>`), move it here so it doesn't load twice.

## 3. Publish

From `~/claude-plugins`:
1. Bump the patch version in `plugins/kit/.claude-plugin/plugin.json` (1.2.0 → 1.2.1).
2. `claude plugin validate plugins/kit`, and fix any errors.
3. Commit "Add <name> skill" (or "Update ...") and `git push`. The user has asked for every skill to be pushed here. If the push fails for lack of a GitHub login, tell them to run `gh auth login`; don't log in for them.
4. `claude plugin marketplace update gaurav-plugins`, then `claude plugin update kit@gaurav-plugins`.

## 4. Report

Say the skill's command (`/kit:<name>`), that it is live on GitHub, and that it works after a Claude Code restart.

If the kit has more than ~30 skills that Claude can invoke on its own, suggest splitting it into themed plugins in the same repo (e.g. `kit-web`, `kit-data`), so each project enables only what it needs.
