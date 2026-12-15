# faf-WAFL_Pack

Packaging of the complete **WAFL** mod pack for Forged Alliance Forever: load order, classic and debug distributions, GitHub Releases.

## How it works

1. Every night (02:00 UTC) the `pack` workflow runs. `tools/sync.py` fetches every mod (`pack.json`: repo, ref, path; ref `release/*` = newest `release/<version>` or `patch/<version>` branch (highest version wins, `patch/` on a tie), `main` if none; every mod now has its own repository, the former vendored `mods/` folder is gone), runs their prebuild, and compares the git tree hash of each mod with `pack.json["packed"]`.
2. If **at least 1 mod changed** since the last pack (or manual `force`), `tools/wafl_order.py` writes the load-order block in each `mod_info.lua`, and `tools/build_variants.py` builds:
   - **classic**: `WAFL_pack-X.Y.Z-SNAPSHOT.<yyyymmdd>+<sha7>.zip` (debug code stripped from LLM Commander),
   - **debug**: `...<sha7>.debug.zip`.
3. A GitHub Release (prerelease while SNAPSHOT) is created with the `## [Unreleased]` section of `CHANGELOG.md` as notes. The bot then commits to `main` (trunk-based, no PR): the section becomes dated, `packed` is updated.
4. Nothing changed: no build, no release.

The pack version (`pack.json["version"]`, semver) is chosen by hand: major = mod added or removed, minor = new feature, patch = bug fix. `workflow_dispatch` with `final` drops the SNAPSHOT suffix once the pack is validated in game. If it is run on a tag, the pack version and the Release are named after that tag.

## Development

Trunk-based: short-lived branches, small PRs into `main`. Local run: `task build` (needs `WAFL_MODS_TOKEN` for private repos).

## Secrets

| Where | Name | Content |
|---|---|---|
| this repo | `WAFL_MODS_TOKEN` | fine-grained PAT, Contents: read on the 5 mod repos |

GitHub disables scheduled workflows after 60 days without repository activity; re-enable them in the Actions tab if that happens.

Author: Wafèlmolt.

## Credits
- **Dark Legacy** and **Research Mode**: by lllDarkSidelll (DarkSide), original author; used with their permission, with attribution.
- **DarkLegacyAI (DLAI)**: DarkSide's fork of GongAI / M28AI (CC BY-NC-SA 4.0); credit goes to the authors of GongAI and M28AI as well.
- **DarkLegacyUnits (DLU)**: DarkSide's compilation of third-party unit packs (GPL-3.0).
