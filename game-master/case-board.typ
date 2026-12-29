// Case Board Leaflet — The Four Foxes, 1926
// The Case Board: how a case grows and gets solved
//
// Print formats, fold instructions and panel geometry live in ../_print.typ.
//
// Page 1 — outside:  FLAP: running a case | BACK: agency mark + verses | COVER: title + the board
// Page 2 — inside:   PINS + seed shapes | YOUR BOARD + when to pin / string + limits | EXAMPLE + twists

#import "../_style.typ": *

// ── Palette ──────────────────────────────────────────────────────────────────

#let palette = make-palette(
  accent:      rgb("375c58"),
  dark-accent: rgb("253e3b"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette

#show: page-setup.with(palette)
#let (
  hrule, deco-rule, section-head, note-item, rule-item, step-item, numbered-item, callout,
  icon-row, typed, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
) = kit(palette)
// This leaflet uses the tighter case-style bullet gap.
#let note-item = note-item.with(gap: 0.22em)

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = cover-frame(panelled(
  {
    align(center)[
      #cover-kicker()
      #v(0.4em)
      #cover-title(("The Case", "Board"), max-size: 24pt, gap: 0.15em, tracking: 1pt)
      #v(0.5em)
      #deco-rule(length: 60%)
      #v(0.5em)
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Pins, string, and the GM's secrets."]
      #v(0.9em)
      // A tiny board: three pins, two strings.
      #box(width: 46mm, height: 24mm, {
        let pin-at(x, y) = place(top + left, dx: x - 2.2mm, dy: y - 4.2mm, icon("pin", accent, size: 4.4mm))
        let string(x1, y1, x2, y2) = place(top + left, line(start: (x1, y1), end: (x2, y2), stroke: 0.9pt + accent))
        place(top + left, rect(width: 100%, height: 100%, fill: manila, stroke: 0.6pt + accent, radius: 1pt))
        string(9mm, 7mm, 35mm, 9mm)
        string(9mm, 7mm, 21mm, 19mm)
        pin-at(9mm, 7mm)
        pin-at(35mm, 9mm)
        pin-at(21mm, 19mm)
        place(top + left, line(start: (21mm, 19mm), end: (40mm, 20mm), stroke: (paint: accent, thickness: 0.7pt, dash: "dashed")))
      })
    ]
    v(0.9em)
    [
      #set text(size: 8.4pt)
      #set par(leading: 0.5em, justify: true)
      Every case grows on a board that only the GM sees: people, places,
      objects, events, and powers, pinned up and joined by string. It starts
      with three pins. It grows every time the foxes dig.

      #v(0.45em)

      Nobody knows the answer when play begins — not the players, not the
      GM. As the strings pile up, the board starts to point somewhere. Then
      the GM settles the truth in secret, and the foxes have to find it.

      #v(0.45em)

      The players keep their own notes, any way they like. The board is
      where the GM keeps what is true.
    ]
  },
  [The Four Foxes Detective Agency · 1926],
))

// Page 1 · centre column ─── BACK
#let panel-back-cover = panelled(
  back-cover-verses("The Four Foxes", (
    [_Nobody wrote the ending._],
    [_Every string is a fact._\
        _Every fact rules something out._\
        _The truth is found in the strings_\
        _before anyone knows it is there._],
    [_What you were told stays told._\
        _The case does not wait for you._],
  )),
  [Diceless Roleplaying · 1926],
)

// Page 1 · left column ─── FLAP: RUNNING A CASE
#let panel-process = panelled(
  {
    set text(size: 8.75pt)
    section-head("Running a Case")

    numbered-item(1, [*Seed.* Pin three things — a seed from a case leaflet, or your own. String two of them; the third is the first loose end: a pin with no strings. Tell the players all of it.], gap: 0.1em)

    v(0.1em)
    numbered-item(2, [*Dig.* The foxes follow leads in the story. What they hear of goes on as a pin. What they investigate gives a string. See inside.], gap: 0.1em)

    v(0.1em)
    numbered-item(3, [*Push back.* When the foxes pay a cost or the scene stalls, the case moves without them: add one pin or one string, never both. Events work best — a theft, a death, a warning. Always telegraph it: a threat nobody notices is not a threat.], gap: 0.1em)

    v(0.1em)
    numbered-item(4, [*Settle.* When you can name a who, what, and why that fits every string you have told, settle the truth in secret — or the twist behind it. From then on, new strings lead toward it.], gap: 0.1em)

    v(0.1em)
    numbered-item(5, [*Solve.* When the players name who, what, and why and it matches the truth, the case is solved. A wrong accusation is a cost: the real culprit gets a move.], gap: 0.1em)

    v(0.1em)
    numbered-item(6, [*Close.* The foxes act on the truth: confront, expose, prevent.], gap: 0.1em)

    section-head("Strings Are Facts")
    [Label every string with how two pins relate: _hired_, _fears_, _owns_, _witnessed_, _is hiding from_. Keep labels true but partial: _witnessed_ leaves room for a twist; _stabbed_ does not.]
    callout(label: "The one hard rule", [Once you tell the players a string, it is true and stays true. Strings you have not told yet are yours to change. Anything you invent must fit every string they have heard.])
    callout(label: "When someone lies", [People lie; strings never do. The foxes catch a lie by talking, or when it contradicts a string. Do not make it too convincing: the best lies are truths and half-truths.])
  },
  [Running a Case · Strings Are Facts],
)

