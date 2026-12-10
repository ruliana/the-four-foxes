// Case Board Leaflet — The Four Foxes, 1926
// The Case Board: how a case grows and gets solved
//
// PRINT INSTRUCTIONS
// ──────────────────
// 1. Print page 1 on one side of an A4 sheet (landscape).
// 2. Print page 2 on the reverse side (flip along the long edge).
// 3. Fold: right third folds in first, then left third folds over it.
//
// Page 1 — outside faces (left → right when sheet is flat):
//
//   ┌───────────────┬──────────────────────────┬───────────────┐
//   │  BACK COVER   │  RUNNING A CASE          │  COVER        │
//   │  nobody wrote │  seed · dig · push back  │  title +      │
//   │  the ending   │  settle · solve · close  │  the board    │
//   └───────────────┴──────────────────────────┴───────────────┘
//
// Page 2 — inside faces (left → right when sheet is flat):
//
//   ┌───────────────────┬──────────────────────┬──────────────────────┐
//   │  PINS             │  HOW THE BOARD GROWS │  THE GM'S NOTEBOOK   │
//   │  + seed shapes    │  three ways · limits │  twists ·            │
//   │                   │  + example           │  between cases       │
//   └───────────────────┴──────────────────────┴──────────────────────┘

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
#let (hrule, section-head, note-item, rule-item, step-item, panelled, cover-kicker, cover-title, back-cover-verses) = kit(palette)
// This leaflet uses the tighter case-style bullet gap.
#let note-item = note-item.with(gap: 0.22em)

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = panelled(
  {
    align(center)[
      #cover-kicker()
      #cover-title(("The Case", "Board"), size: 17pt, gap: 0.1em)
      #v(0.4em)
      #hrule(length: 72%, weight: 0.5pt)
      #v(0.55em)
      #text(size: 8.15pt, fill: dim, style: "italic")["Pins, string, and a notebook of secrets."]
      #v(0.55em)
      #hrule(length: 40%, weight: 0.4pt)
    ]
    v(0.9em)
    [
      #set text(size: 8.25pt)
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
)

// Page 1 · left column ─── BACK COVER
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

// Page 1 · centre column ─── RUNNING A CASE
#let panel-process = panelled(
  {
    section-head("Running a Case")

    step-item("1. Seed.")[Pin three things — a seed from a case leaflet, or your own. String two of them; the third is the first loose end.]

    v(0.1em)
    step-item("2. Dig.")[The foxes investigate in the story. Every lead they follow reveals one of your hidden strings, pins something new, or strings two pins together.]

    v(0.1em)
    step-item("3. Push back.")[When the foxes pay a cost or the scene stalls, the case moves without them: pin an event — a theft, a death, a warning — and string it to the board.]

    v(0.1em)
    step-item("4. Settle.")[Once the board points somewhere — often at the first crossroads — decide the truth in secret, or the twist behind it: who, what, and why. It must fit every string. From then on, new strings lead toward it.]

    v(0.1em)
    step-item("5. Solve.")[When the players name who, what, and why and it matches the truth, the case is solved. A wrong accusation is a cost: the real culprit gets a move.]

    v(0.1em)
    step-item("6. Close.")[The foxes act on the truth: confront, expose, prevent. Pins that still have weight — a Power, a survivor, a loose end — seed the next case.]

    section-head("Strings Are Facts")
    [Label every string with how two pins relate: _hired_, _fears_, _owns_, _witnessed_, _is hiding from_. Once written — on the board or in your notebook — a string is true and stays true. Anything you invent later must fit every string.]
  },
  [Running a Case · Strings Are Facts],
)

// Page 2 · left column ─── PINS + SEED SHAPES
#let panel-nodes = panelled(
  {
    section-head("Pins")
    note-item[*People* — anyone who acts, knows, or wants something. Human or otherwise.]
    note-item[*Places* — anywhere that matters: a scene, a meeting point, a hiding spot.]
    note-item[*Objects* — anything physical that connects two or more threads.]
    note-item[*Events* — something that happened, or is about to. The backbone of reconstruction.]
    note-item[*Powers* — large forces with long-term goals. A cult, a foreign interest, something ancient. They persist across cases, and their footprint may be all the players ever see.]

    section-head("Seed Shapes")
    [Any three pins of any type can seed a case — Powers included. Named shapes to reach for fast:]
    v(0.3em)

    align(center)[#hrule(length: 80%, weight: 0.4pt)]
    v(0.2em)
    [*Classic Mystery* — Person + Place + Event]
    [#set text(size: 8.1pt, style: "italic", fill: dim)
    "Someone was somewhere when something happened."]
    v(0.3em)

    align(center)[#hrule(length: 80%, weight: 0.4pt)]
    v(0.2em)
    [*Hunt* — Person + Place + Object]
    [#set text(size: 8.1pt, style: "italic", fill: dim)
    "Someone, somewhere, and the thing they are after."]
    v(0.3em)

    align(center)[#hrule(length: 80%, weight: 0.4pt)]
    v(0.2em)
    [*Tension* — Person + Person + Object]
    [#set text(size: 8.1pt, style: "italic", fill: dim)
    "Two people want the same thing — or want it gone. The object can be a pure McGuffin: what it is matters less than who wants it."]
    v(0.3em)

    align(center)[#hrule(length: 80%, weight: 0.4pt)]
    v(0.2em)
    [*Continuity* — Pin from a past case + two new pins]
    [#set text(size: 8.1pt, style: "italic", fill: dim)
    "A thread from before returns in a new form."]
    v(0.2em)
    align(center)[#hrule(length: 80%, weight: 0.4pt)]
  },
  [Pins · Seed Shapes · The Four Foxes],
)

// Page 2 · centre column ─── HOW THE BOARD GROWS
#let panel-grow = panelled(
  {
    section-head("How the Board Grows")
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
    section-head("The GM's Notebook")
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
  outside: (panel-back-cover, panel-process, panel-cover),
  inside:  (panel-nodes, panel-grow, panel-using),
)
