#!/usr/bin/env python3
"""Store build/state.json into pack.json["packed"] (the mods' source trees as shipped in the last pack)."""
import json, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
cfg = json.loads((root / 'pack.json').read_text())
cfg['packed'] = json.loads((root / 'build' / 'state.json').read_text())
(root / 'pack.json').write_text(json.dumps(cfg, indent=1, ensure_ascii=False) + '\n')
