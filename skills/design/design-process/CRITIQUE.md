# Critique and subtract

A model adds; it rarely removes. A lead that reviews its own screen defends its own choices. So the critique comes from fresh eyes, and its output is mostly cuts.

## Critic

Take screenshots of the screen at phone and desktop width. Start a critic agent in a fresh context. Give it only the screenshots and the kept references, never the code or earlier rounds. Ask it to rank the screen against the references by polish and taste, then name the biggest gaps in tight, specific lines. Ranking against real examples gives a steadier answer than "is this good?". Use the same critic prompt every round.

## Persona walk

Start a second agent as a named user from the brief, with one real task. It uses the working screen, says where it hesitates and why, and rates its confidence. It judges use, not looks. Treat its findings as leads: check each against the screen before acting.

## Checks

Before each owner review, check the screen for these. Each is a sign the model chose, not the owner.

- **Content:** real text and data everywhere.
- **Type:** fonts from the tile or the owner.
- **Library:** radius, colours and type changed from stock.
- **Colour:** no purple or blue gradient, no terracotta and beige, unless the owner chose it. The accent is used as the tile says.
- **Labels:** small caps "eyebrow" labels above headings only where the owner wants them.
- **Extras:** every element earns its place: no glow, extra labels, random text colours, or custom controls worse than native ones.
- **Motion:** at most one standout moment per page. Short transitions, and none on frequent actions.

## Subtract

List every element that earns nothing. The owner marks what goes; the lead removes it. Protect the strange: an odd detail the owner likes stays, even when the critic flags it. A finding the lead can show is false against the screen is dropped with that reason. Every other finding goes to the owner.
