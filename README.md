# seaxelrod.github.io: the CrossThinking Press website

This repository is the source of **https://crossthinkingpress.com/**. It is
moving from GitHub Pages to Cloudflare (a Worker with static assets, named
`crossthinkingpress-com`), which publishes the `public/` folder after every
push to `main`.

During the move, `build.sh` also copies the pages to the top folder, where
GitHub Pages looks for them. The course site stays on GitHub Pages, and
`public/_redirects` sends its crossthinkingpress.com addresses there.

## Files

| File | What it is |
|---|---|
| `src/index.md` | the home page's words (pandoc markdown) |
| `src/template.html` | the home page's design (pandoc template) |
| `src/dmc-book.html` | source of the PDF redirect page |
| `build.sh` | makes `public/index.html` (with a "Last updated" date) and `public/dmc-book/index.html`, with the integrity value for `count.js` |
| `public/` | everything Cloudflare publishes: the built pages, `404.html`, images, scripts |
| `public/js/count.js` | our copy of GoatCounter's counting script (from https://gc.zgo.at/count.js); rerun `build.sh` after replacing it |
| `public/_redirects` | sends the course site's old addresses to GitHub Pages |
| `wrangler.jsonc` | Cloudflare's settings |
| `index.html`, `dmc-book/`, `js/`, `images/`, `.nojekyll`, `CNAME` | for GitHub Pages only; remove after the move |

To change the home page: edit `src/index.md`, run `./build.sh`, then commit
everything and push.

## Visit counting

Both pages count visits with GoatCounter; the dashboard is at
https://crossthinking.goatcounter.com/ (account "crossthinking"). Visits
shown inside the course site's frame are counted too (`allow_frame`).

Your own visits: in each browser you use, open

- https://crossthinkingpress.com/#goatcounter-off to stop counting them,
- https://crossthinkingpress.com/#goatcounter-on to count them again,
- https://crossthinkingpress.com/#goatcounter-status to see which it is.

The page then shows a line saying what happened. The setting is stored in
that browser only (clearing the site's data turns counting back on).
GoatCounter's own #toggle-goatcounter does the same, as a toggle.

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
