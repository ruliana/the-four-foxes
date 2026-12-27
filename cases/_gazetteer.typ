// Gazetteer template — The Four Foxes, 1926
// One leaflet per arc: what each place in the arc's cases was like in 1926.
//
// Print formats, fold instructions and panel geometry live in ../_print.typ.
//
// Page 1 — outside:  FLAP: the world that season + how to use | BACK: verses | COVER: title
// Page 2 — inside:   two places | two places | one place + travel between them
//
// A place is a dictionary:
//   (name: "Osaka", case: "The Glass Men of Bleak Arcade",
//    line: [one sentence: what the place is],
//    facts: (("In 1926", [...]), ("Who runs it", [...]), ("Money", [...]),
//            ("Law", [...]), ("Getting there", [...]), ("Words", [...])))
// Places the cases leave unnamed get a suggested real region in `line`.
// Never mention the films or tales an arc is seeded from.

#import "../_style.typ": *

#let gazetteer(
  accent: rgb("4d6b62"),
  dark-accent: rgb("304841"),
  dim: rgb("6a6157"),
  footer-dim: rgb("70675d"),
  text-col: rgb("241d19"),
  arc: ("The Storm", "Season"),
  season: "Spring 1926",
  cover-line: [],
  cover-text: [],
  verses: (),
  world: (),
  places: (),
  between: (),
  lang: "en", // language of the fixed text: "en" or "pt" (see _strings.typ)
) = {
  let palette = make-palette(
    accent: accent, dark-accent: dark-accent, dim: dim,
    footer-dim: footer-dim, text-col: text-col,
  )
  show: page-setup.with(palette, lang: lang)
  let s = strings.at(lang)
  let g = s.gazetteer
  let (
    section-head, note-item, callout, typed, panelled,
    cover-kicker, cover-title, back-cover-verses, cover-frame, deco-rule, stamp,
  ) = kit(palette, lang: lang)

  let place-entry(pl) = {
    section-head(pl.name, icon-name: "place")
    block(below: 0.55em, text(size: 7.6pt, fill: palette.dim, style: "italic")[
      #pl.line #(g.in-case)(pl.case)
    ])
    for (label, body) in pl.facts {
      par(justify: true)[#text(fill: palette.dark-accent, weight: "bold")[#label.] #body]
      v(-0.45em)
    }
  }

  let panel-cover = cover-frame(panelled(
    {
      align(center)[
        #cover-kicker()
        #v(1.2em)
        #stamp(g.stamp)
        #v(0.9em)
        #cover-title(arc, max-size: 24pt, gap: 0.15em, tracking: 1pt)
        #v(0.3em)
        #typed(upper(season), size: 7pt, fill: palette.dark-accent, tracking: 1.6pt)
        #v(0.5em)
        #deco-rule(length: 60%)
        #v(0.5em)
        #text(font: display-font, size: 11pt, fill: palette.dim, style: "italic")[#cover-line]
      ]
      v(1.4em)
      {
        set text(size: 8.4pt)
        set par(leading: 0.5em, justify: true)
        cover-text
      }
    },
    s.agency-1926,
  ))

  let panel-back = panelled(
    back-cover-verses("The Four Foxes", verses),
    s.diceless,
  )

  let panel-flap = panelled(
    {
      set text(size: 8.4pt)
      set par(justify: true)
      section-head((g.world)(season))
      for item in world { note-item(item) }
      callout(label: g.how-head, [
        #set text(size: 8pt)
        #g.how
      ])
    },
    g.flap-footer,
  )

  let inside(pls, extra: none, footer: "") = panelled(
    {
      set text(size: 8.4pt)
      for pl in pls { place-entry(pl) }
      if extra != none { extra }
    },
    footer,
  )

  let between-box = if between.len() > 0 {
    callout(label: g.between, [
      #set text(size: 7.8pt)
      #for b in between { note-item(b, gap: 0.15em) }
    ])
  }

  trifold(
    flap: panel-flap,
    back: panel-back,
    cover: panel-cover,
    inside: (
      inside(places.slice(0, 2), footer: places.slice(0, 2).map(p => p.name).join(" · ")),
      inside(places.slice(2, 4), footer: places.slice(2, 4).map(p => p.name).join(" · ")),
      inside(places.slice(4), extra: between-box, footer: places.slice(4).map(p => p.name).join(" · ") + " · " + g.travel),
    ),
  )
}
