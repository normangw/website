#!/bin/sh
# Usage: add-home-button.sh DIR...   Injects the portfolio Home button into every .html under each DIR (idempotent).
export S="$(dirname "$0")/home-button.html"
for d in "$@"; do
  find "$d" -name '*.html' -not -path '*/site_libs/*' | while read -r f; do
    grep -q 'portfolio-home-button' "$f" && continue
    grep -qi '</body>' "$f" || continue
    perl -0pi -e 'BEGIN{local $/; open F, "<", $ENV{S} or die; $s=<F>; close F} s{</body>}{$s</body>}i' "$f" && echo "  + $f"
  done
done
