# Rules Leaflets

Use this reference when the task is about `game-master/gm-leaflet.typ`, `game-master/case-board.typ`, or another compact GM/reference trifold.

## Keep leaflet ownership clear

The current split is:

- **GM leaflet** — self-contained guidance on **diceless play**, **telegraphing**, **stakes**, **scene framing**, and **meaningful improvisation**. It should teach how to run play at the table and let the players drive.
- **Case Board leaflet** — self-contained guidance on **pins**, **strings**, **how the board grows**, and **solving**.

Do not blur these by default.
In particular:
- the **GM leaflet should not explain the case board procedure**
- NPC/case/plot-construction procedures belong in the **case board leaflet** unless the user asks for a different split
- case-specific People / Places / Objects / Events lists belong in a **case leaflet**, not a general rules leaflet

## Prefer procedure over encyclopedic lists

These trifolds are compact.
Long generic inspiration tables often read worse than a short procedure.

Prefer:
- concise rules text
- short examples
- small diagrams
- compact, table-usable procedure

Avoid filling a general-purpose rules trifold with long node catalogs unless the user specifically wants that.

## Current case board procedure

Terms: the graph is the **Case Board**; nodes are **pins**; connections are **strings**. Never refer to any other game as its inspiration. Never describe the board as visible to the players, and never mention a GM's notebook.

- the board is **for the GM only**; players keep their own notes in any form; the GM pins only what the case needs (the case leaflet's cards, plus any NPC the players decide matters); player deductions may become true on the board, or not
- **pin** when the players first hear of something, with no strings; a pin first heard of during an investigation also goes on unconnected unless a string fits the story
- **string** when the foxes visit or investigate a pin (asking a third party about it counts): it reveals how that pin connects to another, or how two others connect
- a pin with **two strings is full**, three only when it makes sense; investigating a full pin pins something new, unconnected; the cap holds at **both ends** of a string
- **loose end = a pin with no strings**; **0–2**, never three; at the limit, a new pin goes on already strung
- **each way of looking** (a search, a question, a Particular) gives one clue (pin or string) or nothing; a method with nothing to work on finds nothing
- **given its all**: when the GM judges a pin exhausted (their call, not a string count), further investigation finds nothing and the GM says so plainly, so the foxes never search one scene forever
- **Particulars** yield a pin or a string when there is something to find; sensing the occult (Moe, Molly) pins something unnamed, named later when investigated
- **push back**: when the foxes pay a cost or a scene stalls, add one pin or one string, never both; events work best; always telegraph it
- **strings are facts once told**: a string is fixed once the GM narrates it; untold strings may still change; anything invented must fit every told string
- **lies** belong to the investigation, not the mechanics: a string is never a lie, or the players could not trust the network; lies come out through roleplay or by contradicting a string; the GM never makes them too convincing, and the best are truths and half-truths
- **settle**: no fixed trigger and no crossroads; the GM settles once they can name a who, what, why that fits every told string; later strings lead toward it
- seed: three pins, **two strung**, one loose end, all told to the players; any pin type can seed, Powers included
- **twists**: strings say what is true, never all that is true; a twist must fit every told string (truth behind the truth, everyone did it, nobody meant it = a chain of fair actions that made a disaster, the friend, the staged victim, the long game)
- **solving**: players name who, what, why; if it matches the settled truth, the case is solved; a wrong accusation is a cost (the real culprit gets a move); in "nobody meant it" the who is the people in the chain
- the Case Board leaflet carries a short play-by-play example; `case-in-play.typ` carries the full worked case

## Settled rules decisions

Keep all leaflets consistent with these:

- **Particulars are absolute.** A *cannot* is never forced, at any price. The GM says yes to the player's goal via another route, another fox, or a worse outcome — never to the forbidden act.
- **The story is the clock.** No numeric durations or healing rates; "enough time" and damage duration come from the fiction and its pace.
- **When an attempt fails:** only if a Particular says *cannot*, or if no ordinary person could do it and no Particular covers it. Otherwise it works at the stated price. The GM says so before the player commits.
- **The worked action** (ask, price, choice, cost, new choice) is on the GM leaflet flap; a short one for players is in `_strings.typ` (`example`). Keep both in step with the rules.
- **The four costs:** time (the clock runs), exposure (seen or remembered), position (ground lost), damage (quirk or perk).
- **Perk** = damage that also opens something strange (a whisper that is sometimes true).
- **Telegraphing** always happens; foxes with danger-sense get it first and more precisely.
- A fox leaves the case only if the player pushes on after the GM named that as the price.

## No continuity between cases

Ronie (Dec 2026): leaflets do not refer to past cases and do not carry pins or loose ends into future cases. No "continuity" seed shape, no "seeds the next case" in Close. Powers recurring across an arc's cases (the pentagram) is a separate, case-leaflet design.

## Diagram guidance

Small diagrams are worth using when they explain procedure faster than prose.

For this project, prefer diagrams that are:
- compact
- readable at leaflet scale
- lighter than the surrounding prose
- a little **hand-drawn / sketched** rather than rigid UI boxes when showing board examples

Use diagrams to clarify rules, not to decorate empty space.

## Workflow for editing rules/reference trifolds

1. Read the whole target file, not only the panel you expect to change.
2. Identify what the leaflet owns conceptually before editing copy.
3. Keep each leaflet self-contained.
4. Favor short procedures and strong headings over long catalogs of examples.
5. Compile the leaflet.
6. Preview the full PDF and also export page PNGs when checking panel balance.
7. Inspect both the outside and inside pages.
8. Check whether the leaflet still scans quickly at print size.
9. If you add a diagram, make sure it explains a rule and still reads clearly when exported to PNG.

## Final checks for rules leaflets

Before finishing, confirm:
- the leaflet stays self-contained
- the GM / case board content split is still correct
- long generic lists were removed unless truly needed
- the procedure is still easy to scan quickly
- footer labels match the actual panel contents
- any board example remains readable at print size
