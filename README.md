# Agents

Skills for Claude Code sessions.

| Skill | What it does | Call it with |
|---|---|---|
| think-first | Understand the person and the problem before acting, scaled to the size of the work | Loads by itself, or `/agents:think-first` |
| simple-english | Write or check technical text with ASD-STE100 Simplified Technical English | Loads by itself, or `/agents:simple-english` |
| concise | Rewrite each reply for the most information in the fewest words | A hook adds it to every prompt, or `/agents:concise` |
| design | Design a screen: the user first, versions, mocks of the real app, a checklist, a review | Loads by itself, or `/agents:design` |

## Team flow

The `team-*` skills run work from idea to shipped code. The owner (you) makes product decisions. The lead (the main agent) runs the flow and spawns implementer subagents. They and the engineering skills below are my version of [mattpocock/skills](https://github.com/mattpocock/skills) (MIT, see `LICENSE-mattpocock-skills`).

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

Each repo keeps its own commands and rules in its CLAUDE.md. Run `/agents:setup-skills` once per repo.

## Engineering skills

| Skill | What it does |
|---|---|
| setup-skills | Set up a repo for these skills: issue tracker, triage labels, docs layout |
| tdd | Build a behaviour test-first, one red-green slice at a time |
| code-review | Review a diff against the repo's standards and the spec |
| diagnosing-bugs | Get a failing command for a hard bug, then fix it with a regression test |
| prototype | Answer one design question with throwaway code |
| research | A background agent reads primary sources and writes a cited note |
| domain-modeling | Sharpen terms in GLOSSARY.md and record ADRs |
| codebase-design | Words for the shape of a module: depth, seam, interface |
| grilling, grill-me | An interview that stress-tests a plan |
| handoff | Write a file that carries the work to a new session |
| pr | Write a pull request body |
| wizard | Make a script for steps only a person can do |
| to-questionnaire | Write questions for someone else to answer |
| wait-what | Explain the last message again, in plain words |
| teach | Learn a topic over several sessions |
| writing-for-agents | Write skills and other docs that agents read |

## Output style

`ASD-STE100` makes every reply use Simplified Technical English. Turn it on with `/output-style`, or set `"outputStyle": "agents:ASD-STE100"` in `~/.claude/settings.json`.

## Install

This repo is a Claude Code plugin and its own marketplace:

```
claude plugin marketplace add awalvie/agents
claude plugin install agents@awalvie-agents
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
