#!/bin/bash
# Compile every leaflet in characters/, game-master/, cases/ and pt-br/ to PDFs next
# to its source, one per print format (see _print.typ):
#   <leaflet>-<format>.pdf
# Pass formats as arguments to build only those, e.g.
#   compile-all.sh a4-double-sided
# Files whose name starts with "_" are treated as partials and skipped.
#
# The photo cards (photo-cards/) are single-page sheets, so they only have a
# paper size: <case>-photo-cards-a4.pdf and <case>-photo-cards-letter.pdf. They
# are built for the paper of each format asked for.
set -euo pipefail

cd "$(dirname "$0")/../../../.."

if [ "$#" -gt 0 ]; then
  formats=("$@")
else
  formats=(a4-double-sided letter-double-sided a4-single-sided letter-single-sided)
fi

find characters game-master cases pt-br -name '*.typ' ! -name '_*' | sort | while IFS= read -r src; do
  for format in "${formats[@]}"; do
    out="${src%.typ}-$format.pdf"
    echo "Compiling $src -> $out"
    typst compile --root . --font-path fonts --input format="$format" "$src" "$out"
  done
done

papers=($(printf '%s\n' "${formats[@]%%-*}" | sort -u))
find photo-cards -name '*.typ' ! -name '_*' | sort | while IFS= read -r src; do
  for paper in "${papers[@]}"; do
    out="${src%.typ}-$paper.pdf"
    echo "Compiling $src -> $out"
    typst compile --root . --font-path fonts --input paper="$paper" "$src" "$out"
  done
done

echo "Done."
