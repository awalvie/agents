# Agents

Skills for Claude Code sessions.

| Skill | What it does | Call it with |
|---|---|---|
| think-first | Understand the person and the problem before acting, scaled to the size of the work | Loads by itself, or `/agents:think-first` |
| simple-english | Write or check technical text with ASD-STE100 Simplified Technical English | Loads by itself, or `/agents:simple-english` |
| concise | Rewrite each reply for the most information in the fewest words | A hook adds it to every prompt, or `/agents:concise` |
| design | Design a screen: the user first, versions, mocks of the real app, a checklist, a review | Loads by itself, or `/agents:design` |

## Team flow

The `team-*` skills run work from idea to shipped code. The owner (you) makes product decisions. The lead (the main agent) runs the flow and spawns implementer subagents. They build on [mattpocock-skills](https://github.com/anthropics/claude-plugins-official), so install that plugin too.

| Skill | Step |
|---|---|
| team-flow | Tells which skill fits the next step. Call it with `/agents:team-flow` |
| team-grill-with-docs | Interview to sharpen an idea; writes the glossary and ADRs |
| team-wayfinder | Map a large, unclear effort as decision tickets |
| team-to-spec | Turn the conversation into a spec on the issue tracker |
| team-to-tickets | Split a spec into tickets with blocking edges |
| team-implement | Build one ticket, test-first |
| team-implement-spec | Build all tickets on one integration branch with parallel subagents |
| team-triage | Make incoming issues agent-ready |
| team-improve-codebase-architecture | Find modules to make deeper |
| team-retro | Suggest changes to the environment after a session |

Each repo keeps its own commands and rules in its CLAUDE.md. Run `/setup-matt-pocock-skills` once per repo.

## Output style

`ASD-STE100` makes every reply use Simplified Technical English. Turn it on with `/output-style`, or set `"outputStyle"` in `~/.claude/settings.json`.

## Install

This repo is a Claude Code plugin and its own marketplace:

```
claude plugin marketplace add awalvie/agents
claude plugin install agents@awalvie-agents
claude plugin install mattpocock-skills@claude-plugins-official
```

Claude Code runs a copy in its plugin cache, not your clone. After you change the repo, update the plugin and restart Claude Code:

```
claude plugin update agents@awalvie-agents
```

## Layout

```
.claude-plugin/    plugin and marketplace manifests
skills/<skill>/    a skill: SKILL.md and anything it needs
output-styles/     output styles
hooks/hooks.json   hooks that run in every session with the plugin
```
