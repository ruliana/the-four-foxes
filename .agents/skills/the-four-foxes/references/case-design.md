# Case Design

Use this reference when creating or revising cases, case trifolds, node lists, clues, suspects, or media-inspired scenario material.

## What a case leaflet is for

A case leaflet is a **brief descriptive node handout for the GM**.

It is not the case board itself.
Do **not** explain how the nodes connect unless the user explicitly asks for that.
The leaflet should give the GM evocative material to connect during play.

## Fixed shape of a case

Every case file has: 3 seeds, 5 events, 3 powers, 5 people, 5 places, 5 objects. Every pin (event, power, person, place, object) is the same card, with a fixed gap between cards. Each power card ends with the other cases it appears in.

### The power pentagram

The five cases of an arc share five Powers. Each case has one home Power and hosts the home Powers of the two cases it is joined to on a five-pointed star. Every Power appears in exactly three cases. List the home Power first.

| Case | Home Power | Hosts |
|---|---|---|
| Thunder Over Pell Street | The Storm Court | The Deep Choir, The Black Reef Syndicate |
| The Ark Beneath the Sand | The Foreign Occult Bureau | The Black Reef Syndicate, The Mnemonic Market |
| The Glass Men of Bleak Arcade | The Mnemonic Market | The Foreign Occult Bureau, The Deep Choir |
| The Engine Beneath the Black Tide | The Deep Choir | The Storm Court, The Mnemonic Market |
| The Tournament at Black Reef | The Black Reef Syndicate | The Storm Court, The Foreign Occult Bureau |

A power card is identical in every case it appears in: what it is (its nature and who serves it), what it wants (its long-range goal), what it offers people (open to anyone, so any card can take it), and a rumour that hints at a card not on the board yet. Never place a power in the case: no per-case wants, signs, servants, or "drawn to" lists. Those fix connections before the board is built, and a per-case want points at the solution. Where a power touches the case is decided on the board. A new case must join the star without breaking the three-cases-per-power rule.

### Arcs

Cases come in arcs of five. Each arc is one setting with its own five-Power star. The site groups cases by arc and names each arc's inspirations (films, fairy tales); the leaflets never do.

- **Arc I, The Storm Season** (spring 1926, seeded from films): the table above.
- **Arc II, The Long Winter** (winter 1926, seeded from fairy tales): borrows two Powers from Arc I to join the arcs, the Storm Court and the Mnemonic Market. Each borrowed Power appears in three Arc II cases and leads in one of them, its anchor. On a borrowed Power card the crossover line names its Arc I home case first.

| Case (tale) | Leads with | Hosts |
|---|---|---|
| The Shortcut Through the Canal District (Red Riding Hood, figuratively) | The Storm Court (borrowed) | The Cornerstone Lodge, The House of Midnight |
| The Sleeper in the Little Bed (Goldilocks) | The Mnemonic Market (borrowed) | The House of Midnight, The Foundling Society |
| The House That Would Not Blow Down (Three Little Pigs) | The Cornerstone Lodge | The Foundling Society, The Storm Court |
| The Slipper Left at Midnight (Cinderella) | The House of Midnight | The Storm Court, The Mnemonic Market |
| The Sugar House in the Pines (Hansel and Gretel) | The Foundling Society | The Mnemonic Market, The Cornerstone Lodge |

Power cards live in `cases/_powers.typ`, one card per Power: what it is, what it wants, its offer, a rumour. A case lists its three Powers by name (`powers: (storm-court, deep-choir, black-reef-syndicate)`), home Power first; edit a Power there, never in a case file.

A new arc borrows two Powers from an earlier arc so the arcs can share one campaign.

### Settings and the Foxes' nationality

The Foxes travel the world, and nothing in the material says where they are from: they could be American, Canadian, English, or Australian. Never write a case, rule, or Power card from one nation's point of view: no "the country", "our shores", "abroad", or a home city for the agency. Local currency, police, and laws belong to the case's own setting, named or glossed as such.

Spread an arc's cases around the world, and pick some unusual settings. Current settings: Storm Season: New York's Chinatown, a desert city, Osaka, the northern sea lanes, a private island. Long Winter: Buffalo, Long Island, Harbin (Manchuria), North Karelia (Finland), Istanbul. Check each locale's 1926 facts (laws, currency, calendar, who lived there) before writing.

