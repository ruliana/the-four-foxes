#!/bin/bash
# Build the GitHub Pages site into _site/: the static page from site/,
# every leaflet as a PDF, a PNG of each leaflet's outside page (the site
# shows its cover third), and a ZIP of all PDFs.
set -euo pipefail

cd "$(dirname "$0")/../../../.."

out=_site
rm -rf "$out"
cp -r site "$out"
mkdir -p "$out/pdf" "$out/covers"

find characters game-master cases -name '*.typ' ! -name '_*' | sort | while IFS= read -r src; do
  name="$(basename "${src%.typ}")"
  echo "Building $name"
  typst compile --root . --font-path fonts "$src" "$out/pdf/$name.pdf"
  typst compile --root . --font-path fonts --format png --pages 1 --ppi 110 "$src" "$out/covers/$name.png"
done

(cd "$out/pdf" && zip -q -9 ../four-foxes-leaflets.zip ./*.pdf)
echo "Site built in $out/"
