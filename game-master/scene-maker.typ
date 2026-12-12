// The Scene Maker — one-sheet GM reference
//
// Every Particular of the Foxes on both axes of one blank matrix. Pick two
// Particulars; where their row and column cross, mark a scene idea.
//
// Not a trifold: one landscape page.
// Every print format (see ../_print.typ) gives the same single page on its
// paper size; the single-sided formats need no special folding.
//
// The sisters share their brothers' Particulars (Molly smokes cigarettes,
// Moe cigars; the label says "smoking"), so each pair is one block of rows.
// If a Particular changes in characters/, change its short label here too.

#import "../_style.typ": *

#let palette = make-palette(
  accent:      rgb("6a5637"),
  dark-accent: rgb("4f3c28"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette
#let (deco-rule, typed, agency-mark) = kit(palette)

// ── The Particulars, as short labels ─────────────────────────────────────────
// Order follows each character file. Pair colours are the character accents.

#let foxes = (
  (
    names: "Moe · Molly",
    accent: rgb("8b673c"),
    items: (
      "Can't win a fight unless a sibling is in danger",
      "Can't lose to a human if a sibling is in danger",
      "A slap clears a sibling's fear or daze",
      "Immune to fear while smoking",
      "Senses danger and the supernatural",
      "A small flame in the hands",
      "Shoots like a drunken raccoon",
    ),
  ),
  (
    names: "Larry · Mary",
    accent: rgb("5b6941"),
    items: (
      "Knows ancient history and artifacts",
      "Beats two or three humans bare-handed",
      "Never misses, given time to aim",
      "Ropes, gaps, walls: only a dead end stops",
      "Can't convince, coerce or intimidate",
      "Can't lie convincingly",
    ),
  ),
  (
    names: "Sam · Samantha",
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
    accent: rgb("8a5556"),
    items: (
      "Given time, talks anyone into anything",
      "Lies better than the truth",
      "Can't win a fight",
      "Talks any foe into hesitating",
      "Olympic sprint when life is at risk",
      "Disguises as anyone seen closely",
      "Senses danger when behind someone",
    ),
  ),
)

// Flat list: (number, label, pair index).
#let rows = {
  let out = ()
  for (g, fox) in foxes.enumerate() {
    for label in fox.items { out.push((out.len() + 1, label, g)) }
  }
  out
}
#let n = rows.len()

// ── Page ─────────────────────────────────────────────────────────────────────

#let (paper-short, paper-long) = print-spec.paper
#set page(width: paper-long, height: paper-short, margin: (x: 8mm, y: 7mm))
#set text(font: body-font, fill: text-col, size: 7pt, lang: "en")

#let band-w  = 4.2mm   // coloured pair strip, left of the row labels
#let num-w   = 5mm
#let label-w = 58mm
#let grid-line = 0.3pt + accent.lighten(45%)

#let num(i, fill: dark-accent) = text(font: deco-font, size: 6.4pt, fill: fill,
  top-edge: "cap-height", bottom-edge: "baseline")[#i]

// ── Header ───────────────────────────────────────────────────────────────────

#grid(
  columns: (auto, 1fr, auto),
  align: (left + horizon, center + horizon, right + horizon),
  column-gutter: 4mm,
  {
    agency-mark(size: 7mm)
    h(2mm)
    box(baseline: -0.6mm, stack(spacing: 2.2mm,
      typed([THE FOUR FOXES DETECTIVE AGENCY], size: 6.4pt, fill: dark-accent, tracking: 1.5pt),
      typed([GAME MASTER · REFERENCE], size: 5.6pt, tracking: 1.5pt),
    ))
  },
  text(font: deco-font, size: 19pt, fill: dark-accent, tracking: 1.2pt)[THE SCENE MAKER],
  align(right, text(font: display-font, size: 8.6pt, fill: dim, style: "italic")[
    Two Particulars cross, a scene is born. \
    Mark the idea where they meet.
  ]),
)
#v(-1.5mm)
#deco-rule()
#v(1.2mm)

// ── Matrix ───────────────────────────────────────────────────────────────────
// Rows: pair strip · number · label · n blank cells. Two header rows: the
// pair strip over the columns, then the column numbers.

#block(height: 1fr, width: 100%, layout(size => {
  let head-h = 9.5mm
  let row-h = (size.height - head-h - 0.5mm) / n
  let cells = ()

  // Header row 1: pair names over their columns.
  cells.push(table.cell(colspan: 3, rowspan: 2, stroke: none, align(left + bottom, pad(bottom: 1mm,
    typed([ROW × COLUMN = SCENE], size: 6pt, fill: dim, tracking: 1.3pt)))))
  for fox in foxes {
    cells.push(table.cell(colspan: fox.items.len(), fill: fox.accent, stroke: (x: 0.8pt + white),
      align(center + horizon, text(font: deco-font, size: 6.2pt, fill: white, tracking: 0.8pt)[#upper(fox.names)])))
  }
  // Header row 2: column numbers.
  for (i, _, g) in rows {
    cells.push(table.cell(stroke: (x: grid-line, bottom: 0.8pt + accent),
      align(center + horizon, num(i, fill: foxes.at(g).accent.darken(20%)))))
  }

  // Body rows.
  for (i, label, g) in rows {
    let fox = foxes.at(g)
    let first = i == 1 or rows.at(i - 2).at(2) != g
    if first {
      cells.push(table.cell(rowspan: fox.items.len(), fill: fox.accent, stroke: (y: 0.8pt + white),
        align(center + horizon, rotate(-90deg, reflow: true,
          text(font: deco-font, size: 5.6pt, fill: white, tracking: 0.6pt)[#upper(fox.names)]))))
    }
    cells.push(table.cell(stroke: none, align(right + horizon, num(i, fill: fox.accent.darken(20%)))))
    cells.push(table.cell(stroke: none, align(left + horizon,
      text(size: 6.9pt, hyphenate: false)[#label])))
    for (j, _, h) in rows {
      cells.push(table.cell(
        fill: if i == j { accent.lighten(55%) } else if g == h { fox.accent.lighten(92%) } else { none },
        [],
      ))
    }
  }

  // Heavier lines between pair blocks, across and down the matrix.
  let starts = ()
  let k = 0
  for fox in foxes { starts.push(k); k += fox.items.len() }

  table(
    columns: (band-w, num-w, label-w) + (1fr,) * n,
    rows: (head-h * 0.45, head-h * 0.55) + (row-h,) * n,
    inset: (x: 0.6mm, y: 0pt),
    stroke: grid-line,
    ..starts.slice(1).map(s => table.hline(y: s + 2, start: 1, stroke: 0.8pt + accent)),
    ..starts.slice(1).map(s => table.vline(x: s + 3, start: 2, stroke: 0.8pt + accent)),
    table.vline(x: 3, start: 1, stroke: 0.8pt + accent),
    table.vline(x: n + 3, start: 1, stroke: 0.8pt + accent),
    table.hline(y: n + 2, start: 1, stroke: 0.8pt + accent),
    ..cells,
  )
}))

// ── Footer ───────────────────────────────────────────────────────────────────

#v(1mm)
#grid(
  columns: (1fr, auto),
  typed([Each brother and his sister share the same Particulars. Dark squares: a Particular against itself. Tinted blocks: two Particulars of the same fox.], size: 5.6pt, fill: footer-dim, tracking: 0.5pt),
  typed([THE SCENE MAKER · GAME MASTER REFERENCE], size: 5.6pt, fill: footer-dim, tracking: 1.1pt),
)
