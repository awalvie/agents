# Agents

Skills for Claude Code sessions, as one plugin.

## My skills

My skills are in `skills/<category>/<skill>/`. Now there are three:

| Skill | What it does |
|---|---|
| `engineering/team-lead` | Rules that change the upstream flow skills when the main agent leads a team of Sonnet implementers |
| `design/design-process` | Steps, each with an owner gate, to design a new app or site that looks good and distinct. Run by hand. |
| `writing/concise-docs` | Cut a README, commit message, PR body or ticket note to what its reader needs |

To add a skill, make its folder and run `scripts/sync-upstream.sh`. The script adds each new category folder to `plugin.json`.

## Skills from mattpocock/skills

`upstream/<category>/<skill>/` holds copies of [mattpocock/skills](https://github.com/mattpocock/skills) (MIT, see `LICENSE-mattpocock-skills`). Do not edit them: the next sync overwrites them. Put changes in `team-lead` or in a repo's CLAUDE.md.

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

The script empties `upstream/`, copies the skills again and writes the category folders into `.claude-plugin/plugin.json`. `upstream/.upstream-commit` records the upstream commit. The script stops if one of my skills has the same name as an upstream skill.

In a new repo, run `/agents:setup-skills` once. Use `/agents:ask` to find the next skill.

## Output style

`ASD-STE100` makes every reply use Simplified Technical English. Set `"outputStyle": "agents:ASD-STE100"` in `~/.claude/settings.json`.

## Install

This repo is a Claude Code plugin and its own marketplace:

```
claude plugin marketplace add awalvie/agents
claude plugin install agents@awalvie-agents
```

This plugin contains all of mattpocock/skills. Do not also install `mattpocock-skills@mattpocock`: if you do, each of those skills shows twice.

Claude Code runs a copy in its plugin cache. After you push a change, update the plugin and restart Claude Code:

```
claude plugin update agents@awalvie-agents
```

## Other plugins

I use [Impeccable](https://github.com/pbakaus/impeccable) for design work, and `/impeccable audit` and `/impeccable critique` to check a UI. Its engine sends an anonymous ping when it picks a design direction. To turn telemetry off for all projects, set this in `~/.claude/settings.json`. Then the engine also skips update checks, and new designs get no directions from its online catalog.

```json
"env": { "DO_NOT_TRACK": "1" }
```

The engine also writes to `~/.impeccable/`. To keep a project out of the home folder, set `IMPECCABLE_HOME` or `IMPECCABLE_BIN` in that project's settings.

## Layout

```
.claude-plugin/              plugin and marketplace manifests
skills/<category>/<skill>/   my skills
upstream/<category>/<skill>/ copies of mattpocock/skills
scripts/                     sync-upstream.sh
output-styles/               output styles
LICENSE-mattpocock-skills    license of the copied skills
```
