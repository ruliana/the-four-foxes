// Shared style for every Four Foxes leaflet.
//
// One place for fonts, page geometry, palette defaults, the drawing helpers
// that all trifolds share, and the print/fold instructions. Templates and
// bespoke leaflets import it:
//
//   #import "../_style.typ": *
//   #let palette = make-palette(accent: rgb("4d3a5c"), dark-accent: rgb("352840"))
//   #show: page-setup.with(palette)
//   #let (hrule, section-head, note-item, rule-item, panelled) = kit(palette)
//   #trifold(flap: f, back: b, cover: c, inside: (left, centre, right))
//
// VISUAL IDENTITY
// ───────────────
// The leaflets are the agency's case files: manila folder tabs for section
// heads, typewritten labels, art-deco display lettering, and a geometric fox
// mark. It matches the download site (Limelight, Special Elite, gilt and
// manila). Everything stays printer-friendly: white paper, dark text, solid
// accent only on small shapes (tabs, badges, the mark), light tints for boxes.

// ── Fonts ─────────────────────────────────────────────────────────────────────
// Body: Linux Libertine, installed system-wide. It ships under two family
// names: "Linux Libertine" (macOS / most direct downloads) and "Linux
// Libertine O" (Debian/Ubuntu fonts-linuxlibertine, Homebrew cask). Both are
// listed so either install works without a silent fallback.
//
// Deco (Limelight) and typed (Special Elite) are vendored in fonts/ — compile
// with `--font-path fonts` (the scripts in .agents/ already do).

#let body-font    = ("Linux Libertine", "Linux Libertine O")
#let display-font = ("Linux Libertine Display", "Linux Libertine Display O")
#let deco-font    = ("Limelight",) + display-font
#let typed-font   = ("Special Elite",) + body-font

// ── Geometry ──────────────────────────────────────────────────────────────────
// A4 landscape, 10 mm top/bottom margins → 190 mm usable panel height.
// The panel that folds in first is `fold-in-trim` narrower, so the folded
// leaflet closes flat instead of buckling.

#let page-margin  = (x: 8mm, y: 10mm)
#let panel-h      = 190mm
#let col-gap      = 6mm
#let fold-in-trim = 3mm
#let panel-w      = (297mm - 2 * page-margin.x - 2 * col-gap + fold-in-trim) / 3
#let fold-in-w    = panel-w - fold-in-trim

// ── Palette ───────────────────────────────────────────────────────────────────

#let manila = rgb("f6efdf") // folder-stock tint for boxes; prints as a light wash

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
  tint: accent.lighten(90%),
  rule-tint: accent.lighten(55%),
)

// ── Document defaults ─────────────────────────────────────────────────────────

#let page-setup(palette, body) = {
  set page(paper: "a4", flipped: true, margin: page-margin, fill: palette.bg)
  set text(font: body-font, fill: palette.text-col, size: 9.15pt, lang: "en")
  set par(leading: 0.58em, justify: true)
  set strong(delta: 300)
  show strong: set text(fill: palette.dark-accent)
  body
}

// ── Icons ─────────────────────────────────────────────────────────────────────
// Small line icons on a 24-unit grid, recoloured per leaflet. `{c}` is the
// ink colour; `{w}` the paper colour used for cut-outs.

