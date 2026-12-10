// Trifold A4-landscape case leaflet template for The Four Foxes RPG.
//
// A case file only supplies data (palette, cover text, seeds, nodes); this
// template owns the layout.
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
//   │  BACK COVER   │  CASE PREMISE            │  COVER        │
//   │  other seeds  │  tone · events · powers  │  title +      │
//   │               │                          │  case hook    │
//   └───────────────┴──────────────────────────┴───────────────┘
//
// Page 2 — inside faces (left → right when sheet is flat):
//
//   ┌───────────────────┬──────────────────────┬──────────────────────┐
//   │  PEOPLE           │  PLACES              │  OBJECTS             │
//   │  faces and roles  │  tone and mood       │  descriptions only   │
//   └───────────────────┴──────────────────────┴──────────────────────┘
//
// DATA SHAPES
// ───────────
// title:            a string, or an array of strings (one per cover line)
// title-size:       auto (fit to panel width) or a length to force a size
// tone:             array of content
// seeds, events,
// powers:           array of ("Name", [text]) pairs → "*Name* — text"
// people, places,
// objects:          array of ("Name", [text]) pairs → node headings

#import "_style.typ": *

#let case-leaflet(
  // ── Colour palette ────────────────────────────────────────────────────────
  accent:      rgb("6a5637"),
  dark-accent: rgb("4f3c28"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
  bg:          white,

  // ── Cover ─────────────────────────────────────────────────────────────────
  title:          "Case Title",
  title-size:     auto,
  title-tracking: 0.65pt,
  tagline:        none,
  summary:        [],
  use-when:       [],

  // ── Back cover ────────────────────────────────────────────────────────────
  seeds-intro: [],
  seeds:       (),

  // ── Premise ───────────────────────────────────────────────────────────────
  premise: [],
  tone:    (),
  events:  (),
  powers:  (),

  // ── Nodes ─────────────────────────────────────────────────────────────────
  people:  (),
  places:  (),
  objects: (),

  body,
) = {
  let palette = make-palette(
    accent: accent,
    dark-accent: dark-accent,
    dim: dim,
    footer-dim: footer-dim,
    text-col: text-col,
    bg: bg,
  )
  show: page-setup.with(palette)
  let (hrule, section-head, note-item, node-item, panelled, cover-kicker, cover-title) = kit(palette)

  // Case leaflets use a slightly tighter bullet gap than rules leaflets.
  let case-note(content) = note-item(content, gap: 0.22em)
  let named-notes(pairs) = for (name, text) in pairs { case-note[*#name* — #text] }
  let nodes(pairs) = for (name, text) in pairs { node-item(name, text) }

  // Page 1 · right column ─── COVER
  let panel-cover = panelled(
    {
      align(center)[
        #cover-kicker()
        #cover-title(title, size: title-size, tracking: title-tracking)
        #v(0.4em)
        #hrule(length: 72%, weight: 0.5pt)
        #if tagline != none [
          #v(0.55em)
          #text(size: 8.1pt, fill: dim, style: "italic")[#tagline]
        ]
        #v(0.55em)
        #hrule(length: 40%, weight: 0.4pt)
      ]
      v(1.05em)
      [
        #set text(size: 8.2pt)
        #set par(leading: 0.5em, justify: true)
        #summary

        #v(0.45em)

        #use-when
      ]
    },
    [Case Leaflet · The Four Foxes],
  )

  // Page 1 · left column ─── BACK COVER
  let panel-back-cover = panelled(
    {
      section-head("Other Seeds")
      seeds-intro
      v(0.22em)
      named-notes(seeds)
    },
    [Other Seeds · Same Material · Different Cases],
  )

  // Page 1 · centre column ─── CASE FRAME
  let panel-premise = panelled(
    {
      section-head("Case Premise")
      premise

      section-head("Tone")
      for t in tone { case-note(t) }

      section-head("Events")
      named-notes(events)

      section-head("Powers")
      named-notes(powers)
    },
    [Premise · Events · Powers],
  )

  // Page 2 ─── PEOPLE · PLACES · OBJECTS
  let panel-people = panelled(
    { section-head("People"); nodes(people) },
    [People · Faces in the Case],
  )
  let panel-places = panelled(
    { section-head("Places"); nodes(places) },
    [Places · Tones and Atmosphere],
  )
  let panel-objects = panelled(
    { section-head("Objects"); nodes(objects) },
    [Objects · Relics and Evidence],
  )

  trifold(
    outside: (panel-back-cover, panel-premise, panel-cover),
    inside:  (panel-people, panel-places, panel-objects),
  )

  body
}
