// The Scene Maker — GM reference sheet, two sides
//
// Front: every Particular of the Foxes on both axes of one blank matrix. Pick
// two Particulars; where their row and column cross, mark a scene idea.
// Back: pairings with built-in tension, the traps each "cannot" sets, and a
// spotlight strip to tick the Particulars that have had their scene.
//
// Not a trifold: two landscape pages (see _sheet.typ for print formats).
// Particular labels and numbers live in _sheet.typ.

#import "_sheet.typ": *

#show: sheet-setup

#let n = particulars.len()
#let grid-line = 0.3pt + accent.lighten(45%)

// ════════════════════════════════════════════════════════════════════════════
// FRONT · the matrix
// ════════════════════════════════════════════════════════════════════════════

#sheet-header("The Scene Maker", [
  Two Particulars cross, a scene is born. \
  Mark the idea where they meet.
])

#let band-w  = 4.2mm   // coloured pair strip, left of the row labels
#let num-w   = 5mm
#let label-w = 58mm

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
  for (i, _, g) in particulars {
    cells.push(table.cell(stroke: (x: grid-line, bottom: 0.8pt + accent),
      align(center + horizon, pnum(i))))
  }

  // Body rows.
  for (i, label, g) in particulars {
    let fox = foxes.at(g)
    let first = i == 1 or particulars.at(i - 2).at(2) != g
    if first {
      cells.push(table.cell(rowspan: fox.items.len(), fill: fox.accent, stroke: (y: 0.8pt + white),
        align(center + horizon, rotate(-90deg, reflow: true,
          text(font: deco-font, size: 5.6pt, fill: white, tracking: 0.6pt)[#upper(fox.names)]))))
    }
    cells.push(table.cell(stroke: none, align(right + horizon, pnum(i))))
    cells.push(table.cell(stroke: none, align(left + horizon,
      text(size: 6.9pt, hyphenate: false)[#label])))
    for (j, _, h) in particulars {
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

#v(1mm)
#sheet-footer(
  [Each brother and his sister share the same Particulars. Dark squares: a Particular against itself. Tinted blocks: two Particulars of the same fox.],
  [The Scene Maker · Matrix],
)

// ════════════════════════════════════════════════════════════════════════════
// BACK · pairings, traps, spotlight
// ════════════════════════════════════════════════════════════════════════════

#pagebreak()

#sheet-header("Pairings & Traps", [
  Where the tension is built in, \
  and who still waits for a scene.
])

// One pairing line: the crossing, then what it does.
#let pair(a, b, body) = pad(bottom: 0.15em, grid(
  columns: (15mm, 1fr),
  column-gutter: 1.5mm,
  cross(a, b, size: 8.4pt),
  text(size: 8.4pt, body),
))

#let pair-group(title, gloss, ..items) = {
  block(above: 1.5em, below: 0.6em, {
    text(font: deco-font, size: 8.6pt, fill: dark-accent, tracking: 0.7pt)[#upper(title)]
    h(0.5em)
    text(size: 8.2pt, fill: dim, style: "italic", gloss)
  })
  for it in items.pos() { it }
}

// One trap: the cannot, the situation, then the ways out with their price.
#let trap(n, situation, ways) = block(width: 100%, above: 1.15em, below: 1.15em, breakable: false,
  stroke: (left: 1.6pt + p-color(n)), inset: (left: 2mm, y: 0.8mm), {
    text(size: 8.4pt)[#pnum(n, size: 8.4pt) #h(0.2em) *#particulars.at(n - 1).at(1).* #situation]
    v(0.45em, weak: true)
    text(size: 8pt, ways)
  })

#block(height: 1fr, grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 6mm,
  // ── Column 1: pairings ──
  {
    tab-head("Pairings")
    text(size: 8.4pt)[Crossings with tension already in them. A good place to roll first.]
    pair-group("Foils", [one fox's "cannot" is another's gift],
      pair(12, 21)[Larry can't convince; Lester can talk anyone into anything.],
      pair(13, 22)[Larry can't lie; Lester lies better than the truth.],
      pair(23, 9)[Lester can't win a fight; Larry beats two or three.],
      pair(7, 10)[Moe shoots like a drunken raccoon; Larry never misses.],
    )
    pair-group("Enablers", [one switches the other on],
      pair(20, 2)[Sam escapes sober but badly hurt: a sibling in danger, and Moe can't lose.],
      pair(6, 4)[Moe's own flame lights the smoke that makes him fearless.],
      pair(24, 9)[Lester makes the foe hesitate; Larry lands the blow.],
      pair(11, 27)[Larry leads over the wall; Lester, behind him, senses the danger.],
    )
    pair-group("Clashes", [conditions that rule each other out],
      pair(16, 17)[Sam sober reads the room; Sam drunk wins the fight. Not both.],
      pair(14, 19)[Search the place sober, or flee it drunk.],
      pair(22, 16)[A lie only Sam could see through, told by his own sibling.],
    )
    pair-group("Echoes", [two foxes, one gift, different terms],
      pair(5, 27)[Two danger senses: Moe anywhere, Lester only from behind.],
      pair(15, 8)[Sam reads what happened here; Larry knows what it was built for.],
      pair(9, 17)[Two fighters: Larry bare-handed, Sam drunk or armed.],
    )
  },
  // ── Column 2: cannot traps ──
  {
    tab-head("Cannot traps")
    text(size: 8.4pt)[A "cannot" is absolute. Make it the problem, then offer other routes, each with its price.]
    trap(1, [A brawler blocks the only stair, and no sibling is in danger yet.],
      [Larry (9) or Sam drunk (17) take the fight · put a sibling at risk first: *damage* · go round by the roof: *time*.])
    trap(7, [One shot across the rail yard at the fleeing courier.],
      [Larry (10), if there is time to aim · chase on foot: *position*, *exposure*.])
    trap(12, [The only witness will talk to no one but Larry, who saved her.],
      [Lester (21), given time: *time* · Larry tells her everything he knows: *exposure*.])
    trap(13, [The guard asks Larry straight out: "You the new curator?"],
      [Lester (22) cuts in · the truth, and the guard may become an ally: *exposure* · the skylight (11): *position*, *damage*.])
    trap(23, [Lester alone in an alley with two hired thugs.],
      [Talk them into hesitating (24) · run, his life is at risk (25): *position* · a sibling comes: *time*.])
    trap(18, [The only weapon to hand is the evidence itself.],
      [Fight bare-handed, which needs a drink (17) · keep the evidence and take the beating: *damage*.])
    trap(20, [Sober Sam has to flee over the rooftops with the stolen ledger.],
      [Drink and lose the read on what happened (14–16) · stay sober and arrive badly hurt: *damage*.])
  },
  // ── Column 3: spotlight strip ──
  {
    tab-head("Spotlight")
    text(size: 8.4pt)[Tick a Particular when it decides a scene. Unticked numbers are the next rolls. One row per session.]
    v(1.2mm)
    let box-size = 4.6mm
    let strip(label) = {
      block(above: 4mm, below: 0pt, {
        write-line(label: label, height: 4.4mm)
        v(1.2mm)
        let start = 1
        for fox in foxes {
          let first = start
          start += fox.items.len()
          box(grid(
            columns: (box-size,) * fox.items.len(),
            column-gutter: 0.5mm,
            row-gutter: 0.4mm,
            ..range(fox.items.len()).map(i => align(center, pnum(first + i, size: 6pt))),
            ..range(fox.items.len()).map(_ => box(width: box-size, height: box-size, stroke: 0.6pt + fox.accent)),
          ))
          h(1.4mm)
        }
      })
    }
    for s in range(5) { strip("Session") }
    v(3mm)
    callout(label: "Who has had a scene?", {
      set text(size: 8.2pt)
      [Count each fox's ticks at the end of a session. The fox with the fewest gets the first scene of the next one.]
    })
  },
))

#v(1mm)
#sheet-footer(
  [Numbers match the matrix on the other side. The scenes above are examples; any crossing can make a scene.],
  [The Scene Maker · Pairings & Traps],
)
