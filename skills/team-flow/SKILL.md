---
name: team-flow
description: "Tells which team skill fits the next step, from idea to shipped code. A router over the team-* skills in this plugin and the mattpocock-skills they call. Use it when you or the owner ask what to do next, or which skill to run."
disable-model-invocation: true
---

# Team flow

Read a skill's SKILL.md before you say what it does or tell the owner to skip it. The lines here only give the direction.

## Roles

- **Owner**: the person. The owner makes product decisions, approves pushes and releases, and approves UI designs.
- **Lead**: the main agent. The lead runs the flow, answers technical questions from the code, and spawns implementer subagents.

## Main flow: idea to shipped code

1. **`team-grill-with-docs`**: sharpen the idea by interview. It writes `GLOSSARY.md` and ADRs as decisions settle.
2. If a question needs a runnable answer (state, logic, a UI you must see), make a **`prototype`** first. Bring what it shows back to the grill.
3. Is the work bigger than one session?
   - **Yes**: **`team-to-spec`**, then **`team-to-tickets`**. Then **`team-implement-spec`** builds the whole ticket graph on one integration branch, or **`team-implement`** builds one ticket per session.
   - **No**: **`team-implement`** in this session.
4. The code gets built test-first with **`tdd`**, and **`code-review`** checks it against standards and the spec.
5. **`team-retro`** looks back on the session and suggests changes to the environment: checks, coding standards, CLAUDE.md, tools.

Keep steps 1 to 3 in one context window, so the spec and tickets build on the grill.

## Ways in

- **Issues from other people pile up**: **`team-triage`** makes them agent-ready. Do not triage tickets that `team-to-tickets` made.
- **Something is broken**: **`diagnosing-bugs`**. Get a command that fails on this bug first, then fix it with a regression test.
- **The work is too big and unclear for one session**: **`team-wayfinder`** maps the decisions as tickets and settles them one at a time. When the way is clear, go on with `team-to-spec`.
- **You have time for upkeep**: **`team-improve-codebase-architecture`** finds modules to make deeper. A chosen one goes into the main flow at `team-grill-with-docs`.

## Other skills

- **`research`**: a background agent reads primary sources and writes a cited note.
- **`domain-modeling`**: sharpen a term or record an ADR.
- **`codebase-design`**: words for the shape of a module (depth, seam, interface).
- **`design`** (this plugin): design a screen before you build it.

## Between phases

At the end of a phase, choose: continue, `/clear`, `/handoff`, a subagent, or `/compact`. See [PHASE-BOUNDARIES.md](PHASE-BOUNDARIES.md) for the order of the questions.

## Needs

The `mattpocock-skills` plugin gives `tdd`, `code-review`, `research`, `prototype`, `diagnosing-bugs`, `domain-modeling`, `codebase-design` and `/setup-matt-pocock-skills`. Run that setup once per repo, so the skills know the issue tracker and labels.
