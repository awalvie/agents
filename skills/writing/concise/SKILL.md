---
name: concise
description: Keep all text short and to the point. Use for every chat reply, and when writing a README, commit message, PR body or ticket note.
---

# Concise

Give the reader the answer, the change or the command, and stop.

## Keep

- The answer in the first line.
- Commands, code, file names and short bullets. Write a prose explanation only
  when the reader asks for one.
- The command, in a block that runs as written.
- The file, folder, resource or 1Password item, by name.
- An example in place of an explanation: "like `smoke-test.yaml`".
- One line per fact. A section is a few lines.
- One recommendation, not a list of options.
- Commit body or PR "What": bullets for two or more changes, one sentence for
  one.
- A change line names the change and where it is: "Azure DNS config moved
  from the `*.int.zivid.com` site to the global `acme_dns` option". It ends
  there, with no "so", "because" or "to" clause.

## Cut

- Reasons, history, what was tried, errors hit, measurements and timings,
  unless the reader asked "why". In a doc, they go in the ticket or the PR
  evidence.
- Recaps of the question or of earlier messages, and a preview of what you
  will do next.
- Current state: "for now", "currently", "in this ticket".
- Hedges and filler.
- Caveats, unless the reader breaks something without one. In a doc, write it
  as one line under "Known limits".
- Emoji, callouts and decorative formatting.

## Check

Before you send, read each line and ask: does the reader fail or lose time
without it? Cut every line where the answer is no. The text is done when each
remaining line passes.
