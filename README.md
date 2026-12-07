# Agents

Skills for Claude Code sessions, as one plugin.

## My skills

| Skill | What it does |
|---|---|
| think-first | Understand the person and the problem before acting |
| simple-english | Write or check text with ASD-STE100 Simplified Technical English |
| design | Design a screen from user needs to a reviewed prototype |
| team-lead | Rules that change the flow skills when the main agent leads a team of Sonnet agents |

## Skills from mattpocock/skills

All other folders in `skills/` are copies of [mattpocock/skills](https://github.com/mattpocock/skills) (MIT, see `LICENSE-mattpocock-skills`). Do not edit them: the next sync overwrites them. Put changes in `team-lead` or in a repo's CLAUDE.md.

Two skills get new names:

| Upstream | Here |
|---|---|
| `ask-matt` | `/agents:ask` |
| `setup-matt-pocock-skills` | `/agents:setup-skills` |

To update them:

```
scripts/sync-upstream.sh        # or: scripts/sync-upstream.sh <tag>
git diff --stat
```

`skills/.upstream-commit` records the upstream commit. `skills/.upstream-skills` lists the synced folders.

In a new repo, run `/agents:setup-skills` once. Use `/agents:ask` to find the next skill.

## Output style

`ASD-STE100` makes every reply use Simplified Technical English. Set `"outputStyle": "agents:ASD-STE100"` in `~/.claude/settings.json`.

## Install

This repo is a Claude Code plugin and its own marketplace:

```
claude plugin marketplace add awalvie/agents
claude plugin install agents@awalvie-agents
```

Claude Code runs a copy in its plugin cache. After you push a change, update the plugin and restart Claude Code:

```
claude plugin update agents@awalvie-agents
```

## Other plugins

I use [Impeccable](https://github.com/pbakaus/impeccable) for design work. Its engine sends an anonymous ping when it picks a design direction. To turn telemetry off for all projects, set this in `~/.claude/settings.json`. Then the engine also skips update checks, and new designs get no directions from its online catalog.

```json
"env": { "DO_NOT_TRACK": "1" }
```

The engine also writes to `~/.impeccable/`. To keep a project out of the home folder, set `IMPECCABLE_HOME` or `IMPECCABLE_BIN` in that project's settings.

## Layout

```
.claude-plugin/    plugin and marketplace manifests
skills/<skill>/    a skill: SKILL.md and anything it needs
scripts/           sync-upstream.sh
output-styles/     output styles
```
