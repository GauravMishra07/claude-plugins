# claude-plugins

My personal Claude Code toolkit, packaged as a plugin so I can install it on any machine.

| Skill | What it does |
|---|---|
| `/kit:kickoff` | Sets up a project: git, `.gitignore`, `CLAUDE.md`, a test command, a formatter hook. Runs only when you type it. |
| `/kit:learn` | Saves a lesson or rule into the project's `CLAUDE.md`. It also runs by itself when you say things like "don't make this mistake again". |
| `/kit:trim` | Works out which plugins and MCP servers this project needs, and switches the rest off for this project only. |
| `/kit:find-tools` | Finds, vets and (after you approve) installs a free plugin, skill or MCP server for a task nothing installed can do. |
| `/kit:add-skill` | Saves any new skill into this repo and pushes it, so every machine gets it. |

## Install on any machine

In Claude Code:

```
/plugin marketplace add GauravMishra07/claude-plugins
/plugin install kit@gaurav-plugins
```

Restart Claude Code. To get updates later:

```
/plugin marketplace update gaurav-plugins
```

To use it on someone else's laptop for one project only, pick the "local" scope when installing from `/plugin`.

## Add a skill

Ask Claude to make a skill; `kit:add-skill` saves it here and pushes it. By hand: create `plugins/kit/skills/<name>/SKILL.md`, bump `version` in `plugins/kit/.claude-plugin/plugin.json`, then commit and push.

## Keeping context small

Each skill's description loads into every session; its body loads only when the skill runs. So:
- Keep descriptions short.
- Add `disable-model-invocation: true` to skills you only run by typing their command. Their description then costs nothing.
- Past ~30 auto-invoked skills, split them into themed plugins in this repo and enable only the ones a project needs.
