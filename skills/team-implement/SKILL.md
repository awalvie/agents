---
name: team-implement
description: "Implement a piece of work based on a spec or set of tickets. Team copy of mattpocock-skills:implement that the lead agent and its subagents may invoke. Use it when the lead runs this step of the team flow."
---

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Call the Skill tool with "tdd" where possible, at pre-agreed seams.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, call the Skill tool with "code-review" to review the work.

Commit your work to the current branch.

## Team rules

- Run the build and test commands that the repo's CLAUDE.md gives, with any setup or check steps it asks for.
- When the lead runs this ticket inside `team-implement-spec`, skip the code-review step: the lead runs one review over the integration branch.
- Never make merge commits and never push.
