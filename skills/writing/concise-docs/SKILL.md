---
name: concise-docs
description: Cut a README, commit message, PR body or ticket note down to what its reader needs. Use when writing or editing any of them.
---

# Concise docs

A doc is a **reference**. It tells the reader what to do and what is true. The
chat that made the work is not part of it.

## Keep

- The command, in a block that runs as written.
- The file, folder or 1Password item, by name.
- An example file in place of an explanation: "like `smoke-test.yaml`".
- One line per fact. A section is a few lines.
- Commit body or PR "What": what the change adds. Bullets for two or more
  changes, one sentence for one.
- A change line names the change and where it is: "Azure DNS config moved
  from the `*.int.zivid.com` site to the global `acme_dns` option". It ends
  there, with no "so", "because" or "to" clause.

## Route elsewhere

This material goes in the ticket or the PR evidence, never in the doc:

- Problem solving: errors hit, measurements, timings, test results.
- The reason for a value or a setting.
- History: what it was before, what changed, what was tried.
- Current state: "for now", "currently", "in this ticket".
- Caveats. If a reader breaks something without one, write one line under
  "Known limits".

Use no emoji, callouts or decorative formatting.

## Check

Before you show a draft, read each line and ask: does the reader fail at the
task without it? Cut every line where the answer is no. The draft is done when
each remaining line passes.
