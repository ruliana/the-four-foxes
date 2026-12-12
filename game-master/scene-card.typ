// The Scene Card — four fill-in cards per sheet, two sides
//
// Front: one scene, built to pass the scene test: who is in the spotlight,
// what they want, what stands in the way, the first line the players hear,
// three options with what each gains or costs, and the mark it leaves.
// Back: Price Tags (what each currency looks like in 1926) and Dilemma Shapes.
//
// Four cards per landscape page (a quarter sheet each: A6 on A4). Every back
// is the same, so the cards line up whichever way the printer flips.
// Not a trifold: see _sheet.typ for print formats.

#import "_sheet.typ": *

#show: sheet-setup.with(margin: 0pt)

#let card-w = paper-long / 2
#let card-h = paper-short / 2
#let card-pad = (x: 6mm, y: 5.5mm)
#let cut = (paint: accent.lighten(50%), thickness: 0.4pt, dash: "dashed")

// Four copies of a card on one page, with dashed cut lines between them.
#let four-up(card) = {
  grid(
    columns: (card-w, card-w),
    rows: (card-h, card-h),
    ..range(4).map(_ => pad(..card-pad, card)),
  )
  place(top + left, dx: card-w, line(angle: 90deg, length: paper-short, stroke: cut))
  place(top + left, dy: card-h, line(length: paper-long, stroke: cut))
}

#let card-title(title) = grid(
  columns: (auto, 1fr, auto),
  align: (left + horizon, left + horizon, right + horizon),
  column-gutter: 1.6mm,
  agency-mark(size: 4.6mm),
  text(font: deco-font, size: 11pt, fill: dark-accent, tracking: 1pt)[#upper(title)],
  typed([THE FOUR FOXES · GM], size: 5.4pt, tracking: 1.2pt),
)

#let field(label, lines: 1, h: 6.8mm) = {
  write-line(label: label, height: h)
  for _ in range(lines - 1) { write-line(height: h) }
}

// ── Front ────────────────────────────────────────────────────────────────────

#let card-front = block(width: 100%, height: 100%, {
  card-title("The Scene Card")
  v(0.6mm)
  line(length: 100%, stroke: 0.8pt + accent)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 5mm,
    field("Spotlight"),
    field("Dilemma"),
  )
  field("Want")
  field("Obstacle")
  field("First line", lines: 2)
  v(3.4mm)
  // Options: what the foxes could do, and what it moves.
  let box-w = 8.6mm
  let cur-cells = currencies.map(c => align(center + bottom, cur-icon(c.key, size: 4.2mm)))
  grid(
    columns: (1fr,) + (box-w,) * 4,
    column-gutter: 1.2mm,
    row-gutter: 2mm,
    align: (left + bottom,) + (center + bottom,) * 4,
    typed([OPTIONS · A PARTICULAR, A "CANNOT" ROUTE, OR A PLAIN ACT], size: 5.4pt, fill: dark-accent, tracking: 0.9pt),
    ..cur-cells,
    ..range(3).map(i => (
      write-line(label: str(i + 1), height: 6.4mm),
      ..range(4).map(_ => box(width: box-w, height: 6.2mm, stroke: 0.6pt + accent, radius: 0.8pt)),
    )).flatten(),
  )
  v(0.8mm)
  align(right, text(size: 6.8pt, fill: dim, style: "italic")[In each box: + the foxes gain · − the foxes pay · blank, no change])
  field("Mark left")
  v(1fr)
  text(size: 6.8pt, fill: dim)[Every option moves at least one box. No option is the obvious best. The players choose.]
})

// ── Back ─────────────────────────────────────────────────────────────────────

#let price(key, name, gain, pay) = block(width: 100%, above: 0pt, below: 2.6mm, breakable: false, {
  grid(
    columns: (4.2mm, 1fr),
    column-gutter: 1.2mm,
    align: horizon,
    cur-icon(key, size: 4.2mm),
    text(font: deco-font, size: 8pt, fill: dark-accent, tracking: 0.6pt)[#upper(name)],
  )
  v(0.6mm, weak: true)
  set text(size: 7.4pt)
  set par(leading: 0.45em)
  [*Gain:* #gain \ *Pay:* #pay]
})

#let shape(name, keys) = box(height: 3.6mm, grid(
  columns: (1fr, auto),
  column-gutter: 1mm,
  align: (left + horizon, right + horizon),
  text(size: 7.6pt, name),
  if keys.len() == 0 { box(height: 3.5mm, align(horizon, text(size: 7pt, fill: dim, style: "italic")[any])) }
  else { keys.map(k => cur-icon(k, size: 3.5mm)).join(h(0.8mm)) },
))

#let card-back = block(width: 100%, height: 100%, {
  card-title("Prices & Dilemmas")
  v(0.6mm)
  line(length: 100%, stroke: 0.8pt + accent)
  v(1.6mm)
  grid(
    columns: (1.15fr, 1fr),
    column-gutter: 4.5mm,
    {
      price("time", "Time",
        [arrive before the police · the opposition has not moved yet · a night's rest.],
        [the trail goes cold · their next move happens · the witness takes the morning train.])
      price("position", "Position",
        [inside, above or behind them · holding the only door · a sibling within reach.],
        [cornered · split up · on the wrong side of the river.])
      price("exposure", "Exposure",
        [the right people learn the name · the opposition comes to them · a reporter owes a favour.],
        [the doorman remembers a face · the precinct has a description · a Power hears of them.])
      price("damage", "Damage",
        [a wound that opens something strange.],
        [a broken arm through scenes close together · a limp that worsens if ignored · sights that may not be real.])
    },
    {
      text(font: deco-font, size: 8pt, fill: dark-accent, tracking: 0.6pt)[DILEMMA SHAPES]
      v(0.3mm)
      text(size: 7pt, fill: dim, style: "italic")[Two goods, or the lesser of two evils.]
      v(0.6mm)
      set par(leading: 0.4em)
      stack(spacing: 2.1mm,
        shape("Speed or silence", ("time", "exposure")),
        shape("Sibling or lead", ("position", "time")),
        shape("Truth or safety", ("exposure", "damage")),
        shape("Hold the ground or follow", ("position", "time")),
        shape("Use the gift or keep the condition", ("time", "damage")),
        shape("Pay now or pay later", ("damage", "time")),
        shape("Two places at once", ("position",)),
        shape("The witness or the evidence", ("time", "position")),
        shape("Known price or unknown price", ()),
        shape("Win ugly or lose clean", ("damage", "exposure")),
        shape("Hand it to the sibling who can", ("time",)),
        shape("Be seen to be believed", ("exposure", "position")),
      )
    },
  )
  v(1fr)
  text(size: 6.8pt, fill: dim)[A quiet scene after a hard one uses the same card: the want is to recover or to decide.]
})

#four-up(card-front)
#pagebreak()
#four-up(card-back)
