// Shared pieces for the one-page GM sheets (not trifolds): the Scene Maker,
// the Scene Card and the Case Pressure Sheet.
//
// A sheet is one landscape page per side on the format's paper. Every print
// format (see ../_print.typ) gives the same pages on its paper size:
// double-sided formats print them back to back (flip on short edge),
// single-sided formats print each page on its own sheet.

#import "../_style.typ": *

#let palette = make-palette(
  accent:      rgb("6a5637"),
  dark-accent: rgb("4f3c28"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette
#let sheet-kit = kit(palette)
#let (deco-rule, typed, agency-mark, callout) = sheet-kit

#let (paper-short, paper-long) = print-spec.paper

// Landscape page on the format's paper.
#let sheet-setup(margin: (x: 8mm, y: 7mm), body) = {
  set page(width: paper-long, height: paper-short, margin: margin)
  set text(font: body-font, fill: text-col, size: 7pt, lang: "en")
  set par(leading: 0.5em)
  set strong(delta: 300)
  show strong: set text(fill: dark-accent)
  body
}

// Title row: agency mark + kicker, deco title, italic tagline.
#let sheet-header(title, tagline, kicker: [GAME MASTER · REFERENCE]) = {
  grid(
    columns: (1fr, auto, 1fr),
    align: (left + horizon, center + horizon, right + horizon),
    column-gutter: 4mm,
    {
      agency-mark(size: 7mm)
      h(2mm)
      box(baseline: -0.6mm, stack(spacing: 2.2mm,
        typed([THE FOUR FOXES DETECTIVE AGENCY], size: 6.4pt, fill: dark-accent, tracking: 1.5pt),
        typed(kicker, size: 5.6pt, tracking: 1.5pt),
      ))
    },
    text(font: deco-font, size: 19pt, fill: dark-accent, tracking: 1.2pt)[#upper(title)],
    align(right, text(font: display-font, size: 8.6pt, fill: dim, style: "italic", tagline)),
  )
  v(-1.5mm)
  deco-rule()
  v(1.2mm)
}

#let sheet-footer(left-text, right-text) = grid(
  columns: (1fr, auto),
  typed(left-text, size: 5.6pt, fill: footer-dim, tracking: 0.5pt),
  typed(upper(right-text), size: 5.6pt, fill: footer-dim, tracking: 1.1pt),
)

// Small folder-tab head, for sheet sections.
#let tab-head(title, color: accent, icon-name: none) = block(width: 100%, above: 0.9em, below: 0.5em, breakable: false, {
  box(
    fill: color,
    inset: (x: 0.55em, top: 0.3em, bottom: 0.22em),
    radius: (top-left: 2pt, top-right: 2pt),
    text(font: deco-font, size: 7.6pt, fill: white, tracking: 1pt)[
      #if icon-name != none { icon(icon-name, white, size: 0.95em, paper: color); h(0.3em) }
      #upper(title)
    ],
  )
  v(0pt, weak: true)
  line(length: 100%, stroke: 1pt + color)
})

// A pencil line to write on, with an optional typed label in front.
#let write-line(label: none, height: 5.2mm) = block(width: 100%, height: height, above: 0pt, below: 0pt,
  align(bottom, grid(
    columns: if label != none { (auto, 1fr) } else { (1fr,) },
    column-gutter: 1.2mm,
    align: bottom,
    ..if label != none { (typed(upper(label), size: 5.8pt, fill: dark-accent, tracking: 1pt),) },
    move(dy: 0.6mm, line(length: 100%, stroke: (paint: accent.lighten(40%), thickness: 0.5pt, dash: "dotted"))),
  )))

// Empty tick box.
#let tick(size: 2.6mm, color: accent) = box(width: size, height: size, stroke: 0.6pt + color, baseline: 0.4mm)

// ── The Foxes and their Particulars ──────────────────────────────────────────
// Short labels, numbered 1–27 in this order. Sisters share their brother's
// Particulars (Molly smokes cigarettes, Moe cigars: "while smoking").
// If a Particular changes in characters/, change its label here, and check
// the pairings and traps on the back of the Scene Maker.

#let foxes = (
  (
    names: "Moe · Molly",
    short: "Moe",
    accent: rgb("8b673c"),
    items: (
      "Can’t win a fight unless a sibling is in danger",
      "Can’t lose to a human if a sibling is in danger",
      "A slap clears a sibling’s fear or daze",
      "Immune to fear while smoking",
      "Senses danger and the supernatural",
      "A small flame in the hands",
      "Shoots like a drunken raccoon",
    ),
  ),
  (
    names: "Larry · Mary",
    short: "Larry",
    accent: rgb("5b6941"),
    items: (
      "Knows ancient history and artifacts",
      "Beats two or three humans bare-handed",
      "Never misses, given time to aim",
      "Ropes, gaps, walls: only a dead end stops",
      "Can’t convince, coerce or intimidate",
      "Can’t lie convincingly",
    ),
  ),
  (
    names: "Sam · Samantha",
    short: "Sam",
    accent: rgb("566b82"),
    items: (
      "Sober, given time: finds the odd thing",
      "Sober, given time: reads what just happened",
      "Sober: spots lies and feelings",
      "Wins close combat drunk or armed",
      "Improvised weapons break after one use",
      "Drunk: jumps, climbs, escapes anyone",
      "Sober: escapes too, but badly hurt",
    ),
  ),
  (
    names: "Lester · Lisa",
    short: "Lester",
    accent: rgb("8a5556"),
    items: (
      "Given time, talks anyone into anything",
      "Lies better than the truth",
      "Can’t win a fight",
      "Talks any foe into hesitating",
      "Olympic sprint when life is at risk",
      "Disguises as anyone seen closely",
      "Senses danger when behind someone",
    ),
  ),
)

// Flat list: (number, label, pair index).
#let particulars = {
  let out = ()
  for (g, fox) in foxes.enumerate() {
    for label in fox.items { out.push((out.len() + 1, label, g)) }
  }
  out
}

// Colour of Particular n.
#let p-color(n) = foxes.at(particulars.at(n - 1).at(2)).accent

// A Particular number in its fox's colour, as a small deco numeral.
#let pnum(n, size: 6.4pt) = text(font: deco-font, size: size, fill: p-color(n).darken(20%),
  top-edge: "cap-height", bottom-edge: "baseline")[#n]

// "12 × 21" with each number in its fox's colour.
#let cross(a, b, size: 7pt) = box[#pnum(a, size: size)#text(fill: dim, size: size)[ × ]#pnum(b, size: size)]

// The four currencies, with the leaflet icons.
#let currencies = (
  (key: "time",     name: "Time"),
  (key: "position", name: "Position"),
  (key: "exposure", name: "Exposure"),
  (key: "damage",   name: "Damage"),
)
#let cur-icon(key, size: 1em, color: accent) = icon(key, color, size: size)