#let _icon-svg = (
  // The agency mark: a geometric fox head.
  fox: "<path fill='{c}' d='M2 1.5 L9.2 8 H14.8 L22 1.5 L22.6 11.6 L12 23 L1.4 11.6 Z'/><path fill='{w}' d='M4.2 5 L7.6 8.4 L4.6 9.6 Z M19.8 5 L16.4 8.4 L19.4 9.6 Z M6.4 12.2 L10.6 13.4 L9.9 14.8 Z M17.6 12.2 L13.4 13.4 L14.1 14.8 Z M8.6 17 L12 15.6 L15.4 17 L12 21.2 Z'/><path fill='{c}' d='M10.8 18.6 H13.2 L12 20.2 Z'/>",
  time: "<g fill='none' stroke='{c}' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><circle cx='12' cy='13' r='8.5'/><path d='M12 8.5 V13 L15.5 15.5 M9.5 2 H14.5 M12 2 V4.5'/></g>",
  exposure: "<path fill='none' stroke='{c}' stroke-width='2' stroke-linejoin='round' d='M1.5 12 C5 6 8.5 4.5 12 4.5 C15.5 4.5 19 6 22.5 12 C19 18 15.5 19.5 12 19.5 C8.5 19.5 5 18 1.5 12 Z'/><circle cx='12' cy='12' r='3.6' fill='{c}'/>",
  position: "<circle cx='12' cy='12' r='9.5' fill='none' stroke='{c}' stroke-width='2'/><path fill='{c}' d='M12 3.5 L14.6 12 H9.4 Z'/><path fill='none' stroke='{c}' stroke-width='1.6' stroke-linejoin='round' d='M9.4 12 H14.6 L12 20.5 Z'/>",
  damage: "<path fill='none' stroke='{c}' stroke-width='2' stroke-linejoin='round' d='M12 2 L20.5 5.5 V11.5 C20.5 16.5 17 20 12 22 C7 20 3.5 16.5 3.5 11.5 V5.5 Z'/><path fill='none' stroke='{c}' stroke-width='1.8' stroke-linejoin='round' stroke-linecap='round' d='M12.5 4.5 L10 10 L14 12.5 L11 19'/>",
  person: "<path fill='{c}' d='M7.4 9.6 L8.3 4.2 Q12 3 15.7 4.2 L16.6 9.6 Z M3 9.4 H21 L19.5 11 H4.5 Z'/><circle cx='12' cy='13.2' r='3' fill='{c}'/><path fill='{c}' d='M3.5 23 C4 18.5 7.5 16.6 12 16.6 C16.5 16.6 20 18.5 20.5 23 Z'/>",
  place: "<g fill='none' stroke='{c}' stroke-width='2' stroke-linejoin='round' stroke-linecap='round'><path d='M6 22 V10 A6 6 0 0 1 18 10 V22 Z M2.5 22 H21.5'/></g><circle cx='14.8' cy='15.5' r='1.3' fill='{c}'/>",
  object: "<g fill='none' stroke='{c}' stroke-width='2.2' stroke-linecap='round'><circle cx='7' cy='12' r='4.5'/><path d='M11.5 12 H22 M18 12 V15.5 M21 12 V14.5'/></g>",
  event: "<path fill='{c}' d='M14 1.5 L4.5 13.5 H11 L9 22.5 L19.5 9.5 H13 L15.5 1.5 Z'/>",
  power: "<path fill='{c}' d='M2.5 18 L3.5 6.5 L8.5 11.5 L12 4 L15.5 11.5 L20.5 6.5 L21.5 18 Z'/><path fill='none' stroke='{c}' stroke-width='2' d='M2.5 21 H21.5'/>",
  pin: "<path fill='none' stroke='{c}' stroke-width='1.8' stroke-linecap='round' d='M12 14 V23'/><circle cx='12' cy='8' r='6.5' fill='{c}'/><circle cx='10' cy='6' r='1.8' fill='{w}'/>",
  lens: "<g fill='none' stroke='{c}' stroke-linecap='round'><circle cx='9.5' cy='9.5' r='6.5' stroke-width='2'/><path d='M14.5 14.5 L22 22' stroke-width='3.4'/></g>",
  string: "<g fill='none' stroke='{c}' stroke-width='1.6' stroke-linecap='round'><path d='M5 7 C9 14 15 9 19 17'/></g><circle cx='5' cy='6' r='3.2' fill='{c}'/><circle cx='19' cy='18' r='3.2' fill='{c}'/>",
  scene: "<g fill='none' stroke='{c}' stroke-width='2' stroke-linejoin='round'><rect x='2.5' y='5' width='19' height='14' rx='1'/><path d='M2.5 9 H21.5 M7 5 L5 9 M12 5 L10 9 M17 5 L15 9'/></g>",
)

#let icon(name, color, size: 1em, paper: white) = {
  let body = _icon-svg.at(name)
    .replace("{c}", color.to-hex())
    .replace("{w}", paper.to-hex())
  let svg = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'>" + body + "</svg>"
  box(baseline: 12%, image(bytes(svg), format: "svg", width: size, height: size))
}

// Sunburst rays behind the agency mark on back covers.
#let sunburst(color, size: 40mm, rays: 36) = {
  let paths = range(rays).map(i => {
    let a1 = (i - 0.22) / rays * 360deg
    let a2 = (i + 0.22) / rays * 360deg
    let p(a, r) = str(calc.round(50 + r * calc.cos(a), digits: 3)) + " " + str(calc.round(50 + r * calc.sin(a), digits: 3))
    "M" + p(a1, 14) + " L" + p(a1, 50) + " L" + p(a2, 50) + " L" + p(a2, 14) + " Z"
  }).join(" ")
  let svg = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><path fill='" + color.to-hex() + "' d='" + paths + "'/></svg>"
  image(bytes(svg), format: "svg", width: size, height: size)
}

