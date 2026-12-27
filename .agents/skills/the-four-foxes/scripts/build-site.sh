#!/bin/bash
# Build the GitHub Pages site into _site/: the static page from site/, every
# leaflet as a PDF in each print format (see _print.typ), a PNG of each
# leaflet's outside page (the site shows its cover third), and one ZIP of
# PDFs per format.
#
# PDFs are named <leaflet>-<format>.pdf, e.g. moe-fox-a4-single-sided.pdf.
# The photo cards are named <case>-photo-cards-<paper>.pdf and get their own ZIP
# per paper size.
# The Brazilian Portuguese leaflets in pt-br/ add the language to the name,
# e.g. moe-fox-pt-br-a4-single-sided.pdf, and get their own ZIPs.
set -euo pipefail

cd "$(dirname "$0")/../../../.."

formats=(a4-double-sided letter-double-sided a4-single-sided letter-single-sided)

out=_site
rm -rf "$out"
cp -r site "$out"
mkdir -p "$out/pdf" "$out/covers"

names=()
while IFS= read -r src; do
  name="$(basename "${src%.typ}")"
  case "$src" in pt-br/*) name="$name-pt-br" ;; esac
  for seen in "${names[@]}"; do
    if [ "$seen" = "$name" ]; then
      echo "Duplicate leaflet name: $name (from $src). Rename one file." >&2
      exit 1
    fi
  done
  names+=("$name")
  echo "Building $name"
  for format in "${formats[@]}"; do
    typst compile --root . --font-path fonts --input format="$format" "$src" "$out/pdf/$name-$format.pdf"
  done
  typst compile --root . --font-path fonts --format png --pages 1 --ppi 110 "$src" "$out/covers/$name.png"
done < <(find characters game-master cases pt-br -name '*.typ' ! -name '_*' | sort)

for format in "${formats[@]}"; do
  (cd "$out/pdf" && zip -q -9 "../four-foxes-$format.zip" ./*-"$format".pdf -x "*-pt-br-*")
  (cd "$out/pdf" && zip -q -9 "../four-foxes-pt-br-$format.zip" ./*-pt-br-"$format".pdf)
done
for paper in a4 letter; do
  while IFS= read -r src; do
    name="$(basename "${src%.typ}")"
    echo "Building $name ($paper)"
    typst compile --root . --font-path fonts --input paper="$paper" "$src" "$out/pdf/$name-$paper.pdf"
  done < <(find photo-cards -name '*.typ' ! -name '_*' | sort)
  (cd "$out/pdf" && zip -q -9 "../four-foxes-photo-cards-$paper.zip" ./*-photo-cards-"$paper".pdf)
done
echo "Site built in $out/"
