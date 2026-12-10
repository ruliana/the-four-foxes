# Troubleshooting

## Rendering shows Typst source code instead of formatted content

Symptom:
- the PDF contains literal strings like `text(...)`, `v(...)`, `line(...)`, or `rgb(...)`

Cause:
- code expressions inside a content block were written without `#`

Fix:
- inside `[...]`, change helper/function calls to `#text(...)`, `#v(...)`, `#line(...)`, etc.

## Compile fails with `invalid number suffix`

Symptom:
- Typst reports an error near a hex color such as `rgb("#7a6040")`

Fix:
- switch to `rgb("7a6040")`
- or use component form such as `rgb(122, 96, 64)`

## Compile warns about `Linux Libertine`

Check:

```bash
typst fonts | grep -i "Linux Libertine"
```

If missing on macOS:

```bash
brew install --cask font-linux-libertine
```

On Debian/Ubuntu:

```bash
sudo apt install fonts-linuxlibertine
```

`_style.typ` lists both family names (`Linux Libertine` and `Linux Libertine O`), so Typst always warns about the one you don't have. That single pair of warnings is expected. Worry only if `typst fonts` shows neither name.

## Output is not printer-friendly

Prefer these characteristics:
- white page background
- near-black body text
- restrained green/brown accent colors
- light gray or cream fills for boxes
- avoid heavy dark panels that waste ink

## Previewing PDFs in this repo

On macOS, render a preview image:

```bash
./.agents/skills/the-four-foxes/scripts/preview-pdf.sh ./characters/larry-fox.pdf
```

Then read the generated PNG and inspect:
- actual text instead of source code
- contrast
- spacing
- panel order
- footer placement
