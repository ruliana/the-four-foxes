// Trifold A4-landscape case leaflet template for The Four Foxes RPG.
//
// A case file only supplies data (palette, cover text, seeds, nodes); this
// template owns the layout.
//
// Print formats, fold instructions and panel geometry live in _print.typ.
//
// Page 1 — outside:  FLAP: other seeds | BACK: premise · events · powers | COVER: title, hook, tone
// Page 2 — inside:   PEOPLE | PLACES | OBJECTS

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
  let (
    hrule, deco-rule, section-head, note-item, node-item, callout, typed, stamp,
    panelled, cover-kicker, cover-title, cover-frame, agency-mark, write-area,
  ) = kit(palette)

  // Case leaflets use a slightly tighter bullet gap than rules leaflets.
  let case-note(content) = note-item(content, gap: 0.22em)
  let named-notes(pairs) = for (name, text) in pairs { case-note[*#name* — #text] }
  let nodes(pairs, icon-name) = for (name, text) in pairs { node-item(name, text, icon-name: icon-name) }

  // Page 1 · right column ─── COVER
  let panel-cover = cover-frame(panelled(
    {
      align(center)[
        #cover-kicker()
        #stamp([Case File], size: 10pt)
        #v(0.7em)
        #cover-title(title, size: title-size, tracking: title-tracking)
        #v(0.5em)
        #deco-rule(length: 60%)
        #if tagline != none [
          #v(0.5em)
          #block(width: 90%, text(size: 8.6pt, fill: dim, style: "italic")[#tagline])
        ]
      ]
      v(0.7em)
      [
        #set text(size: 8.3pt)
        #set par(leading: 0.5em, justify: true)
        #summary

        #v(0.3em)

        #use-when
      ]
      v(1fr)
      callout(label: "Tone", {
        set text(size: 8pt)
        for t in tone { case-note(t) }
      })
    },
    [Case Leaflet · The Four Foxes],
  ))

  // Page 1 · left column ─── FLAP: OTHER SEEDS
  let panel-seeds = panelled(
    {
      section-head("Other Seeds", icon-name: "pin")
      seeds-intro
      v(0.3em)
      for (name, body) in seeds {
        callout(label: name, {
          set text(size: 8.4pt)
          body
        })
      }
      v(1fr)
      align(center)[
        #agency-mark(size: 11mm)
        #v(0.2em)
        #typed([FROM THE FILES OF THE FOUR FOXES], size: 6.4pt, tracking: 1.4pt)
      ]
      v(0.6em)
    },
    [Other Seeds · Same Material · Different Cases],
  )

  // Page 1 · centre column ─── BACK: CASE PREMISE
  let panel-premise = panelled(
    {
      set text(size: 8.6pt)
      section-head("Case Premise")
      premise

      section-head("Events", icon-name: "event")
      named-notes(events)

      section-head("Powers", icon-name: "power")
      named-notes(powers)
    },
    [Premise · Events · Powers],
  )

  // Page 2 ─── PEOPLE · PLACES · OBJECTS
  let board-hint = typed([TICK A CARD WHEN ITS PIN GOES ON THE BOARD], size: 5.6pt, tracking: 0.8pt)
  let panel-people = panelled(
    { section-head("People", icon-name: "person"); board-hint; nodes(people, "person"); write-area("New faces in play", hint: [People who join the board during play.]) },
    [People · Faces in the Case],
  )
  let panel-places = panelled(
    { section-head("Places", icon-name: "place"); board-hint; nodes(places, "place"); write-area("New places in play", hint: [Places that join the board during play.]) },
    [Places · Tones and Atmosphere],
  )
  let panel-objects = panelled(
    { section-head("Objects", icon-name: "object"); board-hint; nodes(objects, "object"); write-area("New objects in play", hint: [Objects that join the board during play.]) },
    [Objects · Relics and Evidence],
  )

  trifold(
    flap:   panel-seeds,
    back:   panel-premise,
    cover:  panel-cover,
    inside: (panel-people, panel-places, panel-objects),
  )

  body
}
