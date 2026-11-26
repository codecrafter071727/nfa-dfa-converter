#!/usr/bin/env bash
# Wraps src/app.html in a full HTML document and writes docs/index.html.
# No dependencies, no npm. Run:  bash build.sh
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p docs
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
  printf '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  printf '<link rel="icon" href="data:image/svg+xml,%%3Csvg xmlns=%%22http://www.w3.org/2000/svg%%22 viewBox=%%220 0 38 38%%22%%3E%%3Crect width=%%2238%%22 height=%%2238%%22 rx=%%229%%22 fill=%%22%%23121826%%22/%%3E%%3Ccircle cx=%%2211%%22 cy=%%2219%%22 r=%%225.5%%22 fill=%%22none%%22 stroke=%%22%%233CC8B7%%22 stroke-width=%%222.4%%22/%%3E%%3Ccircle cx=%%2227%%22 cy=%%2219%%22 r=%%225.5%%22 fill=%%22none%%22 stroke=%%22%%2397A3FF%%22 stroke-width=%%222.4%%22/%%3E%%3C/svg%%3E">\n'
  cat src/app.html
  printf '\n</html>\n'
} > docs/index.html
echo "Built docs/index.html ($(wc -c < docs/index.html | tr -d ' ') bytes)"
