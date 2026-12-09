#!/usr/bin/env python3
"""Write the WAFL load-order block into each mod's mod_info.lua.

Usage: wafl_order.py <src_dir>   (src_dir/<mod name>/mod_info.lua, see tools/sync.py)
Chain, uid prefixes and flags come from pack.json (mods with "ordered": false are skipped).
WAFL uid = FIXED prefix .. 'v' .. version. Never change a prefix. Mods own their versions: no bump here.
"""
import json, os, pathlib, re, sys

SRC = pathlib.Path(sys.argv[1])
CFG = json.loads((pathlib.Path(__file__).resolve().parent.parent / 'pack.json').read_text())
CHAIN = [m for m in CFG['mods'] if m.get('ordered', True)]
# from this position on, mods load AFTER DarkLegacy and LegacyACU
AFTER_DL = next(i for i, m in enumerate(CHAIN) if m.get('after_dl'))
AFTER_DLU = {m['label'] for m in CHAIN if m.get('after_dlu')}  # also after DarkLegacyUnits (uid = prefix .. N, no 'v')
CALVER = {m['label'] for m in CHAIN if m.get('calver')}  # CalVer mods: must stay LAST in the chain

def block(pos):
    lines = []
    lines.append('-- ORDRE DE CHARGEMENT WAFL (genere par WAFL_Pack/tools/wafl_order.py, ne pas editer a la main).')
    lines.append("-- FAF 3841 ordonne les mods sans contrainte selon ce qui est installe sur chaque PC")
    lines.append("-- (desync au beat 0). Chaque mod WAFL se place apres tous les precedents de la")
    lines.append("-- chaine, toutes versions confondues : uid = prefixe fixe .. 'v' .. version.")
    lines.append("-- Publier une nouvelle version d'un mod n'oblige donc pas a republier les autres.")
    lines.append('-- Seules des boucles et des concatenations sont possibles ici (pas de bibliotheque).')
    lines.append('before = {}')
    lines.append('after = { "75F56086-6E69-4F21-9E66-1F17E0AAE001" } -- Infinite Mass Extractors')
    lines.append('do')
    lines.append('    local nb, na = 0, 1')
    lines.append('    local function After(prefix, maxv) for v = 1, maxv do na = na + 1; after[na] = prefix .. "v" .. v end end')
    lines.append('    local function Before(prefix, maxv) for v = 1, maxv do nb = nb + 1; before[nb] = prefix .. "v" .. v end end')
    lines.append('    After("6f2b7c31-9d4e-5a8f-b3c2-7e1d0f9a4", 300) -- DarkLegacyAI')
    for m in CHAIN[:pos]:
        prefix, name = m['prefix'], m['label']
        lines.append(f'    After("{prefix}", 300) -- {name}')
    if pos < AFTER_DL:
        lines.append('    Before("L4c1AcU-fG8T6jW-m8DBe9b-LegacyACU0", 300) -- LegacyACU')
        lines.append('    Before("v54uFUp-fG8T6jW-m8DBe9b-TH1boFU11", 600) -- DarkLegacy')
    else:
        lines.append('    After("L4c1AcU-fG8T6jW-m8DBe9b-LegacyACU0", 300) -- LegacyACU')
        lines.append('    After("v54uFUp-fG8T6jW-m8DBe9b-TH1boFU11", 600) -- DarkLegacy')
    if CHAIN[pos]['label'] in AFTER_DLU:
        lines.append('    for v = 1, 300 do na = na + 1; after[na] = "DLU-fG8T6jW-m8DBe9b-DarkLegacyU" .. v end -- DarkLegacyUnits')
    lines.append('end')
    return '\n'.join(lines) + '\n'

for pos, m in enumerate(CHAIN):
    path, prefix, name = m['name'], m['prefix'], m['label']
    f = SRC / path / 'mod_info.lua'
    s = f.read_text(encoding='utf-8')
    # retire les anciens blocs d'ordre
    s = re.sub(r'^-- ORDRE DE CHARGEMENT WAFL.*\Z', '', s, flags=re.M | re.S)
    s = re.sub(r'^before\s*=\s*\{.*?^\}\s*\n', '', s, flags=re.M | re.S)
    s = re.sub(r'^before\s*=\s*\{[^\n]*\}\s*\n', '', s, flags=re.M)
    s = re.sub(r'^after\s*=\s*\{.*?^\}\s*\n', '', s, flags=re.M | re.S)
    s = re.sub(r'^after\s*=\s*\{[^\n]*\}\s*\n', '', s, flags=re.M)
    s = re.sub(r"^-- Ordre de chargement fixe.*\n(--.*\n)*", '', s, flags=re.M)
    # pas de requires vers des uid versionnes (ils changent a chaque version)
    s = re.sub(r'^requires\s*=\s*\{.*?^\}\s*\n', 'requires = {}\n', s, flags=re.M | re.S)
    s = re.sub(r'^requiresNames\s*=\s*\{.*?^\}\s*\n', 'requiresNames = {}\n', s, flags=re.M | re.S)
    uid = re.search(r'^uid\s*=\s*"([^"]+)"', s, re.M).group(1)
    if name in CALVER:
        assert pos == len(CHAIN) - 1, 'un mod CalVer doit etre le dernier de la chaine'
        m = re.fullmatch(re.escape(prefix) + r'v(\d{4})-(\d{2})-(\d+)', uid)
        assert m, (path, uid, prefix)
        ver = f'{m.group(1)}.{int(m.group(2))}'
        assert re.search(r'^version\s*=\s*' + re.escape(ver) + r'\s*$', s, re.M), (path, 'version != uid CalVer', ver)
        s = s.rstrip('\n') + '\n\n' + block(pos)
        open(f, 'w', encoding='utf-8').write(s)
        print(f'{name:28s} {m.group(1)}.{m.group(2)}.{m.group(3)}  {uid}')
        continue
    m = re.fullmatch(re.escape(prefix) + r'v(\d+)', uid)
    assert m, (path, uid, prefix)
    ver = int(re.search(r'^version\s*=\s*(\d+)', s, re.M).group(1))
    s = s.rstrip('\n') + '\n\n' + block(pos)
    open(f, 'w', encoding='utf-8').write(s)
    print(f'{name:28s} v{ver}  {prefix}v{ver}')
