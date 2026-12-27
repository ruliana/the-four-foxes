// Photo cards for the players: one sheet per case, 15 cards to cut out.
//
// The case leaflet is for the GM only. These cards are what the players get:
// the GM hands one over when the players first hear of that person, place or
// object. A card carries a picture and a name, nothing else, so it gives away
// nothing the GM has not told yet. Events and Powers get no card, because a
// picture would settle what happened, or who is behind it, before play does.
//
// Print single-sided and cut along the dashed lines. The blank backs are for
// the players' notes.
//
// Pick the paper at compile time (default: a4):
//
//   typst compile --root . --font-path fonts --input paper=letter photo-cards/x.typ

#import "_style.typ": *

#let papers = (a4: (210mm, 297mm), letter: (215.9mm, 279.4mm))
#let paper = sys.inputs.at("paper", default: "a4")
#assert(paper in papers, message: "unknown paper \"" + paper + "\"; use one of: " + papers.keys().join(", "))
#let (paper-w, paper-h) = papers.at(paper)

// The sheet is laid out for A4 and scaled down to fit the shorter Letter page.
#let fit = calc.min(1, paper-h / 297mm)

// accent, dark-accent: the case leaflet's palette.
// pictures:            folder that holds the case's pictures, as a root path.
// people, places, objects: five ("Name", "picture.png") pairs each. Pictures
//                      are 4:3, like the portraits on the character leaflets.
#let photo-cards(
  accent: rgb("6a5637"),
  dark-accent: rgb("4f3c28"),
  title: "Case Title",
  pictures: "",
  people: (),
  places: (),
  objects: (),
) = {
  let palette = make-palette(accent: accent, dark-accent: dark-accent)
  let (typed, ..) = kit(palette)
  set page(width: paper-w, height: paper-h, margin: 0pt, fill: palette.bg)
  set text(font: body-font, fill: palette.text-col, lang: "en")

  let (picture-w, picture-h) = (60mm, 45mm)
  let card(name, picture, icon-name) = box(width: 64mm, height: 54.6mm, inset: 2mm, {
    box(
      width: picture-w, height: picture-h, clip: true, stroke: 0.8pt + accent,
      image(pictures + "/" + picture, width: picture-w, height: picture-h, alt: name),
    )
    v(1.4mm, weak: true)
    box(width: picture-w, height: 5mm, align(center + horizon, {
      let label(size) = text(font: deco-font, size: size, fill: dark-accent, tracking: 0.5pt, upper(name))
      icon(icon-name, accent, size: 3.2mm)
      h(1.4mm)
      // Long names shrink to stay on one line.
      context {
        let room = picture-w - 7mm
        label(8pt * calc.min(1, room / measure(label(8pt)).width))
      }
    }))
  })
  let cards(pairs, icon-name) = pairs.map(((name, picture)) => card(name, picture, icon-name))

  align(center + horizon, scale(fit * 100%, reflow: true, box(width: 192mm, {
    align(center, typed(size: 6pt, tracking: 1pt,
      upper(title) + [ · PHOTO CARDS · HAND ONE OVER WHEN THE PLAYERS FIRST HEAR OF IT]))
    v(5mm, weak: true)
    grid(
      columns: (64mm,) * 3,
      stroke: (paint: luma(150), thickness: 0.4pt, dash: "dashed"),
      ..cards(people, "person"),
      ..cards(places, "place"),
      ..cards(objects, "object"),
    )
  })))
}
