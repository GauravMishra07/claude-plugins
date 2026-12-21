---
name: find-tools
description: When no active plugin, skill or MCP server can do a task well - first switch back on an installed one that was turned off, else search for the best free one, vet it, and install it for this project once the user approves. Use when the user types /kit:find-tools, asks "is there a plugin / MCP / skill for X", or a task needs a capability you don't have (a service's API, browser testing, a file format).
argument-hint: "[what you need, e.g. 'test the UI in a real browser']"
---

# Find tools: fill a capability gap safely

A plugin or MCP server runs with your permissions and can read your files, environment and keys. So: search widely, vet hard, and install only after the user says yes.

## 1. Name the gap, then check what is already installed

Write one line: what the task needs that is missing. Then, before searching anywhere:

1. **Switched-off plugins.** `claude plugin list --json` also lists installed plugins with `enabled: false`, e.g. ones `kit:trim` turned off for this project. A switched-off plugin's skills are invisible to you, so check its `description`, or `claude plugin details <id>`. If one covers the need, switch it back on for this project with `claude plugin enable <id> --scope local` and tell the user. It was installed and vetted before, so skip steps 2-4. Plugins load when a session starts, so ask the user to restart Claude Code, then continue the task.
2. **Switched-off MCP servers.** `claude mcp list` shows every configured server. If the user switched the right one off in `/mcp`, ask them to switch it back on there. If `disableClaudeAiConnectors` in `.claude/settings.local.json` hides a connector you need, remove that line (with the user's OK).
3. **Active tools.** If an active skill or MCP server covers the need, use it and stop.

## 2. Search, most trusted source first

Stop once you have 1-3 good candidates.

1. Marketplaces already added, including Anthropic's official one: `claude plugin list --available --json`, filtered by keyword.
2. The service's own company: many ship an official MCP server or plugin. Check their docs or their GitHub org for "MCP".
3. The official MCP registry: `curl -s "https://registry.modelcontextprotocol.io/v0/servers?search=<keyword>&limit=10"`.
4. Web search for community options on GitHub.

## 3. Vet each candidate

Before recommending anything, read its README, its `SKILL.md`, and any install script.

- **Free?** No paid API needed, or a free tier that covers this use.
- **Publisher:** Anthropic > the service's own company > a known community author > unknown.
- **Alive?** Last commit within ~6 months, stars, open issues being answered.
- **Access:** what it can touch (shell, files, network, which credentials). A remote HTTP server or a skill made only of markdown is lower risk than a local command (`npx`, `uvx`, a binary) that runs code on the machine.
- **Red flags, any one rules it out:** a name that imitates a well-known tool, a brand-new repo with few stars that runs code locally, obfuscated or `curl | sh` install steps, asking for broader tokens than the task needs.

## 4. Recommend and ask

Show one table: name | source | publisher | free? | what it can access | risk. Recommend one. Install nothing until the user says yes to that specific tool.

## 5. Install for this project only

- Plugin from a known marketplace: `claude plugin install <name>@<marketplace> --scope local`. Use `--scope project` only if the user wants the team to share it.
- Plugin from a new marketplace: `claude plugin marketplace add <owner/repo>` first. Tell the user this adds a new source they will receive updates from.
- MCP server: `claude mcp add --scope local --transport http <name> <url>` for a remote one, or `claude mcp add --scope local <name> -- <command> <args>` for a local one.
- A skill alone: copy its folder into the project's `.claude/skills/<name>/`, after reading every file in it.
- Secrets: the user sets them as environment variables or through the tool's own login (`claude mcp login <name>`). Never paste them into chat, and never commit them.

## 6. Use it

New plugins and MCP servers load when a session starts. If the tool isn't available yet, ask the user to restart Claude Code and then continue the task. If the tool works and will matter again, offer to save it to `CLAUDE.md` with the learn skill ("Use the X MCP for Y").
