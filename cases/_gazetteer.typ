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
) = {
  let palette = make-palette(
    accent: accent, dark-accent: dark-accent, dim: dim,
    footer-dim: footer-dim, text-col: text-col,
  )
  show: page-setup.with(palette)
  let (
    section-head, note-item, callout, typed, panelled,
    cover-kicker, cover-title, back-cover-verses, cover-frame, deco-rule, stamp,
  ) = kit(palette)

  let place-entry(pl) = {
    section-head(pl.name, icon-name: "place")
    block(below: 0.55em, text(size: 7.6pt, fill: palette.dim, style: "italic")[
      #pl.line In _#pl.case;_.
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
        #stamp([Gazetteer])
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
    [The Four Foxes Detective Agency · 1926],
  ))

  let panel-back = panelled(
    back-cover-verses("The Four Foxes", verses),
    [Diceless Roleplaying · 1926],
  )

  let panel-flap = panelled(
    {
      set text(size: 8.4pt)
      set par(justify: true)
      section-head("The World, " + season)
      for item in world { note-item(item) }
      callout(label: "How to use it", [
        #set text(size: 8pt)
        Each case in the arc happens in one of the places inside. Read its entry before play: what the place is like this year, who runs it, its money, its law, how the foxes get there, and a few local words. Where a case leaves its place unnamed, the entry suggests a real one; use it or ignore it.
      ])
    },
    [The World · How to Use It],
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
    callout(label: "Between the places", [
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
      inside(places.slice(4), extra: between-box, footer: places.slice(4).map(p => p.name).join(" · ") + " · Travel"),
    ),
  )
}
