---
name: team-lead
description: "Rules that change the upstream flow skills when the main agent acts as team lead: it decides the technical questions, runs Sonnet implementers and brings only product decisions to the owner. Use it before you run grill-with-docs, wayfinder, to-tickets, implement, implement-spec, improve-codebase-architecture or retro as lead, or when the owner asks you to lead a team."
---

# Team lead

The skills from mattpocock/skills are written for one person who works with one agent. In team-lead mode, two roles change that:

- **Owner**: the person. The owner makes the product decisions, approves pushes and releases, and approves UI designs.
- **Lead**: the main agent. The lead runs the flow, answers technical questions from the code, and spawns implementer subagents.

Follow the upstream skill. Where a rule below covers the same point, the rule below wins. Use `/ask` to find the next skill in the flow.

## All skills

- The lead answers technical questions itself, from the code, the ADRs and the docs that the repo's CLAUDE.md names.
- The lead puts only real product decisions to the owner, one question per message. It decides the obvious ones itself and lists them as settled.
- Each agent runs the build and test commands that the repo's CLAUDE.md gives, with its setup and check steps.
- Never make merge commits. Rebase a branch onto its target, then land it with `git merge --ff-only`.
- Push only after the owner says yes, unless the repo's CLAUDE.md or the owner allows it.
- No pull requests, unless the repo's CLAUDE.md asks for them.
- Give each subagent that commits the owner's commit rules from `~/.claude/CLAUDE.md`.
- For a large planning decision (stage order, roadmap, architecture across stages), spawn a `fable` agent for a second opinion.

## Agents and the machine

- Implementer subagents run on the `sonnet` model at effort `medium`. Each runs in its own worktree (`isolation: "worktree"`).
- Run at most 3 agents at once. Before you start an agent, run `free -g`. Start it only if available RAM is 5 GB or more and free swap is 6 GB or more. If the repo's CLAUDE.md gives other limits, use those.
- After an agent reports, stop it. Then check `ps` for servers that it left running in its worktree, and stop them.
- Before you remove a worktree, run `git -C <worktree> status --short --ignored`. A broad `.gitignore` rule can hide new files that are not committed.

## Per skill

- **`implement-spec`**: each implementer resets onto the integration branch first, and rebases onto its tip before it reports. The lead lands each branch itself; it does not use a merger subagent. After the review passes, the integration branch lands on local `main` with a fast-forward.
- **`implement`**: when it runs inside `implement-spec`, skip its code-review step, because the lead reviews the integration branch once. Never push.
- **`to-tickets`**: if the owner gave the lead authority to go on, the lead approves the breakdown itself. It lists the breakdown in its next report to the owner.
- **`wayfinder`**: the lead is the human in the loop for HITL tickets. It asks Explore or general-purpose agents for facts and decides on their input. A big decision (hard to reverse, changes the data model, or sets direction for several tickets) goes to a `fable` agent before the lead closes it. Escalate to the owner only for the owner's taste where the agents disagree, money, accounts, credentials, or anything outside the repo. Each resolution records who was consulted and why the lead chose its answer, so that the owner can overrule it later.
- **UI tickets**: the implementer compares the real screen with the approved design and reports the differences.
