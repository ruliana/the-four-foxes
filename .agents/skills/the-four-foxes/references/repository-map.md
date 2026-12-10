# Repository Map and Baseline Facts

Use this reference when you need structure, layout assumptions, or repo-wide facts.

## Project map

- `_style.typ` — shared fonts, geometry (`panel-h`, `col-gap`, `panel-w`), `make-palette`, `page-setup`, the helper `kit(palette)`, and `trifold()`
- `_character-template.typ` — character trifold template (`leaflet`)
- `_case-template.typ` — case trifold template (`case-leaflet`)
- `characters/*-fox.typ` — character-specific files that import the template and override palette and content
- `game-master/gm-leaflet.typ` — GM-facing trifold about diceless play, scene framing, stakes, and improvisation
- `game-master/case-board.typ` — the Case Board: a visible board of pins and strings that grows during play until the case is solved
- `cases/*.typ` — case data (palette, cover text, seeds, premise, people/places/objects) passed to `case-leaflet`
- `assets/` — generated portraits and other sheet-ready image assets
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
#trifold(outside: (back, middle, cover), inside: (left, centre, right))
```

## Baseline facts for this repo

- The leaflet format is a **2-page A4 landscape trifold**.
- The template uses a **3-column grid** on each page.
- `panel-h` is **190mm**, assuming A4 height `210mm` and vertical margins of `10mm` top and bottom.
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
