#!/bin/bash
# Render PNG previews of a leaflet (both pages) and print their paths.
#
# Usage: preview-pdf.sh <leaflet.typ | leaflet.pdf> [format]
#
# format: a print format from _print.typ (default a4-double-sided).
#
# Works on any OS: a .typ file (or a .pdf with a .typ beside it) is rendered
# straight from source by Typst. A lone PDF falls back to pdftoppm (Poppler)
# or, on macOS, qlmanage (first page only).
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $0 <leaflet.typ | leaflet.pdf> [format]" >&2
  exit 1
fi

input="$1"
format="${2:-a4-double-sided}"
root="$(cd "$(dirname "$0")/../../../.." && pwd)"
outdir="${TMPDIR:-/tmp}/four-foxes-preview"
mkdir -p "$outdir"

src="$input"
case "$input" in
  *.pdf) [ -f "${input%.pdf}.typ" ] && src="${input%.pdf}.typ" ;;
esac
name="$(basename "${src%.*}")"

if [[ "$src" == *.typ ]]; then
  rm -f "$outdir/$name"-[0-9]*.png
  typst compile --root "$root" --font-path "$root/fonts" --input format="$format" --format png --ppi 144 "$src" "$outdir/$name-{p}.png"
  ls "$outdir/$name"-[0-9]*.png
elif command -v pdftoppm >/dev/null 2>&1; then
  pdftoppm -png -r 144 "$src" "$outdir/$name"
  ls "$outdir/$name"-*.png
elif command -v qlmanage >/dev/null 2>&1; then
  qlmanage -t -s 2000 -o "$outdir" "$src" >/dev/null 2>&1
  echo "$outdir/$(basename "$src").png"
else
  echo "No previewer found: pass the .typ source, or install poppler (pdftoppm)." >&2
  exit 1
fi
