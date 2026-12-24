#!/bin/bash
# Make index.html (the CrossThinking Press home page) from src/index.md,
# with the page design in src/template.html. Run from anywhere; needs pandoc.
cd "$(dirname "$0")" || exit 1
pandoc src/index.md -f markdown-implicit_figures -t html5 --strip-comments \
    --template=src/template.html -o index.html && echo "Wrote index.html"
