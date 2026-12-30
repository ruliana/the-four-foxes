// The Case Pressure Sheet — one fill-in page per case, GM only
//
// Gives the world its own agenda, so time and position cost something:
// what the opposition does off-screen while the foxes spend time, three set
// pieces whose features invite specific Particulars, and four spotlight beats.
// It sits beside the Case Board and the GM's Notebook; the truth still
// emerges from the board.
//
// Not a trifold: one landscape page (see _sheet.typ for print formats).

#import "_sheet.typ": *

#show: sheet-setup

#sheet-header("Case Pressure", [
  The world moves while the foxes spend time. \
  Every place offers a way in, and a way to get hurt.
])

#let line-h = 7.2mm

#let intro(body) = block(below: 1.6mm, text(size: 8.2pt, body))
#let example(body) = block(above: 1.6mm, text(size: 7.4pt, fill: dim, style: "italic", body))

// Off-screen move: number, tick, line.
#let move-row(i) = grid(
  columns: (3.6mm, 4mm, 1fr),
  column-gutter: 1.2mm,
  align: bottom,
  text(font: deco-font, size: 8pt, fill: dark-accent)[#i],
  move(dy: -0.4mm, tick(size: 3.2mm)),
  write-line(height: line-h),
)

// Spotlight beat: name, then fox and Particulars on lines.
#let beat(name, hint) = block(above: 2.6mm, below: 0pt, {
  text(font: deco-font, size: 7.8pt, fill: dark-accent, tracking: 0.6pt)[#upper(name)]
  h(0.4em)
  text(size: 7.2pt, fill: dim, style: "italic", hint)
  grid(
    columns: (1.4fr, 1fr),
    column-gutter: 3mm,
    write-line(label: "Fox", height: 6.4mm),
    write-line(label: "No.", height: 6.4mm),
  )
})

// A set-piece slot: framed, with a tinted head.
#let set-piece(n) = block(width: 100%, height: 100%, stroke: 0.8pt + accent, radius: 1.5pt, clip: true, {
  block(width: 100%, fill: palette.tint, inset: (x: 2.4mm, y: 1.8mm), below: 0pt, grid(
    columns: (auto, 1fr),
    column-gutter: 1.6mm,
    align: horizon,
    icon("place", accent, size: 4.2mm, paper: palette.tint),
    text(font: deco-font, size: 8.4pt, fill: dark-accent, tracking: 0.7pt)[SET PIECE #n],
  ))
  line(length: 100%, stroke: 0.8pt + accent)
  pad(x: 2.6mm, top: 0.6mm, bottom: 2.4mm, block(height: 1fr, {
    write-line(label: "Place", height: line-h)
    write-line(label: "When", height: line-h)
    v(3mm)
    typed([FEATURES · NO. = PARTICULARS INVITED], size: 5.8pt, fill: dark-accent, tracking: 0.9pt)
    for i in range(4) {
      grid(
        columns: (1fr, 13mm),
        column-gutter: 2mm,
        write-line(label: str(i + 1), height: line-h),
        write-line(label: "No.", height: line-h),
      )
    }
    v(3mm)
    write-line(label: "Hazard", height: line-h)
    write-line(height: line-h)
    v(3mm)
    typed([NOTES], size: 5.8pt, fill: dark-accent, tracking: 0.9pt)
    layout(size => {
      let k = calc.max(1, calc.floor(size.height / line-h) - 1)
      for _ in range(k) { write-line(height: line-h) }
    })
  }))
})

#write-line(label: "Case", height: 6mm)
#v(4mm)

#block(height: 1fr, grid(
  columns: (1.12fr, 1fr, 1fr, 1fr),
  column-gutter: 5mm,
  // ── Column 1: off-screen moves and spotlight beats ──
  {
    v(-0.9em)
    tab-head("Off-screen moves", icon-name: "time")
    intro[What the opposition does, in order, while the foxes spend time. Tick the next move each time an option costs *time*. When the last is ticked, they have what they wanted.]
    for i in range(6) { move-row(i + 1) }
    example[1\. The courier is warned. 2. The ledger moves to the second safe. 3. The witness is paid off.]
    tab-head("Spotlight beats", icon-name: "scene")
    intro[Pencil in a fox for each beat; the fox with the fewest scenes so far goes first. Pacing only: the board decides the truth.]
    beat("Opening", [the first pressure])
    beat("The turn", [a win that is a loss, or the reverse])
    beat("They close in", [the opposition moves on the foxes])
    beat("The Settle", [the board points somewhere])
  },
  set-piece(1),
  set-piece(2),
  set-piece(3),
))

#v(1.2mm)
#sheet-footer(
  [Example set piece · Fulton fish market, 4 AM · ice hooks on rails (17, 18) · crates and carts (19, 25) · a foreman who sees everything (16, 21) · hazard: the freezer hold has one door.],
  [Case Pressure · GM only],
)
