# Character Design

Use this reference when creating or revising a Four Foxes character, sibling variant, ally, outsider, or character leaflet.

## Core principle

Optimize for **flavour, clarity, and playable gaps**, not roster balance.

## Start from archetypes, then make the person

Begin with one or more strong stereotypes or archetypes, then add a twist.
Mix and match freely.

Good sources of inspiration:
- pulp adventure heroes
- hard-boiled detectives
- occult investigators
- silent-cinema and early film personas
- iconic movie or anime characters whose silhouette a player can immediately grasp
- older references are often stronger because they shaped later ones

Think in combinations like these:
- Moe: the grumpy older brother, mean and worn out, with a bit of Moe from the Three Stooges and the mood of Arthur Shelby from Peaky Blinders
- Molly: an ice-cold aristocrat who holds Moe's role. A sister shares her brother's Particulars, not necessarily his personality
- Larry: an all-action Indiana Jones type
- Mary: a dashing explorer who holds Larry's role, sure of herself, with a broad smile over her shoulder
- Sam: a hard-boiled detective with a pinch of Jackie Chan when drunk

The goal is a character the player can quickly imagine and inhabit.

## Strong characters need strong gaps

New characters should feel complete and vivid, but they must not do everything alone.
Give them:
- exceptional capabilities
- hard limitations
- trade-offs
- conditions that change what they can do

It is fine if a group of player-chosen characters leaves some situations weak or uncovered.
Creativity and adaptation are part of the game.

## Keep the core situations in mind

Use these as design prompts, not balance requirements:

1. **Investigation** — how this character finds clues or learns what is going on
2. **Conflicts** — social pressure, fights, intimidation, stalling, deception, or disruption
3. **Escaping and fleeing** — retreat, pursuit, traps, dangerous places, or environmental hazards

A character does not need to dominate all three.
What matters is that the sheet makes their leverage and their exposure obvious.

## Personal Particulars must stay concrete

Write particulars as things the character can actually do in play.
Avoid vague labels like "sharp", "tough", "charming", or "observant" unless they are immediately turned into an actionable statement.

Prefer:
- "If sober and given enough time, he can tell exactly what recently happened in a place."
- "He cannot win a fight unless one of his siblings is in danger."
- "When in a life-threatening situation, he can run as fast as an Olympic champion."

Avoid:
- "He is sharp."
- "She is good in a crisis."
- "He is scary when angry."

## Conditionals are good

Personal Particulars are often built around trade-offs, states, and circumstances.
Conditional wording is not a problem; it is part of the design.

Examples:
- sober vs drunk
- calm vs cornered
- armed vs unarmed
- alone vs backed by someone
- enough time vs no time
- protecting someone vs acting for himself

When the condition applies, the particular should be treated as absolute.

## Use the current sheet language

Prefer a single heading:
- **Personal Particulars**

Do not split the list into positive and negative subsections by default.
The particulars list can freely mix capabilities, prohibitions, and conditionals.

## Naming guidance

For new characters, draw inspiration from **silent cinema / mute cinema** names and screen personas.
Use names that feel immediate, memorable, and period-friendly.
A strong name should help the player picture the character before reading the sheet.

## Allowed character relationships

New characters can be:
- an alternative version of one of the Foxes
- a sister or other family variant with completely different particulars
- a family friend
- an acquaintance of the Foxes
- a helper brought in for one specific case
- another playable outsider who still feels natural in the setting

## Workflow for character creation or revision

1. Pick 2 or 3 archetypes or stereotypes to combine.
2. Decide how the character relates to the Foxes, if at all.
3. Choose a name and nickname with silent-cinema flavour.
4. Draft a motto and a short description that make the character easy to picture.
5. Write **5 to 8 Personal Particulars** as grounded, actionable statements.
6. Check that the particulars show both leverage and gaps.
7. Check that at least some particulars engage investigation, conflict, or escape — but do not force balance.
8. If building a full sheet, add play notes that tell the player how to lean into the character's flavour.
9. If the task includes Typst implementation, continue with the layout and QA workflow.

## Workflow for creating a new character sheet in Typst

1. Read `_leaflet-template.typ` and at least two existing files in `characters/`.
2. Build the character from archetypes first, not from empty mechanics slots.
3. Draft the character in plain language before writing Typst.
4. Convert the concept into `name`, `nickname`, `description`, `motto`, `particulars-items`, and `play-notes`.
5. Keep the Personal Particulars concrete and table-usable.
6. If the sheet should include art, draw the portrait with `scripts/portrait.py` so it matches the set (see `image-direction.md`).
7. Compile the new sheet.
8. Preview the PDF and check density, overflow, and readability.

## Final checks for character work

Before finishing, confirm:
- the character presents a vivid archetype
- the Personal Particulars are concrete and table-usable
- the sheet shows both leverage and limits
- the language is playable rather than generic
- the wording fits a crew that mixes brothers and sisters: "siblings", "family", "the others", never "the brothers" for the whole crew
- the result still feels like it belongs in The Four Foxes