Each arc has a **gazetteer** leaflet, `cases/gazetteer-<arc>.typ`, built on `cases/_gazetteer.typ`: the world that season on the flap, then one entry per case's place (in 1926, who runs it, money, law, getting there, words) and travel times between them. Case leaflets carry no setting background; it goes in the gazetteer. When a case is added or moved, update its arc's gazetteer. A place a case leaves unnamed gets a suggested real region in its gazetteer entry, never in the case. Never name an arc's films or tales in a gazetteer.

### Card standard

About 50–70 words per card. A card never maps connections to other cards; the board does that. Every card must carry something the GM can use:

- **Person** — a name and trade; one concrete look (not a list); how they talk or move; what they seem to want right now; one thing they hold back, shown and not announced: a habit, a dodge, a contradiction, a detail that does not fit, a rumour. Do not write "will not say", and do not give two cards in a case the same kind of ending.
- **Place** — what usually goes on there; who is around; one strong sense; one thing to find or notice.
- **Object** — what it is, size and material; one traceable mark (maker, inscription, owner, damage); what people say about it, as rumour.
- **Event** — a full-sentence snapshot: who, where, what went wrong, what is left behind. No causes or chronology.

### Node oracle (optional)

`scripts/oracle.py` gives the components for a card, never its content, and keeps cards in one case from sharing one shape. Use it for any card that needs a push; skip it for the rest.

- `python3 .agents/skills/the-four-foxes/scripts/oracle.py person --case <case-slug>` prints one card spec (node types: person, place, object, event, power; `--count N` for several).
- Picks are dealt without repeats per case and saved in `.oracle/<case-slug>.json` (git-ignored); `reset --case <case-slug>` forgets them.
- `oracle.py check cases/<case>.typ` reports repetition in a finished leaflet: phrases on most cards, repeated sentence openers, every card ending the same way.
- Cards never stage how or when the foxes meet a node (no "found doing", no "when the foxes arrive"); the GM decides that in play.
- Cards leave open ends for the board: People show what they *seem* to want; Events leave unnamed people, objects or places; rumours hint at nodes not on the board yet.

Avoid the "four nouns, then three adjectives" formula ("Narrow, public, and perfect for…"). If a card would still work after swapping its case's setting words, it is too generic.

## Photo cards

Every case has a sheet of 15 photo cards for the players (`photo-cards/<case>-photo-cards.typ`): its 5 people, 5 places and 5 objects, each a picture and a name. The GM hands one over when the players first hear of that thing. Events and Powers get no card.

- When a person, place or object is added, renamed or visibly changed, update its card too.
- A picture never shows what the card text leaves open or what only a search reveals: a man whose face nobody agrees on is drawn from behind, a hidden door is left out.
- A picture shows at least one detail the text gives players to ask about: the missing earring, the cracked jars.
- Never add a prop the text doesn't have; players will read it as a clue. To show the size of something small, put it in a hand.

How to draw them is in `image-direction.md`.

## Never give away the answer

The tagline, summary, premise, seeds and card names state a situation and a contradiction. They never say who is behind it, what the strange thing is, or why it happens: nobody knows that when play begins, the GM included. The site repeats the tagline where players can read it. Let the cards carry evidence instead.

## Default jobs of case content

Case material in this project should usually provide:

- a strong case hook
- a short premise
- a few events
- a few powers or long-range forces
- brief node lists for people, places, and objects
- optionally, alternative seeds showing how different starting nodes create different cases

## Node writing rules

Keep nodes brief and usable.
Favor description over explanation.

### People

People should emphasize:
- appearance first
- presence, silhouette, and immediate read
- sometimes a hint of what they do or how they move through the world

Good:
- what they look like
- what kind of room they belong in
- one strong behavioral read

Avoid:
- long biographies
- hidden backstory dumps
- explicit connection mapping

### Places

Places should emphasize:
- tone
- atmosphere
- sensory read
- the social or emotional temperature of the location

Good:
- heat, smoke, rain, dust, echoes, light, crowd pressure
- whether a place feels public, intimate, exposed, defensive, decayed, false-safe, or watched

Avoid:
- tactical floorplan detail unless the user wants it
- long functional explanation

### Objects

Objects should emphasize:
- what they are
- what they look and feel like
- what makes them visually or materially distinct

