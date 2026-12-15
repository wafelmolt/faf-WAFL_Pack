#!/usr/bin/env python3
"""Fetch every mod into build/src/<name>, run its prebuild, and compare with pack.json["packed"].

Usage: sync.py [--force]
A mod is "changed" when the git tree hash of its watched paths differs from the one recorded at the last pack.
Writes build/state.json ({name: trees}) and, under GitHub Actions, rebuild=true|false to $GITHUB_OUTPUT.
Rebuild (nightly) when >= 1 mod changed, or on --force.
"ref": "release/*" = newest release/<version> or patch/<version> branch of the repo (natural sort of the
version numbers; on a tie patch/ wins), else main.
Env: WAFL_MODS_TOKEN = token that can read the private mod repos.
"""
import base64, json, os, pathlib, re, shutil, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
BUILD, SRC, WORK = ROOT / 'build', ROOT / 'build' / 'src', ROOT / 'build' / 'work'
THRESHOLD = 1

def git(cwd, *a):
    return subprocess.check_output(['git', '-C', str(cwd), *a], text=True).strip()

def remote(repo):
    """URL + git options. Token goes in an Authorization header (as actions/checkout does), never in the URL."""
    url = f'https://github.com/wafelmolt/{repo}'
    tok = os.environ.get('WAFL_MODS_TOKEN', '').strip()
    if not tok:
        return url, []
    basic = base64.b64encode(f'x-access-token:{tok}'.encode()).decode()
    # the empty value first drops the GITHUB_TOKEN header that actions/checkout persists (two headers = HTTP 400)
    return url, ['-c', 'http.https://github.com/.extraheader=', '-c', f'http.https://github.com/.extraheader=AUTHORIZATION: basic {basic}']

def resolve(repo, ref):
    if ref != 'release/*':
        return ref
    url, opts = remote(repo)
    heads = subprocess.check_output(['git', *opts, 'ls-remote', '--heads', url, 'refs/heads/release/*', 'refs/heads/patch/*'], text=True).split()[1::2]
    nat = lambda h: ([int(n) for n in re.findall(r'\d+', h)], h.startswith('refs/heads/patch/'))
    return max(heads, key=nat).removeprefix('refs/heads/') if heads else 'main'

def clone(repo, ref, cache={}):
    ref = resolve(repo, ref)
    if (repo, ref) not in cache:
        dest = WORK / f'{repo}@{ref.replace("/", "_")}'
        url, opts = remote(repo)
        subprocess.check_call(['git', *opts, 'clone', '-q', '--depth', '1', '--branch', ref, url, str(dest)])
        cache[(repo, ref)] = dest
        print(f'{repo}: {ref}')
    return cache[(repo, ref)]

def main(force):
    cfg = json.loads((ROOT / 'pack.json').read_text())
    shutil.rmtree(BUILD, ignore_errors=True)
    SRC.mkdir(parents=True)
    state, changed, dirs = {}, [], {}
    for m in cfg['mods']:
        name = m['name']
        if 'repo' in m:
            base, path = clone(m['repo'], m['ref']), m['path']
            dirs[name] = str(base)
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
    (BUILD / 'repos.json').write_text(json.dumps(dirs))  # mod -> checkout dir (build_variants strip scripts)
    rebuild = force or len(changed) >= THRESHOLD
    print(f'changed since last pack ({len(changed)}): {", ".join(changed) or "-"}; threshold {THRESHOLD}; rebuild={rebuild}')
    if os.environ.get('GITHUB_OUTPUT'):
        with open(os.environ['GITHUB_OUTPUT'], 'a') as f:
            f.write(f'rebuild={str(rebuild).lower()}\n')

if __name__ == '__main__':
    main('--force' in sys.argv)
