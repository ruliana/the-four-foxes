---
name: the-four-foxes
description: Support work on The Four Foxes game in this repository. Use when creating or revising characters, cases, game-master materials, rules text, image prompts, Typst leaflets or templates, assets, printer-friendly layout, or when compiling and previewing PDFs for this project.
compatibility: macOS or Linux with `typst` and the `Linux Libertine` font installed (`Linux Libertine` or `Linux Libertine O`).
---

# The Four Foxes Skill

Project skill for working on The Four Foxes in this repository.

This skill now routes specialized work into smaller reference documents. Read this file first, then read the relevant reference docs fully before changing content or code.

## Use this skill when

- working on anything related to The Four Foxes game in this repository
- editing `_style.typ`, `_character-template.typ`, or `_case-template.typ`
- editing any `characters/*-fox.typ` sheet
- editing `game-master/gm-leaflet.typ` or `game-master/case-board.typ`
- creating or revising cases, clues, suspects, twists, node lists, or GM-facing material
- drafting or revising a character's name, nickname, motto, description, play notes, or Personal Particulars
- drawing or changing a character portrait, or refining prompts for location illustrations
- copying approved generated images into the project and wiring them into a character sheet
- compiling a leaflet to PDF
- fixing layout, color, font, spacing, rendering, overflow, or printer-friendliness issues
- checking whether a Typst change rendered correctly instead of only compiling

## First principles

- Read the full target Typst file before editing it.
- If the task is content-heavy, read the relevant reference docs before drafting.
- Preserve the repo's printer-friendly output unless the user explicitly asks otherwise.
- Compile after meaningful Typst changes.
- Preview rendered output after compiling; a successful compile is not enough.
- Keep new material aligned with the game's 1926 pulp-detective / occult-mystery tone.
- Prefer concise, playable, table-usable writing over encyclopedic filler.

## Repository entry points

- `_style.typ` — shared fonts, palette, helper kit (imports `_print.typ`)
- `_print.typ` — print formats, geometry, `trifold()`, and the only copy of the print/fold instructions
- `_character-template.typ` — character trifold template (`leaflet`)
- `_case-template.typ` — case trifold template (`case-leaflet`); case files are data only
- `characters/*-fox.typ` — character-specific sheets using the template
- `game-master/gm-leaflet.typ` — GM-facing leaflet about diceless play and scene framing
- `game-master/case-board.typ` — the Case Board: pins, strings, how a case grows and gets solved
- `game-master/case-in-play.typ` — A Case in Play: a worked example of the Case Board, seed to Solve
- `cases/*.typ` — case data passed to `case-leaflet`
- `photo-cards/*.typ` — the players' picture cards, one sheet per case, built with `_photo-cards-template.typ`
- `pt-br/` — the same leaflets in Brazilian Portuguese; `_strings.typ` holds the templates' fixed text in both languages
- `assets/` — generated portraits and other sheet-ready images
- `references/` — this skill's guidance documents
- `scripts/compile-all.sh` — compile all leaflets (skips `_*.typ` partials)
- `scripts/preview-pdf.sh` — render PNG previews of both pages of a leaflet
- `scripts/portrait.py` — draw, change and finish character portraits in the house style

## Read these references for the matching task

### For repository structure, layout assumptions, or shared template facts
Read:
- `references/repository-map.md`

### For case creation, case trifolds, node writing, or media-inspired case adaptation
Read:
- `references/case-design.md`
- `references/repository-map.md`
- `references/typst-layout-and-qa.md` if you will edit Typst or compile

### For GM leaflet or case board work
Read:
- `references/rules-leaflets.md`
- `references/repository-map.md`
- `references/typst-layout-and-qa.md`

### For character creation or revision
Read:
- `references/character-design.md`
- `references/repository-map.md`
- `references/typst-layout-and-qa.md` if you will edit Typst or compile

### For any change to leaflet or site text, or for translating
Read:
- `references/translation.md`

### For character portraits or location image prompts
Read:
- `references/image-direction.md`
- `references/repository-map.md` if the prompt is for a sheet asset

### For compiling, previewing, layout debugging, template edits, or render QA
Read:
- `references/typst-layout-and-qa.md`
- `references/troubleshooting.md`

## Fast baseline facts

- The default output is a **2-page A4 landscape trifold**.
- Layout is authored once at **A4 landscape** size; `_print.typ` scales it to 4 print formats: `a4-double-sided` (default), `letter-double-sided`, `a4-single-sided`, `letter-single-sided`. Pick one with `--input format=<name>`. Panels only ever get larger than A4, so if a leaflet fits A4 double-sided it fits all four.
- Outside page, left → right: **flap** (opens first, back of the fold-in panel), **back cover**, **cover**. `trifold(flap:, back:, cover:, inside: (left, centre, right))`.
- The fold-in panel (outside left, inside right) is 2 mm narrower. Don't hardcode widths; use `panel-w` (cover width) or `layout()`.
- Nothing warns when a panel overflows: preview and check that the text clears the footer rule, especially on the narrow flap and inside-right panels.
- The layout uses a **3-column grid** on each page.
- `panel-h` is **190mm** on A4 (taller on Letter double-sided). Print geometry lives in `_print.typ`.
- There is normally exactly one `pagebreak()` between the outside and inside pages.
- The project uses **Linux Libertine**; font names live only in `_style.typ` (`body-font`, `display-font`).
- Preferred output is **printer-friendly**: white background, dark text, muted accents.
- Character sheets use **Personal Particulars** as a single mixed list under `particulars-items`.
- The cover portrait slot is short and horizontal, so art must survive small printed size.

## Reference index

- [Repository map and baseline facts](references/repository-map.md)
- [Case design](references/case-design.md)
- [Rules leaflets](references/rules-leaflets.md)
- [Character design](references/character-design.md)
- [Image direction](references/image-direction.md)
- [Translation (Brazilian Portuguese)](references/translation.md)
- [Typst layout and QA](references/typst-layout-and-qa.md)
- [Troubleshooting](references/troubleshooting.md)