Good:
- shape, weight, finish, script, age, damage, material, ornament

Avoid by default:
- explaining what the object does
- explaining what it is for
- explaining why everyone wants it

### Events

Events should be short snapshots of something that happened, is happening, or is about to happen.

Good event nodes usually feel like:
- a charged situation
- a public incident
- a discovery
- a transfer
- a ritual opening
- a death, theft, escape, or interruption

Avoid:
- full chronology
- causal explanation trees
- scene-by-scene summaries of the source material

### Powers

Powers should be written in terms of **what they are** and **what they want**.

Good power nodes answer:
- what long-range force is in play, and who serves it?
- what does it want, in the long run, across every case?
- what does it offer people, and what is the catch?
- what rumour about it points at something not on the board yet?

They never say where or how the power shows up in this case.

Avoid:
- too much lore
- too many named sub-factions unless necessary

## Case leaflets inspired by existing media

When adapting a film, novel, comic, myth, or other source:

- never name the source film, novel, or work in the leaflet itself; inspirations go on the site only
- omit original character names unless the user explicitly wants them
- capture the **case energy**, not the exact plot
- keep what is useful for play: motives, locations, objects, tensions, event types, and mood
- replace source elements that are memorable in the film but weak as playable nodes
- feel free to diverge hard if the case works better that way

The goal is not faithful retelling.
The goal is a **good Four Foxes case** that draws inspiration from the source.

## What to replace when adapting

Prefer replacing source elements that are:
- iconic on screen but weak in play
- redundant with stronger nodes already present
- geographically distant without adding new play value
- visually memorable but structurally irrelevant

A replacement should usually be:
- easier to use at the table
- easier to connect to multiple other nodes
- stronger in tone or pressure
- more useful for pursuit, investigation, negotiation, or escape

## Seeds and divergence

A strong case can support several very different seeds.

When useful, add an **Other Seeds** section to demonstrate that:
- the same material can begin from different node combinations
- one seed may resemble the source inspiration
- others may produce very different cases

This is especially useful when the case is inspired by a well-known film, because it reminds the reader that the case board procedure matters more than the source plot.

### Good seed examples should

- name exactly three starting nodes
- give a one- or two-sentence description of the kind of case that seed produces
- make the differences between seeds feel real, not cosmetic

At least one alternative seed should create a substantially different case shape.

## Tone for Four Foxes cases

Default tone should feel like some mixture of:
- pulp adventure
- hard-boiled investigation
- occult dread
- old institutions under strain
- material reality pressed against myth

Even when the case is adventurous, keep one foot in unease.

## Case leaflet layout guidance

For compact trifolds, good panel splits include:

### Split A
- cover
- premise / tone / events / powers
- other seeds
- people
- places
- objects

### Split B
- cover
- premise / tone / powers
- events
- people
- places
- objects

Choose the split that scans best at print size.

## Styling guidance for case nodes

For case leaflets, default to **elegant period presentation** over boxed UI.

Prefer:
- small caps or display headings
- thin rules
- open spacing
- restrained ornament
- text that feels like a 1920s printed handout

Avoid by default:
- heavy boxes around every node
- modern card-grid styling
- dense UI-like containers

Boxes may still be appropriate for diagrams, examples, or special callouts — just not as the default node style.

## Workflow for creating or revising a case leaflet

1. Identify the playable core of the case.
2. Decide whether the case is original or inspired by existing media.
3. If inspired, strip away source-specific names unless the user wants them.
4. List candidate nodes under People, Places, Objects, Events, and Powers.
5. Cut weak or redundant nodes.
6. Rewrite each node to match its proper style:
   - People = appearance and presence
   - Places = tone and atmosphere
   - Objects = what it is
   - Events = charged snapshot
   - Powers = goal
7. If the adaptation comes from a known source, consider adding **Other Seeds** with one source-adjacent seed and at least one divergent seed.
8. If implementing in Typst, keep the layout printer-friendly and easy to scan.
9. Compile and preview both pages.

## Final checks for cases

Before finishing, confirm:
- the leaflet is not secretly explaining the connection map
- the nodes feel brief and playable
- the events feel like strong pressure points
- the powers are goal-driven
- the case works even if it diverges from its inspiration
- any alternative seeds produce meaningfully different cases
- the document still scans quickly when rendered
