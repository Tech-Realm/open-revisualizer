#!/usr/bin/env bash
# Download the demo scenes and the car model into web/.
# They are not stored in this repo: the Argoverse 2 derived scene is CC BY-NC-SA 4.0 and the car model is CC BY 4.0
# (see "Credits and licences" in README.md). Source: the public demo site, or set OPEN_REVISUALIZER_ASSETS.
# Usage: bash tools/fetch_assets.sh [scene-prefix]   e.g. bash tools/fetch_assets.sh scenes/synthetic
set -euo pipefail
BASE="${OPEN_REVISUALIZER_ASSETS:-https://waleedsworld.github.io/open-revisualizer}"
cd "$(dirname "$0")/.."
PREFIX="${1:-}"
grep -E "^(${PREFIX:-.*}|assets/)" tools/assets.txt | while read -r f; do
  [ -s "web/$f" ] || echo "$f"
done | xargs -P 8 -I{} sh -c 'mkdir -p "web/$(dirname "$1")" && curl -fsSL --retry 3 "$0/$1" -o "web/$1"' "$BASE" {}
echo "assets ready in web/ ($(wc -l < tools/assets.txt | tr -d ' ') files listed)"
