#!/bin/zsh
# Convert images with sips. MENUMATE_VARIANT = target format (png/jpeg/heic/tiff),
# chosen from the submenu. Output is written next to each original, auto-numbered if taken.
set -e
fmt="${MENUMATE_VARIANT:?no target format}"
for f in "$@"; do
  base="${f%.*}"
  out="$base.$fmt"
  n=2
  while [[ -e "$out" ]]; do out="$base $n.$fmt"; n=$((n+1)); done
  sips -s format "$fmt" "$f" --out "$out" >/dev/null
done
echo "Converted $# image(s) to $fmt"
