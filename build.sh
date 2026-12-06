#!/usr/bin/env bash
# Rebuild the poster PDF, 300 dpi PNG, web preview and OG image.
# Requires: chromium (or google-chrome), ImageMagick (`magick`).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build

CHROME="${CHROME:-chromium}"
FLAGS=(--headless --disable-gpu --no-sandbox --hide-scrollbars
  --allow-file-access-from-files --no-pdf-header-footer)

# 1. Print-ready PDF, exactly 18 x 24 in (@page in src/poster-print.html)
"$CHROME" "${FLAGS[@]}" --print-to-pdf=build/poster-18x24.pdf "src/poster-print.html"

# 2. 5400 x 7200 PNG = 1728 x 2304 CSS px at 3.125x
"$CHROME" "${FLAGS[@]}" --screenshot=build/poster-5400x7200-raw.png \
  --window-size=1728,2304 --force-device-scale-factor=3.125 "src/poster-print.html"
magick build/poster-5400x7200-raw.png -density 300 -units PixelsPerInch -strip build/poster-5400x7200.png

# 3. Web preview
magick build/poster-5400x7200.png -resize 1800x2400 -density 150 -units PixelsPerInch -strip build/poster-web-1800.png

# 4. OG card
"$CHROME" "${FLAGS[@]}" --screenshot=build/og-raw.png \
  --window-size=1200,630 --force-device-scale-factor=2 "src/og.html"
magick build/og-raw.png -resize 1200x630 -strip build/og.png

echo "Built into build/"
ls -lh build
