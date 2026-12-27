// Trifold A4-landscape case leaflet template for The Four Foxes RPG.
//
// A case file only supplies data (palette, cover text, seeds, nodes); this
// template owns the layout.
//
// Print formats, fold instructions and panel geometry live in _print.typ.
//
// Page 1 — outside:  FLAP: other seeds · powers | BACK: premise · events | COVER: title, hook, tone
// Page 2 — inside:   PEOPLE | PLACES | OBJECTS (five cards each)
// Every pin is the same card with the same gap; no write-in space.

// DATA SHAPES
// ───────────
// title:            a string, or an array of strings (one per cover line)
// title-size:       auto (fit to panel width) or a length to force a size
// tone:             array of content
// seeds, events,
// powers:           three cards from cases/_powers.typ, e.g. (storm-court, deep-choir, black-reef-syndicate)
// crossovers:       array of ("Name", [text]) pairs → closing line on the matching power card
// people, places,
// objects:          array of ("Name", [text]) pairs → node headings
//
// CONTENT SHAPE (all five cases)
// ──────────────
// events:  five.  powers: three. The first power is the case's home power;
// the other two are the home powers of the two cases it is joined to on the
// power pentagram (see .agents/skills/the-four-foxes/references/case-design.md).
// people, places, objects: five each, about 50–70 words per card.

#import "_style.typ": *

#let case-leaflet(
  // ── Colour palette ────────────────────────────────────────────────────────
  accent:      rgb("6a5637"),
  dark-accent: rgb("4f3c28"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
  bg:          white,

  // Language of the fixed text: "en" or "pt" (see _strings.typ)
  lang:        "en",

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
  crossovers:  (),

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
  show: page-setup.with(palette, lang: lang)
  let s = strings.at(lang).case
  let (
    hrule, deco-rule, section-head, note-item, node-item, callout, typed, stamp,
    panelled, cover-kicker, cover-title, cover-frame, agency-mark,
  ) = kit(palette, lang: lang)

  // Case leaflets use a slightly tighter bullet gap than rules leaflets.
  let case-note(content) = note-item(content, gap: 0.22em)

  // Page 1 · right column ─── COVER
  let panel-cover = cover-frame(panelled(
    {
      align(center)[
        #cover-kicker()
        #stamp(s.stamp, size: 10pt)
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
      callout(label: s.tone, {
        set text(size: 8pt)
        for t in tone { case-note(t) }
      })
    },
    s.cover-footer,
  ))

  // Every pin (event, power, person, place, object) is the same card, with
  // the same fixed gap between cards. Leftover space sits below the last one.
  let card-gap = 0.8em
  let board-hint = typed(upper(s.board-hint), size: 5.6pt, tracking: 0.8pt)
  let cards(pairs, icon-name, size: 9.2pt) = {
    v(0.2em)
    for (name, body) in pairs {
      node-item(name, body, icon-name: icon-name, size: size, gap: card-gap)
    }
  }
  // A power card ends with the other cases it appears in.
  for (name, _) in crossovers {
    assert(powers.any(p => p.at(0) == name), message: "crossover line for a Power not in this case: " + name)
  }
  let power-pairs = powers.map(((name, body)) => {
    let hit = crossovers.find(c => c.at(0) == name)
    if hit == none { (name, body) } else {
      (name, [#body #text(fill: dim, style: "italic", hit.at(1))])
    }
  })

  // Page 1 · left column ─── FLAP: OTHER SEEDS · POWERS
  let panel-flap = panelled(
    {
      section-head(s.seeds, icon-name: "pin")
      seeds-intro
      v(0.2em)
      for (name, body) in seeds {
        callout(label: name, { set text(size: 8.2pt); body })
      }
      section-head(s.powers, icon-name: "power")
      board-hint
      cards(power-pairs, "power", size: 8.4pt)
    },
    s.flap-footer,
  )

  // Page 1 · centre column ─── BACK: PREMISE · EVENTS
  let panel-premise = panelled(
    {
      set text(size: 8.6pt)
      section-head(s.premise)
      premise
      section-head(s.events, icon-name: "event")
      board-hint
      cards(events, "event", size: 8.4pt)
    },
    s.premise-footer,
  )

  // Page 2 ─── PEOPLE · PLACES · OBJECTS
  let node-panel(heading, pairs, icon-name, footer) = panelled(
    { section-head(heading, icon-name: icon-name); board-hint; cards(pairs, icon-name) },
    footer,
  )
  let panel-people  = node-panel(s.people,  people,  "person", s.people-footer)
  let panel-places  = node-panel(s.places,  places,  "place",  s.places-footer)
  let panel-objects = node-panel(s.objects, objects, "object", s.objects-footer)

  trifold(
    flap:   panel-flap,
    back:   panel-premise,
    cover:  panel-cover,
    inside: (panel-people, panel-places, panel-objects),
  )

  body
}
