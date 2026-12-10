#!/bin/bash
# Compile every leaflet in characters/, game-master/ and cases/ to a PDF next to its source.
# Files whose name starts with "_" are treated as partials and skipped.
set -euo pipefail

cd "$(dirname "$0")/../../../.."

find characters game-master cases -name '*.typ' ! -name '_*' | sort | while IFS= read -r src; do
  out="${src%.typ}.pdf"
  echo "Compiling $src -> $out"
  typst compile --root . --font-path fonts "$src" "$out"
done

echo "Done."
