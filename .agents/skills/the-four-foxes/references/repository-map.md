# Repository Map and Baseline Facts

Use this reference when you need structure, layout assumptions, or repo-wide facts.

## Project map

- `_style.typ` — shared fonts, `make-palette`, `page-setup`, the helper `kit(palette)`; imports `_print.typ`
- `_print.typ` — print formats, geometry (`panel-h`, `col-gap`, `panel-w`), `trifold()`, print/fold instructions
- `_character-template.typ` — character trifold template (`leaflet`)
- `_case-template.typ` — case trifold template (`case-leaflet`)
- `_strings.typ` — every fixed word the templates print, in English (`en`) and Brazilian Portuguese (`pt`); a leaflet picks with `lang:`
- `pt-br/` — the Brazilian Portuguese leaflets, same folders and file names as the English ones (see `translation.md`)
- `characters/*-fox.typ` — character-specific files that import the template and override palette and content
- `game-master/gm-leaflet.typ` — GM-facing trifold about diceless play, scene framing, stakes, and improvisation
- `game-master/case-board.typ` — the Case Board: the GM-only board of pins and strings that grows during play until the case is solved
- `game-master/case-in-play.typ` — A Case in Play: one full Pell Street case on the board, beat by beat, seed to Solve
- `game-master/scene-maker.typ` — The Scene Maker: two landscape pages (not a trifold). Front: every Particular as rows and columns, blank cells for scene ideas. Back: pairings (foils, enablers, clashes, echoes), cannot traps, spotlight tick strip
- `game-master/scene-card.typ` — The Scene Card: four fill-in cards per sheet (spotlight, want, obstacle, first line, three options with time/position/exposure/damage boxes, mark left); back: price tags and dilemma shapes
- `game-master/case-pressure.typ` — Case Pressure: one fill-in page per case (off-screen moves, three set pieces with Particular numbers, four spotlight beats)
- `game-master/_sheet.typ` — shared page setup, header and the short Particular labels (1–27) for the sheets; must track characters/
- `cases/*.typ` — case data (palette, cover text, seeds, premise, people/places/objects) passed to `case-leaflet`
- `cases/_powers.typ` — the shared Power cards; cases list their Powers by name from here (skipped by the build because of the `_`)
- `_photo-cards-template.typ` — photo card sheet template (`photo-cards`); paper is `--input paper=a4|letter`, not a trifold format
- `photo-cards/<case>-photo-cards.typ` — a case's 15 player cards: names and picture files. Names must match the case leaflet
- `assets/photo-cards/<case>/` — the pictures on those cards, 1200 x 900
- `assets/` — the foxes' portraits (`<name>-fox.png`), their shared style reference (`portrait-style.png`), and other sheet-ready images
- output PDFs are compiled next to each leaflet source file but are git-ignored; CI builds and publishes them
- character sheets use a single `particulars-items` list under the heading **Personal Particulars**
- the template accepts an optional `portrait` path for the cover image slot

The project usually uses this pattern:

```typst
#import "../_character-template.typ": leaflet

#show: leaflet.with(
  accent: rgb("49612f"),
  name: "Larry Fox",
  ...
)
```

Case files follow the same idea:

```typst
#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  accent: rgb("4d6b62"),
  title: ("Thunder Over", "Pell Street"),  // one string per cover line
  // title-size: auto fits the panel; pass a length to force it
  seeds:  (("Wedding Seed", [...]), ...),  // ("Name", [text]) pairs
  people: (("The Runaway Bride", [...]), ...),
  ...
)
```

Bespoke leaflets (the GM and case board leaflets) import `_style.typ` directly:

```typst
#import "../_style.typ": *
#let palette = make-palette(accent: rgb("4d3a5c"), dark-accent: rgb("352840"))
#show: page-setup.with(palette)
#let (section-head, note-item, panelled) = kit(palette)
...
#trifold(flap: f, back: b, cover: c, inside: (left, centre, right))
```

## Baseline facts for this repo

- The leaflet format is a **2-page A4 landscape trifold**.
- Layout is authored once at **A4 landscape** size; `_print.typ` scales it to 4 print formats: `a4-double-sided` (default), `letter-double-sided`, `a4-single-sided`, `letter-single-sided`. Pick one with `--input format=<name>`. Panels only ever get larger than A4, so if a leaflet fits A4 double-sided it fits all four.
- Outside page, left → right: **flap** (opens first, back of the fold-in panel), **back cover**, **cover**. `trifold(flap:, back:, cover:, inside: (left, centre, right))`.
- The fold-in panel (outside left, inside right) is 2 mm narrower. Don't hardcode widths; use `panel-w` (cover width) or `layout()`.
- Nothing warns when a panel overflows: preview and check that the text clears the footer rule, especially on the narrow flap and inside-right panels.
- The template uses a **3-column grid** on each page.
- `panel-h` is **190mm** on A4 (A4 height `210mm` minus `10mm` top and bottom); `_print.typ` derives it per format.
- There is normally a single `pagebreak()` between the outside and inside faces. Preserve it unless you intentionally redesign the document.
- Fonts are defined once in `_style.typ` and accept either **Linux Libertine** or **Linux Libertine O**.
- The preferred output is **printer-friendly**: white background, dark body text, muted accent colors, and light fills.
- The cover panel contains a **wide horizontal portrait slot** only **68mm** tall. Images must read clearly at small printed size.
- The template can show a generated portrait through the `portrait` argument; if omitted, it falls back to a placeholder box.
- The inside center panel of a character sheet is **Personal Particulars**.
- Personal Particulars are written as a **single mixed list of concrete statements**.

## Important page orders

For character sheets built from `_character-template.typ`:

- outside page order is `[BACK COVER | RULES | COVER]`
- inside page order is `[HOW TO PLAY | PERSONAL PARTICULARS | RULES]`

For custom trifolds, preserve clear page-order comments and keep outside vs inside spreads obvious in the source.

## House expectations

- Favor readable, compact, print-safe layouts.
- Use restrained typography and muted color.
- New documents should feel like period handouts, not modern UI.
- If a document is for case content, node lists should be legible at leaflet scale and should scan quickly.
