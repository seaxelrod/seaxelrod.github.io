#!/bin/bash
# Make index.html (the CrossThinking Press home page) from src/index.md,
# with the page design in src/template.html. Run from anywhere; needs pandoc.
# The footer shows when the page was built ("Last updated ...").
cd "$(dirname "$0")" || exit 1
updated=$(date '+%B %e, %Y, %l:%M %p %Z' | tr -s ' ')
pandoc src/index.md -f markdown-implicit_figures -t html5 --strip-comments \
    --template=src/template.html -V updated="$updated" -o index.html &&
    echo "Wrote index.html (last updated $updated)"
