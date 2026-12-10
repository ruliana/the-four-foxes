// Case Board Leaflet — The Four Foxes, 1926
// The Case Board: how a case grows and gets solved
//
// Print/fold instructions and panel geometry live in ../_style.typ (`trifold`).
//
// Page 1 — outside:  FLAP: running a case | BACK: agency mark + verses | COVER: title + the board
// Page 2 — inside:   PINS + seed shapes | HOW THE BOARD GROWS + limits + example | THE GM'S NOTEBOOK + twists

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
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Pins, string, and a notebook of secrets."]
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
      Every case is pinned to a board on the table, in plain sight: people,
      places, objects, and events, joined by string. It starts with three
      pins. It grows every time the foxes dig.

      #v(0.45em)

      Nobody knows the answer when play begins — not the players, not the
      GM. As the strings pile up, the board starts to point somewhere. Then
      the GM settles the truth in secret, and the foxes have to find it.

      #v(0.45em)

      The GM keeps a second board in a private notebook, always a few
      strings ahead. The public one shows what the foxes know. The private
      one shows what is waiting for them.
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
    [_The board remembers what you found._\
        _The case does not wait for you._],
  )),
  [Diceless Roleplaying · 1926],
)

// Page 1 · left column ─── FLAP: RUNNING A CASE
#let panel-process = panelled(
  {
    set text(size: 8.75pt)
    section-head("Running a Case")

    numbered-item(1, [*Seed.* Pin three things — a seed from a case leaflet, or your own. String two of them; the third is the first loose end.], gap: 0.1em)

    v(0.1em)
    numbered-item(2, [*Dig.* The foxes investigate in the story. Every lead they follow reveals one of your hidden strings, pins something new, or strings two pins together.], gap: 0.1em)

    v(0.1em)
    numbered-item(3, [*Push back.* When the foxes pay a cost or the scene stalls, the case moves without them: pin an event — a theft, a death, a warning — and string it to the board.], gap: 0.1em)

    v(0.1em)
    numbered-item(4, [*Settle.* Once the board points somewhere — often at the first crossroads — decide the truth in secret, or the twist behind it: who, what, and why. It must fit every string. From then on, new strings lead toward it.], gap: 0.1em)

    v(0.1em)
    numbered-item(5, [*Solve.* When the players name who, what, and why and it matches the truth, the case is solved. A wrong accusation is a cost: the real culprit gets a move.], gap: 0.1em)

    v(0.1em)
    numbered-item(6, [*Close.* The foxes act on the truth: confront, expose, prevent. Pins that still have weight — a Power, a survivor, a loose end — seed the next case.], gap: 0.1em)

    section-head("Strings Are Facts")
    [Label every string with how two pins relate: _hired_, _fears_, _owns_, _witnessed_, _is hiding from_.]
    callout(label: "The one hard rule", [Once written — on the board or in your notebook — a string is true and stays true. Anything you invent later must fit every string.])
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
    shape("Continuity", "Past pin + two new pins", ["A thread from before returns in a new form."])
  },
  [Pins · Seed Shapes · The Four Foxes],
)

