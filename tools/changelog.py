#!/usr/bin/env python3
"""CHANGELOG.md helper. `notes` prints the "[Non publié]" section (release notes).
`release <title>` turns it into a dated section and opens a fresh empty "[Non publié]"."""
import datetime, pathlib, re, sys

f = pathlib.Path(__file__).resolve().parent.parent / 'CHANGELOG.md'
text = f.read_text(encoding='utf-8')
m = re.search(r'^## \[Non publié\][^\n]*\n(.*?)(?=^## )', text, re.M | re.S)
if not m:
    sys.exit('no "## [Non publié]" section in CHANGELOG.md')
if sys.argv[1] == 'notes':
    print(m.group(0).strip())
else:
    day = datetime.date.today().strftime('%d/%m/%Y')
    new = f'## [Non publié] — mods updated since {sys.argv[2]}\n\n## {sys.argv[2]} ({day})\n' + m.group(1)
    f.write_text(text[:m.start()] + new + text[m.end():], encoding='utf-8')
