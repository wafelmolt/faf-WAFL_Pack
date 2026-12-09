# faf-WAFL_Pack

Packaging of the complete **WAFL** mod pack for Forged Alliance Forever: load order, classic and debug distributions, GitHub Releases.

## How it works

1. A mod repo pushes to `main` (LLM Commander: `release/*`), its CI passes, and it sends a `repository_dispatch` (`mod-updated`) to this repo (`docs/notify-pack.yml`).
2. `tools/sync.py` fetches every mod (`pack.json`: repo, ref, path; the four mods without a repo are vendored in `mods/`), runs their prebuild, and compares the git tree hash of each mod with `pack.json["packed"]`.
3. If **at least 2 mods changed** since the last pack (or `workflow_dispatch` with `force`), `tools/wafl_order.py` writes the load-order block in each `mod_info.lua`, and `tools/build_variants.py` builds:
   - **classic**: `WAFL_pack-X.Y.Z-SNAPSHOT.<yyyymmdd>+<sha7>.zip` (debug code stripped from LLM Commander),
   - **debug**: `...<sha7>.debug.zip`.
4. A GitHub Release (prerelease while SNAPSHOT) is created with the `## [Non publié]` section of `CHANGELOG.md` as notes. The bot then commits to `main` (trunk-based, no PR): the section becomes dated, `packed` is updated.

The pack version (`pack.json["version"]`, semver) is chosen by hand: major = mod added or removed, minor = new feature, patch = bug fix. `workflow_dispatch` with `final` drops the SNAPSHOT suffix once the pack is validated in game.

## Development

Trunk-based: short-lived branches, small PRs into `main`. Local run: `task build` (needs `WAFL_MODS_TOKEN` for private repos).

## Secrets

| Where | Name | Content |
|---|---|---|
| this repo | `WAFL_MODS_TOKEN` | fine-grained PAT, Contents: read on the 5 mod repos |
| each mod repo | `PACK_DISPATCH_TOKEN` | fine-grained PAT, Contents: read and write on this repo only |

Author: Wafèlmolt.
