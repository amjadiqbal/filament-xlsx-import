#!/bin/zsh
# Rebuilds the XLSX Import art from art.html and icon.svg. PLAYWRIGHT_CORE must point at a playwright-core install.
set -e
cd "${0:A:h}"
A=..
node shot.cjs light  $A/banner-light.png 1280 640
node shot.cjs dark   $A/banner-dark.png  1280 640
SCALE=1 node shot.cjs social $A/social-preview.png 1280 640
[ -f modal-light@2x.png ] && { node shot.cjs directory /tmp/xi-dir.png 1280 720 && magick /tmp/xi-dir.png -quality 92 $A/filament-directory.jpg && rm /tmp/xi-dir.png; }
python3 /Users/turabi/.claude/skills/logo-design/scripts/render_png.py icon.svg --out-dir $A --size 512 >/dev/null
for f in $A/banner-light.png $A/banner-dark.png $A/social-preview.png $A/filament-directory.jpg $A/icon.png; do echo "$f $(magick identify -format '%wx%h' $f)"; done
python3 -I $A/brown_scan.py $A/banner-light.png $A/banner-dark.png $A/social-preview.png $A/filament-directory.jpg $A/icon.png
