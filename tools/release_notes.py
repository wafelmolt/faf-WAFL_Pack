#!/usr/bin/env python3
"""Release title + notes for the GitHub Release.

Usage: release_notes.py <tag> <snapshot:true|false> <out_dir>
Writes <out_dir>/title.txt and <out_dir>/notes.md.
Body = CHANGELOG.md "[Unreleased]" section (heading dropped) + LLM Commander bridge section + signature
+ compare link to the previous final release (final only).
Bridge: final pack -> the final Release of LLM Commander named after its VERSION file (stable, same commit
as the packed mod), else newest snapshot-*/bridge-* pre-release. Snapshot pack -> newest snapshot-*/bridge-*.
Needs GH_TOKEN, build/repos.json (written by sync.py).
"""
import json, pathlib, re, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
tag, snapshot, out = sys.argv[1], sys.argv[2] == 'true', pathlib.Path(sys.argv[3])
LLMC = 'wafelmolt/faf-WAFL_LLMCommander'

def gh(*a):
    r = subprocess.run(['gh', *a], capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else ''

# 1. changelog body, without the "## [Unreleased] — ..." heading
text = (ROOT / 'CHANGELOG.md').read_text(encoding='utf-8')
m = re.search(r'^## \[(?:Unreleased|Non publié)\][^\n]*\n(.*?)(?=^## )', text, re.M | re.S)
body = m.group(1).strip() if m else ''
if not body:
    print('::warning::[Unreleased] section of CHANGELOG.md is empty: fill it before a final release')

# 2. bridge
repos = json.loads((ROOT / 'build' / 'repos.json').read_text())
vfile = pathlib.Path(repos.get('WAFL_LLMCommander', '')) / 'VERSION'
version = vfile.read_text().strip() if vfile.is_file() else ''
bridge = ''
if not snapshot and version:
    url = gh('api', f'repos/{LLMC}/releases/tags/{version}', '--jq', '.html_url')
    if url:
        bridge = (f'Matching bridge: [LLM Commander {version}]({url}). Download `wafl-llm-bridge_{version}.zip` '
                  f'(Linux and Windows binaries, `env.example`, `wafl-llm-run.sh`) and put its content in `WAFL_LLMCommander/bin/`.')
if not bridge:
    snap = gh('api', f'repos/{LLMC}/releases?per_page=30', '--jq',
              '[.[] | select(.tag_name | (startswith("snapshot-") or startswith("bridge-")))][0] | [.tag_name, .html_url, .name] | @tsv')
    if snap:
        t, u, n = snap.split('\t')
        bridge = (f'Compatible mod + bridge snapshot: [{t}]({u}) ({n.strip()}). Download `wafl-llm-bridge_*.zip` '
                  f'(Linux and Windows binaries, `env.example`, `wafl-llm-run.sh`) and put its content in `WAFL_LLMCommander/bin/`.')
    else:
        print('::warning::no matching release or snapshot found in faf-WAFL_LLMCommander')

# 3. assemble
parts = [body] if body else []
if bridge:
    parts.append('### LLM Commander bridge (Rust binary, not in the zip)\n\n' + bridge)
parts.append('Signed: Wafèlmolt')
if not snapshot:
    prev = gh('api', 'repos/wafelmolt/faf-WAFL_Pack/releases?per_page=30', '--jq',
              f'[.[] | select((.prerelease|not) and (.draft|not) and .tag_name != "{tag}")][0].tag_name')
    if prev:
        parts.append(f'**Full Changelog**: https://github.com/wafelmolt/faf-WAFL_Pack/compare/{prev}...{tag}')
out.mkdir(parents=True, exist_ok=True)
(out / 'title.txt').write_text(f"Forged Alliance Forever WAFL's mod Pack v{tag}\n", encoding='utf-8')
(out / 'notes.md').write_text('\n\n'.join(parts) + '\n', encoding='utf-8')
