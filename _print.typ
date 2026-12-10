// Print formats and trifold geometry for every Four Foxes leaflet.
//
// Layout is authored once, at A4 landscape size. Each print format scales that
// layout onto its paper, so a leaflet that fits A4 fits every format: a format
// only ever gives the panels more room, never less.
//
// Pick a format at compile time (default: a4-double-sided):
//
//   typst compile --root . --input format=letter-single-sided cases/x.typ
//
// PRINT INSTRUCTIONS (the only copy; site/index.html repeats them for players)
// ──────────────────
// Double-sided (a4-double-sided, letter-double-sided):
//   1. Print both pages on one sheet, landscape, double-sided,
//      "flip on short edge".
//   2. Fold (below).
//
// Single-sided (a4-single-sided, letter-single-sided):
//   1. Print the one page on one side of a sheet, portrait. The bottom half
//      prints upside down; that is correct.
//   2. Fold the sheet in half across the middle, printed side out.
//   3. Fold (below), treating the folded sheet as one double-sided sheet.
//
// Folding (all formats): hold the sheet with the inside panels facing you.
// Fold the right third in first, then fold the left third over it. The cover
// ends up in front. Small tick marks at the top and bottom edges show the folds.
//
// PANEL MAP
// ─────────
// Outside (page 1, left → right when flat):  FLAP · BACK COVER · COVER
//   flap  = first thing seen when the cover opens; it is the back of the
//           panel that folds in, so it is 2 mm narrower
//   back  = the back of the folded leaflet
//   cover = the front
// Inside (page 2, left → right when flat):   LEFT · CENTRE · RIGHT
//   right = the panel that folds in first, 2 mm narrower

// ── Format ────────────────────────────────────────────────────────────────────

#let print-formats = (
  "a4-double-sided":     (paper: (210mm, 297mm),     single: false),
  "letter-double-sided": (paper: (215.9mm, 279.4mm), single: false),
  "a4-single-sided":     (paper: (210mm, 297mm),     single: true),
  "letter-single-sided": (paper: (215.9mm, 279.4mm), single: true),
)

#let print-format = sys.inputs.at("format", default: "a4-double-sided")
#assert(
  print-format in print-formats,
  message: "unknown format \"" + print-format + "\"; use one of: " + print-formats.keys().join(", "),
)
#let print-spec = print-formats.at(print-format)

// ── Geometry ──────────────────────────────────────────────────────────────────
// The design size is A4 landscape (297 × 210 mm). One "side" is one face of
// the trifold; `scale-factor` maps design units onto the paper.

#let design-w = 297mm
#let design-h = 210mm

#let (paper-short, paper-long) = print-spec.paper
// Physical sheet and the physical area one side occupies on it.
#let (sheet-w, sheet-h, area-w, area-h) = if print-spec.single {
  (paper-short, paper-long, paper-short, paper-long / 2)
} else {
  (paper-long, paper-short, paper-long, paper-short)
}
#let scale-factor = calc.min(area-w / design-w, area-h / design-h)

// Side size in design units: at least 297 × 210 mm, stretched to the paper's
// aspect ratio so the scaled side fills the paper width exactly.
#let side-w = area-w / scale-factor
#let side-h = area-h / scale-factor

#let page-margin = (x: 7mm, y: 10mm)
#let col-gap     = 6mm
#let panel-h     = side-h - 2 * page-margin.y

// The panel that folds in is this much narrower (physical), so it tucks in
// without buckling the leaflet.
#let tuck        = 2mm / scale-factor
#let fold-w      = (side-w + tuck) / 3   // full panel, fold to fold
#let tuck-w      = fold-w - tuck         // fold-in panel

// Content width of the cover (and inside-left) panel.
#let panel-w     = fold-w - col-gap / 2 - page-margin.x

// ── Render ────────────────────────────────────────────────────────────────────

#let fold-mark-stroke = 0.4pt + luma(170)

// One face of the trifold. `widths` are fold-to-fold panel widths, left → right.
#let trifold-side(panels, widths) = {
  let cells = panels.enumerate().map(((i, body)) => pad(
    left:  if i == 0 { page-margin.x } else { col-gap / 2 },
    right: if i == 2 { page-margin.x } else { col-gap / 2 },
    body,
  ))
  let folds = (widths.at(0), widths.at(0) + widths.at(1))
  box(width: side-w, height: side-h, {
    for x in folds {
      place(top + left, dx: x, line(angle: 90deg, length: 4mm, stroke: fold-mark-stroke))
      place(bottom + left, dx: x, line(angle: -90deg, length: 4mm, stroke: fold-mark-stroke))
    }
    place(top + left, dy: page-margin.y, grid(
      columns: widths,
      rows: (panel-h,),
      align: top,
      ..cells,
    ))
  })
}

// Arguments for `set page`: the physical sheet, no margin (sides place
// their own margins).
#let page-args = (width: sheet-w, height: sheet-h, margin: 0pt)

// Render a leaflet. Outside panels by role; inside panels left → right.
#let trifold(flap: none, back: none, cover: none, inside: ()) = {
  assert(inside.len() == 3, message: "trifold: inside needs 3 panels")
  let outside-side = trifold-side((flap, back, cover), (tuck-w, fold-w, fold-w))
  let inside-side  = trifold-side(inside, (fold-w, fold-w, tuck-w))
  let fit(side) = scale(scale-factor * 100%, reflow: true, side)

  if print-spec.single {
    // Top half: outside. Bottom half: inside, upside down. Folded across the
    // middle, the two halves back each other like a double-sided sheet.
    grid(
      rows: (area-h, area-h),
      align(center + horizon, fit(outside-side)),
      align(center + horizon, rotate(180deg, reflow: true, fit(inside-side))),
    )
    // Fold marks for the middle fold, at the left and right edges.
    place(top + left, dy: area-h, line(length: 4mm, stroke: fold-mark-stroke))
    place(top + right, dy: area-h, dx: -4mm, line(length: 4mm, stroke: fold-mark-stroke))
  } else {
    align(center + horizon, fit(outside-side))
    pagebreak()
    align(center + horizon, fit(inside-side))
  }
}
