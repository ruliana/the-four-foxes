# The Four Foxes

A Typst project for **printer-friendly trifold leaflets** for a **diceless pulp-detective RPG** set in **1926**.

This repository is organized around **content ownership** rather than a fixed list of current documents. The goal is to keep the project easy to grow: new characters, new GM material, and new cases should have an obvious place to live without the README needing constant maintenance.

<p align="center">
  <img src="./assets/readme/moe-leaflet-thumbnail.png" alt="Preview of a Four Foxes trifold leaflet" width="900" />
</p>

## At a glance

- **Format:** trifolds in 4 print formats: A4 or US Letter, double-sided or single-sided (folded in half). See `_print.typ`.
- **Tooling:** [Typst](https://typst.app/)
- **Theme:** 1920s detective / pulp adventure / occult mystery
- **System style:** diceless, fiction-first, character-driven
- **Output:** printable PDFs for players and the GM

## What lives here

The project currently supports four main kinds of material:

- **characters** — playable foxes and other character leaflets
- **game-master** — GM-facing guidance, procedure, and reference material
- **cases** — mystery-specific scenario leaflets and reusable case content
- **photo-cards** — one sheet of cut-out picture cards per case, for the players

Around those, the repository also keeps:

- **assets** — portraits, preview images, and other art
- **shared Typst infrastructure** at the repository root — `_style.typ` (fonts, palette, drawing helpers), `_print.typ` (print formats and geometry) plus one template per leaflet kind
- **project docs and agent guidance** under `.agents/` — workflow notes, references, QA guidance, and helper scripts

## Repository organization

```text
.
├── characters/    # playable character leaflets
├── game-master/   # GM-facing procedure, play guidance, and reference leaflets
├── cases/         # case-specific mysteries and scenario material
├── photo-cards/   # picture cards for the players, one sheet per case
├── pt-br/         # the same leaflets in Brazilian Portuguese
├── assets/        # portraits, preview images, and other artwork
├── fonts/         # vendored display fonts (Limelight, Special Elite) + licenses
├── _print.typ               # print formats, page geometry, trifold(), print instructions
├── _style.typ               # shared fonts, palette, helpers
├── _strings.typ             # the templates' fixed text, in English and Portuguese
├── _character-template.typ  # layout for character leaflets
├── _case-template.typ       # layout for case leaflets
├── _photo-cards-template.typ # layout for photo card sheets
├── site/                    # GitHub Pages download site (HTML, CSS, fonts)
├── .github/workflows/       # CI: builds leaflets + site, publishes Pages and releases
└── .agents/                 # project workflow docs, references, and helper scripts
```

## Why it is organized this way

This structure follows a few simple principles.

### 1. Organize by purpose, not by the current cast

The repo should still make sense when it grows beyond the current set of foxes and beyond the first few cases. Folder names describe **what a document is for**, not which exact files happen to exist today.

### 2. Keep content ownership clear

Each folder has a clear job:

- **characters/** owns player-facing character sheets
- **game-master/** owns GM procedure and table-running guidance
- **cases/** owns mystery-specific material

This prevents overlap and helps keep each leaflet focused.

### 3. Separate shared structure from authored content

The templates stay at the root because they are infrastructure, not content. Character and case files are pure data — palette, text, and lists — passed to their template. Fonts, spacing, and helpers are defined once in `_style.typ`, so a style change is one edit, not one per leaflet. The GM leaflets have bespoke layouts but still draw with the same helpers.

### 4. Source in the repo, output from CI

Only Typst sources live in git. PDFs are build output: CI compiles them on every push, so they can never drift out of sync with their source, and the repo stays light. Local builds still land next to their source file for easy previewing, but git ignores them.

### 5. Let the README stay stable as the project grows

The README describes the **system of organization**, not an ever-expanding inventory of filenames. That keeps it useful over time.

## Content principles

The organization reflects the design of the game itself.

### Characters are about vivid leverage and vivid gaps

Character leaflets should present strong archetypes, concrete Personal Particulars, and obvious limitations. They are not built for balance charts; they are built for memorable play.

### GM guidance and case procedure stay distinct

GM-facing advice should focus on **running diceless play**: telegraphing danger, framing scenes, stating stakes, and following consequences.

Case material should focus on **what the current mystery contains**: people, places, objects, events, powers. The relationships between them emerge on the GM’s case board during play.

### Compact leaflets should teach action, not collect trivia

These are small printable handouts. They work best when they communicate procedure, tone, and table-usable content quickly.

### Printer-friendly output is a first-class concern

The repo favors white backgrounds, dark text, muted accents, and layouts that still read well when physically printed and folded.

### Shared formatting should support many leaflets without flattening their identity

A common template keeps the project coherent, but each leaflet should still feel like it owns its voice and purpose.

## How the game reads

The leaflets are built around a few recurring ideas:

- There are **no dice**.
- Players ask what their character would know, notice, or expect.
- **Personal Particulars are absolute**: if one applies, it holds, and a *cannot* is never forced.
- **The story is the clock**: how long things take and how long damage lasts come from the fiction and its pace, not a scale.
- The real pressure is usually **time, exposure, position, or damage**.
- Damage becomes quirks (hindrances) or perks (damage that also opens something strange), and fades with story time and care.
- Nobody plans the truth of a case up front: the **case board**, the GM’s private web of pins and strings, grows as the foxes investigate, and the GM settles the truth in secret once the board points somewhere.

In other words: this is a game of strong fictional positioning, specific capabilities, and costs that matter because everyone can see them coming.

## Working in the repo

### Requirements

- `typst` installed and available in `PATH`
- the **Linux Libertine** font family installed — either family name works (`Linux Libertine` or `Linux Libertine O`; Debian/Ubuntu: `apt install fonts-linuxlibertine`). Typst prints an "unknown font family" warning for whichever of the two names is missing; that warning is harmless.
- the display fonts **Limelight** and **Special Elite** are vendored in `fonts/` (OFL / Apache 2.0); pass `--font-path fonts` to every `typst compile` (the scripts do)
- optional: `pdftoppm` (Poppler) to preview a PDF without its source

Check that the font is available:

```bash
typst fonts | grep -i "Linux Libertine"
```

### Compile one leaflet

```bash
typst compile --root . --font-path fonts ./characters/<leaflet>.typ ./characters/<leaflet>.pdf

# another print format: a4-double-sided (default), letter-double-sided,
# a4-single-sided, letter-single-sided
typst compile --root . --font-path fonts --input format=letter-single-sided ./characters/<leaflet>.typ
```

Use the same pattern for files in `game-master/` or `cases/`.

### Batch compile and preview

The project also includes helper scripts for compiling all leaflets and rendering PNG previews of a leaflet. Those live with the project workflow docs under `.agents/`.

### Continuous integration

Every push and pull request compiles all leaflets on GitHub Actions and attaches the PDFs as a workflow artifact. Each push to `master` also publishes the download site to **GitHub Pages** (source in `site/`, built by `scripts/build-site.sh` under `.agents/`) and refreshes a **latest** pre-release with the current PDFs, and pushing a tag such as `v1.0` publishes a versioned release.

## Adding new material

When adding something new, choose its folder by **what role it plays at the table**:

- add it to **characters/** if it is a player-facing character leaflet
- add it to **game-master/** if it teaches the GM how to run play or manage procedure
- add it to **cases/** if it belongs to a specific mystery or scenario

Every leaflet exists in English and in Brazilian Portuguese (`pt-br/`, same file names). When you change or add one, do the other too; the vocabulary is in `.agents/skills/the-four-foxes/references/translation.md`.

A few house rules help keep the structure clean:

- don't commit compiled PDFs; CI builds them (local builds land beside the source and are git-ignored)
- keep artwork in `assets/`
- new characters and cases should use `_character-template.typ` / `_case-template.typ`; a bespoke leaflet should still import `_style.typ` and use its helpers
- keep documents narrow in purpose rather than trying to make one leaflet do everything

## Project docs

If you want the full editing workflow, layout guidance, troubleshooting notes, and agent instructions, start in:

- `.agents/skills/the-four-foxes/`

That area contains reference docs for:

- character design
- case design
- GM and rules leaflets
- image direction
- Typst QA and troubleshooting
- helper scripts for compile and preview workflows

## Notes on assets

Image assets are stored in Git LFS (rules in `.gitattributes`). If you clone the repo and want the portrait art locally, make sure your Git LFS setup is working.

Compiled PDFs are not committed. Download them from the latest GitHub release or workflow run, or build them locally with the compile script.

---

Built in Typst for a very specific, moody little 1926 detective game.
