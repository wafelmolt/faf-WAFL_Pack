#!/usr/bin/env python3
"""Build the two pack distributions, classic and debug, from build/src (after wafl_order.py).

Usage: build_variants.py <src_dir> <out_dir> [--final [--tag NAME]]
  classic: mods with "strip" in pack.json go through their own strip script (debug code removed)
  debug:   mods as they are
Name: WAFL_pack-<version>-SNAPSHOT.<yyyymmdd>+<sha7>[.debug].zip ; --final drops the SNAPSHOT part;
--tag NAME (with --final, workflow run on a tag): the pack version and release tag are the tag name (leading v stripped).
sha7 = sha256 of the "sha256  path" list of the tree (sorted, WAFL_pack-* files excluded).
Writes <out_dir>/release.json: {"tag", "files", "snapshot"}.
"""
import datetime, hashlib, json, pathlib, re, shutil, subprocess, sys, tempfile, zipfile

src, out = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]).resolve()
final = '--final' in sys.argv
tag = sys.argv[sys.argv.index('--tag') + 1] if final and '--tag' in sys.argv else None
root = pathlib.Path(__file__).resolve().parent.parent
cfg = json.loads((root / 'pack.json').read_text())
state = json.loads((root / 'build' / 'state.json').read_text())
repos = json.loads((root / 'build' / 'repos.json').read_text())
day = datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%d')
out.mkdir(parents=True, exist_ok=True)

def sha(tree):
    lines = [f'{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.relative_to(tree).as_posix()}'
             for p in sorted(tree.rglob('*')) if p.is_file() and not p.name.startswith('WAFL_pack-')]
    return hashlib.sha256(('\n'.join(lines) + '\n').encode()).hexdigest()[:7]

def info(mod, key):
    m = re.search(rf'^{key}\s*=\s*"?([^"\n]+)"?', (src / mod / 'mod_info.lua').read_text(encoding='utf-8'), re.M)
    return m.group(1).strip() if m else '?'

def manifest(full):
    rows = ''.join(f"| {m['name']} | {info(m['name'], 'version')} | {info(m['name'], 'uid')} | {state[m['name']][:12]} |\n" for m in cfg['mods'])
    return f'# Pack WAFL {full}\n\n| Mod | version | uid | source tree |\n|---|---|---|---|\n{rows}'

files, names = [], {}
for profile in ('classic', 'debug'):
    tree = pathlib.Path(tempfile.mkdtemp()) / 'pack'
    shutil.copytree(src, tree)
    if profile == 'classic':
        for m in cfg['mods']:
            if 'strip' in m:  # script lives in the mod's own repo checkout (tools/sync.py)
                subprocess.check_call([sys.executable, '-I', str(pathlib.Path(repos[m['name']]) / m['strip']), str(tree / m['name'])], stdout=subprocess.DEVNULL)
    ver = (tag.removeprefix('v') if tag else cfg['version']) if final else f"{cfg['version']}-SNAPSHOT.{day}+{sha(tree)}"
    full = ver + ('.debug' if profile == 'debug' else '')
    (tree / 'WAFL_pack-MANIFEST.md').write_text(manifest(full), encoding='utf-8')
    shutil.copy(root / 'CHANGELOG.md', tree / 'WAFL_pack-CHANGELOG.md')
    z = out / f'WAFL_pack-{full}.zip'
    with zipfile.ZipFile(z, 'w', zipfile.ZIP_DEFLATED) as zf:
        for p in sorted(tree.rglob('*')):
            if p.is_file():
                zf.write(p, p.relative_to(tree).as_posix())
    files.append(str(z)); names[profile] = ver
    print(z)
(out / 'release.json').write_text(json.dumps({'tag': tag or 'v' + names['classic'], 'files': files, 'snapshot': not final}))
