#!/usr/bin/env python3
"""Fetch every mod into build/src/<name>, run its prebuild, and compare with pack.json["packed"].

Usage: sync.py [--force]
A mod is "changed" when the git tree hash of its watched paths differs from the one recorded at the last pack.
Writes build/state.json ({name: trees}) and, under GitHub Actions, rebuild=true|false to $GITHUB_OUTPUT.
Rebuild when >= 2 mods changed (rule of 02/12), or on --force.
Env: WAFL_MODS_TOKEN = token that can read the private mod repos.
"""
import json, os, pathlib, shutil, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
BUILD, SRC, WORK = ROOT / 'build', ROOT / 'build' / 'src', ROOT / 'build' / 'work'
THRESHOLD = 2

def git(cwd, *a):
    return subprocess.check_output(['git', '-C', str(cwd), *a], text=True).strip()

def clone(repo, ref, cache={}):
    if (repo, ref) not in cache:
        dest = WORK / f'{repo}@{ref.replace("/", "_")}'
        tok = os.environ.get('WAFL_MODS_TOKEN')
        url = f'https://x-access-token:{tok}@github.com/wafelmolt/{repo}' if tok else f'https://github.com/wafelmolt/{repo}'
        subprocess.check_call(['git', 'clone', '-q', '--depth', '1', '--branch', ref, url, str(dest)])
        cache[(repo, ref)] = dest
    return cache[(repo, ref)]

def main(force):
    cfg = json.loads((ROOT / 'pack.json').read_text())
    shutil.rmtree(BUILD, ignore_errors=True)
    SRC.mkdir(parents=True)
    state, changed = {}, []
    for m in cfg['mods']:
        name = m['name']
        if 'repo' in m:
            base, path = clone(m['repo'], m['ref']), m['path']
            if m.get('prebuild'):
                subprocess.check_call(m['prebuild'], shell=True, cwd=base)
        else:
            base, path = ROOT, f'mods/{name}'
        watch = m.get('watch', [path])
        # tree hash comes from git objects, so prebuild output (untracked) cannot disturb it
        state[name] = ','.join(git(base, 'rev-parse', f'HEAD:{w}') for w in watch)
        shutil.copytree(base / path, SRC / name)
        if state[name] != cfg['packed'].get(name):
            changed.append(name)
    (BUILD / 'state.json').write_text(json.dumps(state, indent=1))
    rebuild = force or len(changed) >= THRESHOLD
    print(f'changed since last pack ({len(changed)}): {", ".join(changed) or "-"}; threshold {THRESHOLD}; rebuild={rebuild}')
    if os.environ.get('GITHUB_OUTPUT'):
        with open(os.environ['GITHUB_OUTPUT'], 'a') as f:
            f.write(f'rebuild={str(rebuild).lower()}\n')

if __name__ == '__main__':
    main('--force' in sys.argv)