// Page 2 · left column ─── PINS + SEED SHAPES
#let panel-nodes = panelled(
  {
    section-head("Pins", icon-name: "pin")
    icon-row("person", "People", [Anyone who acts, knows, or wants something. Human or otherwise.], size: 1.7em)
    icon-row("place", "Places", [Anywhere that matters: a scene, a meeting point, a hiding spot.], size: 1.7em)
    icon-row("object", "Objects", [Anything physical that connects two or more threads.], size: 1.7em)
    icon-row("event", "Events", [Something that happened, or is about to. The backbone of reconstruction.], size: 1.7em)
    icon-row("power", "Powers", [Large forces with long-term goals: a cult, a foreign interest, something ancient. They persist across cases; their footprint may be all the players ever see.], size: 1.7em)

    section-head("Seed Shapes")
    [Any three pins of any type can seed a case — Powers included. Named shapes to reach for fast:]
    v(0.2em)
    let shape(name, recipe, gloss) = callout(label: name, {
      set text(size: 8.3pt)
      text(font: typed-font, size: 7.2pt, fill: dark-accent, tracking: 0.6pt, upper(recipe))
      linebreak()
      text(style: "italic", fill: dim, gloss)
    })
    shape("Classic Mystery", "Person + Place + Event", ["Someone was somewhere when something happened."])
    shape("Hunt", "Person + Place + Object", ["Someone, somewhere, and the thing they are after."])
    shape("Tension", "Person + Person + Object", ["Two people want the same thing — or want it gone. The object can be a pure McGuffin: what it is matters less than who wants it."])
  },
  [Pins · Seed Shapes · The Four Foxes],
)

// Page 2 · centre column ─── WHEN TO PIN, WHEN TO STRING
#let panel-grow = panelled(
  {
    section-head("Your Board", icon-name: "lens")
    [Only you see the board. Pin what the case needs: the cards in its case leaflet, plus anyone the players decide matters. Leave the rest out. The players' theories may turn out true on the board, or not.]

    section-head("When to Pin", icon-name: "pin")
    note-item[*The first time the players hear of something,* pin it, with no strings: a name in a letter, a rumour in a bar, the stranger an event card leaves unnamed.]
    note-item[*Heard of during an investigation?* It still goes on unconnected — unless a string fits the story.]

    section-head("When to String", icon-name: "string")
    note-item[*When the foxes investigate a pin* — go there, examine it, or ask someone about it — tell them a string: how that pin connects to another, or how two others connect.]
    note-item[*A pin with two strings is full,* unless a third makes sense. Investigating a full pin pins something new instead, unconnected.]
    note-item[*Each way of looking gives one clue, or nothing.* A search, a question, a Particular: one pin or one string at most. A method with nothing to work on finds nothing — old-things lore where nothing is old.]
    note-item[*When a pin has given its all,* say so plainly: there is nothing else to find here, however hard they look. That is your call, not a count of strings. It keeps the case moving.]
    note-item[*Particulars* find what is there: a pin or a string. Reading a place gives events; reading a person gives people and motives; knowing old things gives objects and places. Sensing the occult pins something unnamed — what it is comes later.]

    section-head("Board Limits")
    rule-item[*Strings per pin: 2.* Three only when it makes sense. The limit holds at either end of a string.]
    rule-item[*Loose ends: 0–2.* A loose end is a pin with no strings. Never three: at the limit, a new pin goes on already strung.]
  },
  [Your Board · When to Pin · When to String · Limits],
)

// Page 2 · right column ─── EXAMPLE + TWISTS
#let beat(n, story, board, why) = numbered-item(n, stack(
  spacing: 0.62em,
  story,
  par(justify: false, text(font: typed-font, size: 6.9pt, fill: dark-accent, tracking: 0.3pt)[#board]),
  text(size: 7.6pt, fill: dim, style: "italic")[#why],
), gap: 0.45em)

#let panel-using = panelled(
  {
    section-head("Example", icon-name: "pin")
    set text(size: 8.4pt)
    beat(1, [*Seed:* Viktor Slade, Pier 17, and the Break-in.], [Viktor — was seen at → Pier 17. The Break-in is loose.], [Three pins, two strung, all told to the players.])
    beat(2, [The foxes ask a dock hand about the break-in. He saw Viktor watching it from the pier, and a woman, Rose Kwan, asked him the same questions yesterday.], [Viktor — witnessed → the Break-in. Pin Rose Kwan, no strings.], [Asking about a pin investigates it: a string. Rose is heard of for the first time: a pin.])
    beat(3, [Sam searches Pier 17. Behind a shed door, a lease in Rose Kwan's name.], [Rose Kwan — rents a shed on → Pier 17.], [A Particular gives a string. Rose is no longer loose.])
    beat(4, [The foxes argue in the rain. Smoke rises over the harbour.], [Push back: pin the Fire at the Warehouse. Loose.], [One pin, no string, and the smoke telegraphs it.])
    beat(5, [They search Viktor's room. He is full, so they find something new: a pawn ticket.], [Pin the Pawn Ticket, no strings.], [Viktor already has two strings. Two loose ends now: the next new pin goes on strung.])

    section-head("Twists")
    [Strings say what is true, never all that is true. That gap is where twists live. A twist must fit every string the players have heard.]
    v(0.28em)
    note-item[*The truth behind the truth* — the culprit was someone's tool. String them to a Power.]
    note-item[*Everyone did it* — every person on the board had a hand in it.]
    note-item[*Nobody meant it* — every step was a fair one. Together they made the disaster.]
    note-item[*The friend* — the most helpful pin is strung to the culprit.]
    note-item[*The staged victim* — the event was arranged by the one it happened to.]
    note-item[*The long game* — this case is one move in a scheme that spans many.]
  },
  [Example · Twists · The Four Foxes],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-process,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-nodes, panel-grow, panel-using),
)
