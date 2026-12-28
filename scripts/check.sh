#!/usr/bin/env bash
# Validate theme metadata and frontend assets without external dependencies.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

python3 - <<'PY'
import json, pathlib, re, sys
root = pathlib.Path('.')
meta = json.loads((root / 'theme.json').read_text())
assert meta.get('id') == 'folio', meta.get('id')
assert meta.get('name'), 'missing name'
assert re.match(r'^[a-z0-9][a-z0-9._-]{0,63}$', meta['id']), 'invalid id'
for name in ['index.html', 'error.html']:
    assert (root / name).is_file(), f'missing {name}'
hero = meta.get('hero')
if hero:
    tpl = hero.get('template', '')
    assert tpl and (root / tpl).is_file(), f'missing hero template {tpl}'
    assert '..' not in tpl and not tpl.startswith('/')
    setting = hero.get('setting')
    if setting:
        fields = {f['key']: f for g in meta.get('settings', []) for f in g.get('fields', [])}
        assert fields.get(setting, {}).get('type') == 'boolean', 'hero.setting must be boolean'
preview = meta.get('preview')
if preview:
    assert (root / preview).is_file(), f'missing preview {preview}'
print('theme.json ok')
PY

if command -v node >/dev/null 2>&1; then
  node --check assets/app.js
  node --check assets/i18n.js
fi

grep -q 'fonts/fonts.css?v={{MOTE_ASSET_VERSION}}' index.html
grep -q 'fonts/fonts.css?v={{MOTE_ASSET_VERSION}}' error.html
grep -q 'style.css?v=1.0.2' index.html
echo "Theme checks passed"
