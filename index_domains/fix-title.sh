#!/bin/sh
# Quarto joins page and site titles with an en dash; use a pipe instead.
for f in $(find _site -name '*.html'); do
  sed -i '' -e '/<title>/s/ – / | /' "$f"
done
