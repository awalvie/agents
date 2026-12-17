---
name: design-process
description: Design a new app or site with the owner, one approved step at a time, so it looks good and its own, not like default AI output.
disable-model-invocation: true
---

# Design process

Left alone, a model makes the most likely choice at every turn: the same fonts, the same gradients, the same card layouts. That average is what reads as **slop**. The cure is a **point of view**: the owner makes every **taste call**, in small steps, judged on real options and a real screen. The lead makes options and does the typing.

## The gate

Each step ends at a **gate**: the lead shows the step's artefact and stops until the owner approves it. A rejected artefact means the step runs again. Ask one question at a time.

Keep `docs/design/PROGRESS.md`: one line per step with its artefact path and the date the owner approved it. Read it first on every session, and go on from the first step without a date.

## Words for the owner

The owner may not be a designer. Explain each of these in one line the first time it comes up: **style tile** (a board of fonts, colours and textures, with no layout), **tokens** (the named colours, sizes and spacing the code reads), **stock** (a component library's default look), **key widget** (the one part the product lives or dies on), **persona walk** (an agent uses the screen as a named user and says where it hesitates).

## Steps

0. **Should it exist.** Ask who it is for and whether that person is real or only the owner. Done when the owner confirms a three-line note: who, their problem, why now.
1. **Brief.** The owner gives the point of view: who it is for, how it should feel, what it is not, and what "done" means for this release. The lead writes the brief, the list of screens, and a content file with the real text, navigation and sample data for each. Placeholder copy hides layout problems, so there is none. Done when every listed screen has its real content.
2. **References.** The owner brings a few things they like the look of. The lead adds more, mostly from outside the niche (print, packaging, objects, other kinds of apps), because references from inside it pull toward what already exists. Collect too many, then cut. For each kept one, the lead says what it sees and the owner says what they like and dislike. Before going on, ask whether to copy one reference's system to learn from it, or to take only structure from several. Done when each kept reference has a like and a dislike. Design the next step on another day if the owner can: a fresh look stops one reference taking over.
3. **Style tiles.** The lead makes a few tiles from the references: type, colour and texture, no layout. The owner picks one or a mix, and may name fonts directly. When the fonts keep missing, stop prompting and let the owner pick them. Done when the owner names the tile.
4. **System.** Before this step, ask whether to explore the key widget first or build the system first. Then the lead writes `docs/design/DESIGN.md` and a tokens file the code reads, from the picked tile. The lead proposes a component library for behaviour (keyboard, focus, menus) and restyles its radius, colours and type until it no longer looks stock. Name one-job libraries in prompts for toasts, drawers and command menus: hand-built ones break. Done when one restyled component uses only the tokens and the owner says it does not look stock.
5. **Key widget.** The owner names the key widget and writes what it must show and why. The lead makes many clearly different versions of that widget only, not the page; call the Skill tool with "prototype" for the variants. The owner picks. Then the lead builds one working screen around it in code, with the real content, not a static mock. Iterate only where stuck. Done when the owner can use the screen with real data.
6. **Critique and subtract.** Run [CRITIQUE.md](CRITIQUE.md). Before the first round, ask how many rounds to run. Done when every finding is fixed, shown false against the screen, or decided by the owner.
7. **Use it.** The owner uses the screen as a user would, on the real device, and marks every rough spot. The lead fixes them. For a value that only looks right by eye (spacing, colour, radius, timing), the lead builds a throwaway panel of sliders over the tokens, and the owner sets it. Write every change back into `DESIGN.md` and the tokens file. Ask: can you defend every choice on this screen? Done when the owner says it is good, not only done.

## End

The skill ends with an approved `DESIGN.md` and one approved working screen. The other screens are normal tickets built from `DESIGN.md`; each one is compared with this screen.
