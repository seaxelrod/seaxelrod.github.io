#!/bin/bash
# Build the CrossThinking Press site's generated pages. Run from anywhere;
# needs pandoc and openssl.
#   public/index.html           from src/index.md (words) and
#                               src/template.html (design), with a
#                               "Last updated" date
#   public/dmc-book/index.html  from src/dmc-book.html (the PDF redirect)
# Both load public/js/count.js (our copy of GoatCounter's script) with an
# integrity value computed here from that file: rerun build.sh after
# replacing it, or browsers will refuse the script (counting stops; the
# pages still work).
cd "$(dirname "$0")" || exit 1
[[ -f public/js/count.js ]] || { echo "build.sh: public/js/count.js is missing" >&2; exit 1; }
sri="sha384-$(openssl dgst -sha384 -binary public/js/count.js | openssl base64 -A)"
updated=$(date '+%B %e, %Y, %l:%M %p %Z' | tr -s ' ')
pandoc src/index.md -f markdown-implicit_figures -t html5 --strip-comments \
    --template=src/template.html -V updated="$updated" -V sri="$sri" \
    -o public/index.html || exit 1
mkdir -p public/dmc-book
sed "s|@SRI@|$sri|" src/dmc-book.html > public/dmc-book/index.html || exit 1
echo "Wrote public/index.html (last updated $updated) and public/dmc-book/index.html"

# While GitHub Pages still serves the site (that is, while CNAME exists), it
# needs the same files in the top folder. Delete this part after the move.
if [[ -f CNAME ]]; then
    mkdir -p dmc-book js images
    cp public/index.html index.html || exit 1
    cp public/dmc-book/index.html dmc-book/index.html || exit 1
    cp public/js/count.js js/count.js || exit 1
    cp public/images/* images/ || exit 1
    echo "Copied them to the top folder for GitHub Pages"
fi
