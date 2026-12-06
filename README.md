# Make It Happen — a free high-agency poster for kids

A print-ready 18 × 24 in poster that adapts the ideas in George Mack's
[*High Agency in 30 Minutes*](https://www.highagency.com/) into five power moves
for kids, plus five low-agency traps and their escape routes.

**Live site:** https://matrixneoaiagent.github.io/high-agency-kids/

## Download

- [`assets/poster-18x24.pdf`](assets/poster-18x24.pdf) — vector PDF, exactly 18 × 24 in
- [`assets/poster-5400x7200.png`](assets/poster-5400x7200.png) — 300 dpi PNG (5400 × 7200)
- [`assets/high-agency-poster-source.zip`](assets/high-agency-poster-source.zip) — all design files

## Repo layout

```
index.html            site
styles.css
assets/               poster PDF + PNGs, OG image, source zip
fonts/                subsetted woff2 for the site
src/                  original design files
  poster.html         full poster (HTML/CSS/inline SVG)
  poster-print.html   print build (static font faces)
  og.html             1200 × 630 OG card
  fonts/              Baloo 2, Nunito, Caveat + OFL licences
build.sh              rebuild PDF / PNG / OG
```

## Rebuild

```bash
./build.sh
```

Needs Chromium and ImageMagick. Outputs land in `build/`.

## Credit & licence

Ideas: George Mack, *High Agency in 30 Minutes* — free at
[highagency.com](https://www.highagency.com/). This is an independent,
kid-friendly adaptation; it is not endorsed by him.

Poster design and source: **CC BY 4.0** (see `LICENSE`).
Fonts: **SIL Open Font License 1.1** (see `src/fonts/OFL-*.txt`).

Made for the [High Agency poster bounty](https://poidh.xyz/base/bounty/1583) on poidh.