// ── Helper kit ────────────────────────────────────────────────────────────────
// Returns a dictionary of helpers bound to one palette. Destructure the ones
// you need: `#let (hrule, section-head) = kit(palette)`.

#let kit(palette) = {
  let p = palette

  let hrule(color: p.accent, length: 100%, weight: 0.65pt) = {
    line(length: length, stroke: weight + color)
  }

  // Deco rule: thin line with a small diamond in the middle.
  let deco-rule(color: p.accent, length: 100%) = align(center, box(width: length, {
    grid(
      columns: (1fr, auto, 1fr),
      column-gutter: 0.35em,
      align: horizon,
      line(length: 100%, stroke: 0.5pt + color),
      text(size: 5.5pt, fill: color)[◆],
      line(length: 100%, stroke: 0.5pt + color),
    )
  }))

  // Folder-tab section head: a filled tab with the title, sitting on a rule.
  let section-head(title, icon-name: none) = {
    block(width: 100%, above: 1.45em, below: 0.6em, breakable: false, {
      box(
        fill: p.accent,
        inset: (x: 0.62em, top: 0.34em, bottom: 0.26em),
        radius: (top-left: 2.4pt, top-right: 2.4pt),
        text(font: deco-font, size: 8.8pt, fill: white, tracking: 1.1pt)[
          #if icon-name != none { icon(icon-name, white, size: 0.95em, paper: p.accent); h(0.32em) }
          #upper(title)
        ],
      )
      v(0pt, weak: true)
      line(length: 100%, stroke: 1.1pt + p.accent)
      v(1.3pt, weak: true)
      line(length: 100%, stroke: 0.35pt + p.accent)
    })
  }

  // Dash bullet. Case leaflets use a slightly tighter bottom gap (0.22em).
  let note-item(content, gap: 0.24em) = pad(left: 0.2em, bottom: gap, grid(
    columns: (0.85em, 1fr),
    column-gutter: 0.3em,
    text(fill: p.accent, size: 0.8em, baseline: -0.08em)[◆],
    content,
  ))

  // Section-mark bullet for rules.
  let rule-item(content) = pad(left: 0.2em, bottom: 0.2em, grid(
    columns: (0.7em, 1fr),
    column-gutter: 0.3em,
    text(fill: p.accent, weight: "bold")[§],
    content,
  ))

  // Bold label + text, for numbered procedures.
  let step-item(label, content) = pad(left: 0.2em, bottom: 0.26em)[
    #text(fill: p.dark-accent, weight: "bold")[#label] #h(0.3em) #content
  ]

  // Round numbered badge.
  let badge(n, size: 1.4em) = circle(
    radius: size / 2, fill: p.accent, inset: 0pt,
    align(center + horizon, text(font: deco-font, size: size * 0.62, fill: white, top-edge: "cap-height", bottom-edge: "baseline")[#n]),
  )

  // Numbered entry with a badge, for lists people refer to by number.
  let numbered-item(n, content, gap: 0.36em) = pad(bottom: gap, grid(
    columns: (1.5em, 1fr),
    column-gutter: 0.5em,
    move(dy: -0.12em, align(center, badge(n))),
    content,
  ))

  // Framed box: manila wash, accent border, optional typed label in a notch.
  let callout(label: none, fill: manila, body) = {
    block(width: 100%, breakable: false, above: if label != none { 1.75em } else { 0.9em }, below: 0.9em, {
      block(
        width: 100%,
        fill: fill,
        stroke: (paint: p.accent, thickness: 0.8pt),
        inset: (x: 0.75em, top: if label != none { 0.85em } else { 0.6em }, bottom: 0.6em),
        radius: 1.5pt,
        body,
      )
      if label != none {
        place(top + left, dx: 0.6em, dy: -0.62em, box(
          fill: white,
          stroke: 0.8pt + p.accent,
          inset: (x: 0.45em, y: 0.24em),
          text(font: typed-font, size: 6.6pt, fill: p.dark-accent, tracking: 0.9pt)[#upper(label)],
        ))
      }
    })
  }

  // Icon tile: icon on the left, short text on the right.
  let icon-row(icon-name, title, content, size: 1.9em) = pad(bottom: 0.34em, grid(
    columns: (size, 1fr),
    column-gutter: 0.6em,
    align: (center + horizon, left + horizon),
    icon(icon-name, p.accent, size: size),
    [#text(font: deco-font, size: 8pt, fill: p.dark-accent, tracking: 0.6pt)[#upper(title)] \ #text(size: 8.3pt)[#content]],
  ))

  // Typewritten label, for small captions and kickers.
  let typed(body, size: 6.8pt, fill: p.dim, tracking: 1.2pt) = text(font: typed-font, size: size, fill: fill, tracking: tracking, body)

  // Rubber stamp, slightly askew.
  let stamp(body, angle: -6deg, size: 9pt) = rotate(angle, reflow: true, box(
    stroke: 1.4pt + p.accent,
    inset: 1.6pt,
    box(stroke: 0.5pt + p.accent, inset: (x: 0.55em, y: 0.3em),
      text(font: typed-font, size: size, fill: p.accent, tracking: 2pt)[#upper(body)]),
  ))

  // Index card for a case node (person, place, object): icon + name in a
  // tinted header, a tick box for "pinned on the board", then the text.
  let node-item(title, content, icon-name: none) = block(
    width: 100%, breakable: false, above: 0.75em, below: 0.75em,
    stroke: 0.6pt + p.accent, radius: 1.5pt, clip: true,
    {
      block(width: 100%, fill: p.tint, inset: (x: 0.55em, y: 0.42em), below: 0pt, grid(
        columns: if icon-name != none { (1.15em, 1fr, auto) } else { (1fr, auto) },
        column-gutter: 0.45em,
        align: horizon,
        ..if icon-name != none { (icon(icon-name, p.accent, size: 1.15em, paper: p.tint),) },
        text(font: deco-font, size: 8.2pt, fill: p.dark-accent, tracking: 0.7pt)[#upper(title)],
        box(width: 0.85em, height: 0.85em, stroke: 0.6pt + p.accent, fill: white),
      ))
      line(length: 100%, stroke: 0.6pt + p.accent)
      block(width: 100%, inset: (x: 0.6em, top: 0.45em, bottom: 0.55em), above: 0pt,
        text(size: 8.4pt)[#content])
    },
  )

  // Ruled writing area that fills the rest of the panel: a labelled box of
  // dotted lines for pencil notes. Needs a fixed-height parent (panelled).
  let write-area(label, hint: none, min-height: 22mm, pitch: 6mm) = {
    v(1.3em)
    block(width: 100%, height: 1fr, breakable: false, {
      layout(size => {
        let h = calc.max(size.height, min-height)
        block(width: 100%, height: h, stroke: 0.8pt + p.accent, radius: 1.5pt,
          inset: (x: 0.75em, top: 0.9em, bottom: 0.4em), {
            if hint != none { text(size: 7.2pt, fill: p.dim, style: "italic", hint) }
            layout(inner => {
              let n = calc.floor((inner.height - pitch * 0.4) / pitch)
              for i in range(calc.max(n, 1)) {
                place(top + left, dy: pitch * (i + 1) - pitch * 0.3,
                  line(length: 100%, stroke: (paint: p.rule-tint, thickness: 0.45pt, dash: "dotted")))
              }
            })
          })
        place(top + left, dx: 0.6em, dy: -0.62em, box(
          fill: white, stroke: 0.8pt + p.accent, inset: (x: 0.45em, y: 0.24em),
          text(font: typed-font, size: 6.6pt, fill: p.dark-accent, tracking: 0.9pt)[#upper(label)],
        ))
      })
    })
  }

  // Wraps panel content so the footer always sits at the bottom of the cell.
  // Relies on the outer grid row being a fixed height (panel-h).
  let panelled(main-content, footer-text) = grid(
    rows: (1fr, auto),
    main-content,
    {
      deco-rule()
      v(0.3em)
      align(center, typed(upper(footer-text), size: 6.2pt, fill: p.footer-dim, tracking: 1.1pt))
    },
  )

  // The agency mark: fox head with the agency name, used to sign covers.
  let agency-mark(size: 9mm) = icon("fox", p.accent, size: size)

  // Kicker that opens every cover.
  let cover-kicker() = {
    v(0.4em)
    agency-mark(size: 8mm)
    v(0.25em)
    typed([THE FOUR FOXES DETECTIVE AGENCY], size: 6.6pt, fill: p.dark-accent, tracking: 1.6pt)
    v(0.1em)
    typed([EST. 1923 · NEW YORK], size: 5.8pt, tracking: 1.6pt)
    v(0.2em)
    deco-rule(length: 72%)
    v(0.55em)
  }

  // Cover title: one or more upper-case lines in the deco face.
  // With `size: auto` the lines shrink to fit `max-width` of the panel,
  // capped at `max-size`, so long titles no longer need hand-tuned sizes.
  let cover-title(
    lines,
    size: auto,
    max-size: 22pt,
    max-width: 90%,
    tracking: 0.65pt,
    gap: 0.1em,
  ) = {
    let lines = if type(lines) == array { lines } else { (lines,) }
    let style(s, body) = text(font: deco-font, size: s, fill: p.dark-accent, tracking: tracking)[#upper(body)]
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

  // Back cover: the agency mark on a sunburst, then centred italic verses.
  let back-cover-verses(heading, verses) = {
    v(1fr)
    align(center)[
      #box(width: 44mm, height: 44mm, {
        place(center + horizon, sunburst(p.accent.lighten(84%), size: 44mm))
        place(center + horizon, circle(radius: 11mm, fill: white, stroke: 0.9pt + p.accent))
        place(center + horizon, agency-mark(size: 13mm))
      })
      #v(0.5em)
      #text(font: deco-font, size: 15pt, fill: p.dark-accent, tracking: 1.4pt)[#upper(heading)]
      #v(0.1em)
      #typed([DETECTIVE AGENCY · 1923–1951], size: 6.6pt, tracking: 1.8pt)
      #v(0.45em)
      #deco-rule(length: 58%)
      #v(0.7em)
      #for (i, verse) in verses.enumerate() {
        if i > 0 { v(0.45em) }
        text(size: 8.95pt, fill: p.text-col, style: "italic")[#verse]
      }
      #v(0.55em)
      #deco-rule(length: 58%)
    ]
    v(1.3fr)
  }

  // Frame for a cover panel: thin double border with deco corner squares.
  let cover-frame(body) = block(width: 100%, height: 100%, {
    let s = 0.45pt + p.accent
    place(top + left, rect(width: 100%, height: 100%, stroke: 1.1pt + p.accent))
    place(top + left, dx: 1.6mm, dy: 1.6mm, rect(width: 100% - 3.2mm, height: 100% - 3.2mm, stroke: s))
    for (al, dx, dy) in ((top + left, -1mm, -1mm), (top + right, 1mm, -1mm), (bottom + left, -1mm, 1mm), (bottom + right, 1mm, 1mm)) {
      place(al, dx: dx, dy: dy, rotate(45deg, square(size: 2mm, fill: p.accent)))
    }
    pad(x: 4.2mm, top: 3.4mm, bottom: 3mm, body)
  })

  (
    hrule: hrule,
    deco-rule: deco-rule,
    section-head: section-head,
    note-item: note-item,
    rule-item: rule-item,
    step-item: step-item,
    badge: badge,
    numbered-item: numbered-item,
    callout: callout,
    icon-row: icon-row,
    typed: typed,
    stamp: stamp,
    node-item: node-item,
    write-area: write-area,
    panelled: panelled,
    agency-mark: agency-mark,
    cover-kicker: cover-kicker,
    cover-title: cover-title,
    back-cover-verses: back-cover-verses,
    cover-frame: cover-frame,
  )
}

// ── Trifold render ────────────────────────────────────────────────────────────
//
// PRINT AND FOLD (the one copy of these instructions; site/index.html has the
// reader-facing version)
// 1. Print page 1 on one side of an A4 sheet, landscape.
// 2. Print page 2 on the back, flipping on the SHORT edge (duplex "short-edge
//    binding"). Long-edge flipping prints page 2 upside down.
// 3. With page 2 facing up, fold the right third in first, then fold the left
//    third over it. The cover ends up in front.
//
// Where each panel ends up once folded:
//
//   Page 1 (outside), left → right
//   ┌─────────────┬────────────────┬────────────────┐
//   │ FLAP        │ BACK           │ COVER          │
//   │ seen when   │ back of the    │ front of the   │
//   │ the cover   │ folded leaflet │ folded leaflet │
//   │ opens       │                │                │
//   │ (narrower)  │                │                │
//   └─────────────┴────────────────┴────────────────┘
//
//   Page 2 (inside), left → right
//   ┌────────────────┬────────────────┬─────────────┐
//   │ INSIDE LEFT    │ INSIDE CENTRE  │ INSIDE      │
//   │                │                │ RIGHT       │
//   │                │                │ folds in    │
//   │                │                │ (narrower)  │
//   └────────────────┴────────────────┴─────────────┘
//
// The narrower panel is the same strip of paper on both sides.

#let trifold(flap: [], back: [], cover: [], inside: ()) = {
  let row(cols, panels) = grid(
    columns: cols,
    gutter: col-gap,
    rows: (panel-h,),
    align: top,
    ..panels,
  )
  row((fold-in-w, panel-w, panel-w), (flap, back, cover))
  pagebreak()
  row((panel-w, panel-w, fold-in-w), inside)
}
