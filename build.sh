#!/bin/bash
# Build the CrossThinking Press site's generated pages. Run from anywhere;
# needs pandoc and openssl.
#   index.html           from src/index.md (words) and src/template.html
#                        (design), with a "Last updated" date
#   dmc-book/index.html  from src/dmc-book.html (the PDF redirect)
# Both load js/count.js (our copy of GoatCounter's script) with an
# integrity value computed here from that file: rerun build.sh after
# replacing js/count.js, or browsers will refuse the script (counting
# stops; the pages still work).
cd "$(dirname "$0")" || exit 1
[[ -f js/count.js ]] || { echo "build.sh: js/count.js is missing" >&2; exit 1; }
sri="sha384-$(openssl dgst -sha384 -binary js/count.js | openssl base64 -A)"
updated=$(date '+%B %e, %Y, %l:%M %p %Z' | tr -s ' ')
pandoc src/index.md -f markdown-implicit_figures -t html5 --strip-comments \
    --template=src/template.html -V updated="$updated" -V sri="$sri" \
    -o index.html || exit 1
mkdir -p dmc-book
sed "s|@SRI@|$sri|" src/dmc-book.html > dmc-book/index.html || exit 1
echo "Wrote index.html (last updated $updated) and dmc-book/index.html"
