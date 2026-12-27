#!/usr/bin/env bash
# Package the theme into dist/folio.zip for upload or release.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

mkdir -p dist
rm -f dist/folio.zip
zip -q -r dist/folio.zip theme.json index.html error.html hero.html preview.svg assets -x '*.DS_Store'
echo "Built dist/folio.zip"