// Page 2 · centre column ─── HOW THE BOARD GROWS
#let panel-grow = panelled(
  {
    section-head("How the Board Grows", icon-name: "string")
    note-item[*Investigation* — the foxes go somewhere, ask someone, examine something. Answer with a string to a pin already on the board when you can; pin something new when you can't. It costs what the story costs: time, exposure, position.]
    note-item[*Particulars* — when a Particular finds something out, it always yields a string. Each pulls its own kind of thread: reading a place gives events, reading a person gives people and motives, sensing the occult gives Powers, knowing old things gives objects and places.]
    note-item[*Pressure* — paid costs and stalled scenes pin events. The case does not wait.]

    section-head("Board Limits")
    rule-item[*Loose ends: 0–2.* Too many and the case loses its shape.]
    rule-item[*Strings per pin: 1–2.* Three is a crossroads. Four never happens.]
    rule-item[*When pins are full,* pin a new loose end.]

    section-head("Example")
    let _nw = 32mm
    let _nh = 9mm
    let _gh = 16mm
    let _gv = 10mm
    let _paper = rgb("f2f0ee")

    let _n(t, nm) = block(width: _nw + 0.8mm, height: _nh + 0.8mm)[
      #place(top + left, dx: 0.45mm, dy: 0.35mm)[
        #box(
          width: _nw,
          height: _nh,
          fill: _paper,
          stroke: 0.28pt + dark-accent,
          radius: 1.9pt,
        )[]
      ]
      #place(top + left, dx: 0mm, dy: 0mm)[
        #box(
          width: _nw,
          height: _nh,
          fill: none,
          stroke: 0.42pt + dark-accent,
          radius: 1.35pt,
        )[]
      ]
      #place(top + left, dx: 2.2mm, dy: 1.05mm)[
        #text(size: 5.8pt, fill: dim, tracking: 0.7pt)[#upper(t)]
        #linebreak()
        #text(size: 7.8pt, fill: text-col)[#nm]
      ]
    ]
    let _f(t, nm) = block(width: _nw + 0.8mm, height: _nh + 0.8mm)[
      #place(top + left, dx: 0.45mm, dy: 0.35mm)[
        #box(
          width: _nw,
          height: _nh,
          fill: white,
          stroke: (paint: dim, dash: "dashed", thickness: 0.24pt),
          radius: 1.9pt,
        )[]
      ]
      #place(top + left, dx: 0mm, dy: 0mm)[
        #box(
          width: _nw,
          height: _nh,
          fill: none,
          stroke: (paint: dim, dash: "dashed", thickness: 0.42pt),
          radius: 1.35pt,
        )[]
      ]
      #place(top + left, dx: 2.2mm, dy: 1.05mm)[
        #text(size: 5.8pt, fill: dim, tracking: 0.7pt)[#upper(t)]
        #linebreak()
        #text(size: 7.8pt, fill: dim)[#nm]
      ]
    ]
    let _lbl(s) = text(size: 6.2pt, fill: dim, style: "italic")[#s]

    block(height: _nh * 2 + _gv + 2mm, width: 100%)[
      #place(top + left, dx: 0mm,        dy: 0mm)[#_n("person", "Viktor Slade")]
      #place(top + left, dx: _nw + _gh,  dy: 0mm)[#_n("place",  "Pier 17")]
      #place(top + left, dx: 0mm,        dy: _nh + _gv)[#_n("event",  "The Break-in")]
      #place(top + left, dx: _nw + _gh,  dy: _nh + _gv)[#_f("person", "Rose Kwan")]

      // H connection: Viktor Slade → Pier 17
      #place(top + left, dx: _nw - 0.2mm, dy: _nh / 2 + 0.15mm)[
        #line(length: _gh + 0.6mm, stroke: 0.36pt + dim)
      ]
      #place(top + left, dx: _nw + 0.35mm, dy: _nh / 2 - 0.15mm)[
        #line(length: _gh - 0.9mm, stroke: 0.22pt + dim)
      ]
      #place(top + left, dx: _nw + 1.5mm, dy: _nh / 2 - 3.8mm)[
        #_lbl[was seen at]
      ]

      // V connection: Viktor Slade → The Break-in
      #place(top + left, dx: _nw / 2 + 0.15mm, dy: _nh)[
        #line(start: (0pt, 0pt), end: (0pt, _gv + 0.35mm), stroke: 0.36pt + dim)
      ]
      #place(top + left, dx: _nw / 2 - 0.2mm, dy: _nh + 0.3mm)[
        #line(start: (0pt, 0pt), end: (0pt, _gv - 0.65mm), stroke: 0.22pt + dim)
      ]
      #place(top + left, dx: _nw / 2 + 1.5mm, dy: _nh + _gv / 2 - 2mm)[
        #_lbl[witnessed]
      ]
    ]

    v(0.2em)
    align(center)[
      #text(size: 6.2pt, fill: dim, style: "italic")[dashed = loose end]
    ]
  },
  [How the Board Grows · Limits · Example],
)

// Page 2 · right column ─── READING THE BOARD
#let panel-using = panelled(
  {
    section-head("The GM's Notebook", icon-name: "lens")
    [Keep a private copy of the board. When a pin appears, pencil in one or two strings the players have not found, to pins already on the board. The foxes hear that something happened to the relic; you already know who on the board took it. Investigation reveals your hidden strings first. When the players catch up, write the next ones.]
    v(0.32em)
    rule-item[*Stay a few strings ahead.* Hidden strings are facts waiting to be found.]
    rule-item[*Prefer old pins.* When threads land on the same pin, the case feels plotted.]
    rule-item[*Before you settle,* keep many stories possible. *After,* lead toward one.]

    section-head("Twists")
    [Strings say what is true, never all that is true. That gap is where twists live. A twist must fit every string the players have found.]
    v(0.28em)
    note-item[*The truth behind the truth* — the culprit was someone's tool. String them to a Power.]
    note-item[*Everyone did it* — every person on the board had a hand in it.]
    note-item[*Nobody did it* — every suspicious string has an innocent reason.]
    note-item[*The friend* — the most helpful pin is strung to the culprit.]
    note-item[*The staged victim* — the event was arranged by the one it happened to.]
    note-item[*The long game* — this case is one move in a scheme that spans many.]

    section-head("Between Cases")
    [Pins with weight left — a Power, a survivor, a loose end — seed the next case.]
  },
  [The GM's Notebook · Twists · Between Cases],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-process,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-nodes, panel-grow, panel-using),
)
