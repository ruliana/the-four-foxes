// Shared style for every Four Foxes leaflet.
//
// One place for fonts, page geometry, palette defaults, and the drawing
// helpers that all trifolds share. Templates and bespoke leaflets import it:
//
//   #import "../_style.typ": *
//   #let palette = make-palette(accent: rgb("4d3a5c"), dark-accent: rgb("352840"))
//   #show: page-setup.with(palette)
//   #let (hrule, section-head, note-item, rule-item, panelled) = kit(palette)
//   #trifold(outside: (back, middle, cover), inside: (left, centre, right))

// ── Fonts ─────────────────────────────────────────────────────────────────────
// Linux Libertine ships under two family names: "Linux Libertine" (macOS /
// most direct downloads) and "Linux Libertine O" (Debian/Ubuntu
// fonts-linuxlibertine, Homebrew cask). List both so either install works
// without a silent fallback to Typst's default font.

#let body-font    = ("Linux Libertine", "Linux Libertine O")
#let display-font = ("Linux Libertine Display", "Linux Libertine Display O")

// ── Geometry ──────────────────────────────────────────────────────────────────
// A4 landscape, 10 mm top/bottom margins → 190 mm usable panel height.

#let page-margin = (x: 8mm, y: 10mm)
#let panel-h     = 190mm
#let col-gap     = 6mm
#let panel-w     = (297mm - 2 * page-margin.x - 2 * col-gap) / 3

// ── Palette ───────────────────────────────────────────────────────────────────

#let make-palette(
  accent:      rgb("6a5637"),
  dark-accent: rgb("4f3c28"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
  motto-col:   rgb("2d231d"),
  bg:          white,
) = (
  accent: accent,
  dark-accent: dark-accent,
  dim: dim,
  footer-dim: footer-dim,
  text-col: text-col,
  motto-col: motto-col,
  bg: bg,
)

// ── Document defaults ─────────────────────────────────────────────────────────

#let page-setup(palette, body) = {
  set page(paper: "a4", flipped: true, margin: page-margin, fill: palette.bg)
  set text(font: body-font, fill: palette.text-col, size: 9.15pt, lang: "en")
  set par(leading: 0.58em, justify: true)
  body
}

// ── Helper kit ────────────────────────────────────────────────────────────────
// Returns a dictionary of helpers bound to one palette. Destructure the ones
// you need: `#let (hrule, section-head) = kit(palette)`.

#let kit(palette) = {
  let p = palette

  let hrule(color: p.accent, length: 100%, weight: 0.65pt) = {
    line(length: length, stroke: weight + color)
  }

  let section-head(title) = {
    v(0.58em)
    align(center)[
      #hrule(length: 100%, weight: 0.55pt)
      #v(0.18em)
      #text(font: display-font, size: 7.7pt, fill: p.dark-accent, tracking: 2.45pt)[#upper(title)]
      #v(0.12em)
      #hrule(length: 34%, weight: 0.4pt)
    ]
    v(0.3em)
  }

  // Dash bullet. Case leaflets use a slightly tighter bottom gap (0.22em).
  let note-item(content, gap: 0.24em) = pad(left: 0.45em, bottom: gap)[
    #text(fill: p.accent)[—] #h(0.35em) #content
  ]

  // Section-mark bullet for rules.
  let rule-item(content) = pad(left: 0.45em, bottom: 0.2em)[
    #text(fill: p.accent)[§] #h(0.28em) #content
  ]

  // Bold label + text, for numbered procedures.
  let step-item(label, content) = pad(left: 0.45em, bottom: 0.26em)[
    #text(fill: p.dark-accent, weight: "bold")[#label] #h(0.3em) #content
  ]

  // Small-caps heading with a short rule, for case nodes (people, places, …).
  let node-item(title, content) = pad(left: 0.1em, bottom: 0.34em)[
    #text(font: display-font, size: 7.05pt, fill: p.dark-accent, tracking: 1.7pt)[#upper(title)]
    #v(0.05em)
    #line(length: 28%, stroke: 0.28pt + p.accent)
    #v(0.12em)
    #text(size: 8.08pt)[#content]
  ]

  // Wraps panel content so the footer always sits at the bottom of the cell.
  // Relies on the outer grid row being a fixed height (panel-h).
  let panelled(main-content, footer-text) = grid(
    rows: (1fr, auto),
    main-content,
    {
      hrule(color: p.accent, weight: 0.72pt)
      v(0.22em)
      align(center)[
        #text(size: 6pt, fill: p.footer-dim, tracking: 1.8pt)[#upper(footer-text)]
      ]
    },
  )

  // "THE FOUR FOXES · 1926" line that opens every cover.
  let cover-kicker() = {
    v(0.65em)
    text(size: 7.05pt, fill: p.dim, tracking: 4.9pt)[THE FOUR FOXES · 1926]
    v(0.26em)
    hrule(length: 72%, weight: 0.5pt)
    v(0.74em)
  }

  // Cover title: one or more upper-case lines in the display face.
  // With `size: auto` the lines shrink to fit `max-width` of the panel,
  // capped at `max-size`, so long titles no longer need hand-tuned sizes.
  let cover-title(
    lines,
    size: auto,
    max-size: 16.4pt,
    max-width: 92%,
    tracking: 0.65pt,
    gap: 0.08em,
  ) = {
    let lines = if type(lines) == array { lines } else { (lines,) }
    let style(s, body) = text(font: display-font, size: s, fill: p.text-col, tracking: tracking)[#upper(body)]
    let render(s) = lines.map(l => style(s, l)).join([
      #v(gap)
    ])
    if size != auto { render(size) } else {
      context {
        let target = if type(max-width) == ratio { panel-w * max-width } else { max-width }
        let widest = calc.max(..lines.map(l => measure(style(max-size, l)).width))
        render(if widest <= target { max-size } else { max-size * (target / widest) })
      }
    }
  }

  // Centred italic verses between two short rules, used on back covers.
  let back-cover-verses(heading, verses) = {
    v(1fr)
    align(center)[
      #text(font: display-font, size: 7.6pt, fill: p.dark-accent, tracking: 3.7pt)[#upper(heading)]
      #v(0.24em)
      #hrule(length: 58%, weight: 0.48pt)
      #v(0.7em)
      #for (i, verse) in verses.enumerate() {
        if i > 0 { v(0.45em) }
        text(size: 8.95pt, fill: p.text-col, style: "italic")[#verse]
      }
      #v(0.55em)
      #hrule(length: 58%, weight: 0.48pt)
    ]
    v(1fr)
  }

  (
    hrule: hrule,
    section-head: section-head,
    note-item: note-item,
    rule-item: rule-item,
    step-item: step-item,
    node-item: node-item,
    panelled: panelled,
    cover-kicker: cover-kicker,
    cover-title: cover-title,
    back-cover-verses: back-cover-verses,
  )
}

// ── Trifold render ────────────────────────────────────────────────────────────
// outside: (back cover, hidden middle, front cover) — page 1, left → right.
// inside:  (inside left, inside centre, inside right) — page 2, left → right.

#let trifold(outside: (), inside: ()) = {
  let row(panels) = grid(
    columns: (1fr, 1fr, 1fr),
    gutter: col-gap,
    rows: (panel-h,),
    align: top,
    ..panels,
  )
  row(outside)
  pagebreak()
  row(inside)
}
