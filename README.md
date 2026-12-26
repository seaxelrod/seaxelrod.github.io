# seaxelrod.github.io: the CrossThinking Press website

This repository is the GitHub Pages user site for `seaxelrod`, served at
**https://crossthinkingpress.com/** (custom domain; the `CNAME` file ties it
to this repository). Every other GitHub Pages site of `seaxelrod` without a
custom domain of its own appears under it, e.g. the course site at
https://crossthinkingpress.com/BOLLI-f26-tales-of-defiance/.

## Files

| File | What it is |
|---|---|
| `src/index.md` | the home page's words (pandoc markdown) |
| `src/template.html` | the home page's design (pandoc template) |
| `src/dmc-book.html` | source of the PDF redirect page |
| `build.sh` | makes `index.html` (with a "Last updated" date) and `dmc-book/index.html`, with the integrity value for `js/count.js` |
| `index.html` | the home page (made by `build.sh`; commit it) |
| `dmc-book/index.html` | counts the visit, then forwards to the newest PDF of the course book (made by `build.sh`; commit it) |
| `js/count.js` | our copy of GoatCounter's counting script (from https://gc.zgo.at/count.js); rerun `build.sh` after replacing it |
| `.nojekyll` | stops GitHub Pages from running Jekyll on the markdown |
| `CNAME` | the custom domain (made by GitHub; keep it) |

To change the home page: edit `src/index.md`, run `./build.sh`, and commit
both `src/index.md` and `index.html`.

## Visit counting

Both pages count visits with GoatCounter; the dashboard is at
https://crossthinking.goatcounter.com/ (account "crossthinking"). Visits
shown inside the course site's frame are counted too (`allow_frame`). To
stop counting your own visits, open
https://crossthinkingpress.com/#toggle-goatcounter once in each browser
(it is stored in that browser; clearing the site's data undoes it).

## Pages and anchors

Addresses to use when pointing to something on the site. Each book on the
home page has its own anchor (a `::: {.book #ANCHOR}` block in
`src/index.md`).

- [CrossThinking Press home page](https://crossthinkingpress.com/)
- [Tales of Defiance to Mind Control in the Modern Age](https://crossthinkingpress.com/#tales-of-defiance):
  the course book on the home page
- [Course book PDF](https://crossthinkingpress.com/dmc-book/): downloads the
  newest PDF (a GitHub Release of the course repository)
- [Course website](https://crossthinkingpress.com/BOLLI-f26-tales-of-defiance/)
