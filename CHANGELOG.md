[Français (archive)](CHANGELOG.fr.md)

# WAFL Pack — version log

Author: Wafèlmolt. Pack versions use semver (MAJOR.MINOR.PATCH), scheme validated on 2026-12-01.

- MAJOR: a mod is added to (or removed from) the pack.
- MINOR: new feature in a mod.
- PATCH: bug fix.
- While the pack is not validated in game: `X.Y.Z-SNAPSHOT.yyyymmdd+SHA` (SHA = first 7 characters of the sha256 of the content). Once validated: `X.Y.Z` alone.
- Each mod keeps its own vN (uid = fixed prefix + vN).

## [Unreleased] — mods updated since 3.2.0-SNAPSHOT.20261218+d9e14f7

## 3.2.0-SNAPSHOT.20261218+d9e14f7 (2026-12-18)

## 3.2.0-SNAPSHOT.20261217+7ed140f (2026-12-17)

## 3.2.0-SNAPSHOT.20261216+a135dc2 (2026-12-16)

## 3.2.0-SNAPSHOT.20261214+1febd82 (2026-12-14)

## 3.1.0-SNAPSHOT.20261214+75c10bd (2026-12-14)

## 3.1.0-SNAPSHOT.20261213+395db9e (2026-12-13)

## 3.1.0-SNAPSHOT.20261212+107395d (2026-12-12)

## 3.1.0 (2026-12-11)

## 3.0.0-SNAPSHOT.20261211+1770e29 (2026-12-11)

## 3.0.0-SNAPSHOT.20261210+c75d397 (2026-12-10)

## 3.0.0 (2026-12-10)

## 3.0.0 (2026-12-10)

**First final release of the pack (3.0.0).** Content is the 3.0.0 snapshot line below (changes listed there), now published without the SNAPSHOT suffix. Hotfix 2026.12.2 tag = licence and docs only, mod files identical to 2026.12.1. LLM Commander 0.2.0-preview is included as is, on purpose, although not validated in game.

**MAJOR: 3.0.0.** Two mods leave the pack (merged into others): an existing modset can no longer be reused as is, hence the major bump (judged on 12-09; the author's rule only covers adding a mod). Two distributions, like 2.0.0 of 12-09: classic (`WAFL_pack-3.0.0-SNAPSHOT.20261209+ddea162.zip`) and debug (`WAFL_pack-3.0.0-SNAPSHOT.20261209+dfb159e.debug.zip`, only LLM Commander differs, memory bisection and probe compiled in).

- **WAFL_SupplyNetwork v23** (2026-12-09, monorepo wafelmolt/faf-WAFL_SupplyNetwork, PR #1): Evolving Unit Cap (v26) merged into Supply Network; lobby switches `EUC_Enabled` and `SN_Enabled` (on by default); factories rebalanced (range 17, throughput 20, limited battery via `SN_FactoryBattery` 1500/2000/3000, no longer root or relay). Not tested in game. Removed from the pack: Evolving Unit Cap (conflicts).
- **WAFL_SupplyNetworkDLAICompat v22** (2026-12-09, same repository): merge of EvolvingCap DLAI Compat (v21: `CapAI.lua`) and SupplyNetwork DLAI Compat (`SupplyAI.lua`). Removed from the pack: EvolvingCap DLAI Compat (conflicts).
- **Removed from the pack**: WAFL_EvolvingUnitCap (v26, merged into Supply Network v23) and WAFL_EvolvingCapDLAICompat (v21, merged into SupplyNetwork DLAI Compat v22). Do not enable them with this pack.
- Load order: `wafl_order.py` updated (chain without EUC or EvolvingCap Compat, monorepo sources via `WAFL_SN_REPO`). The mod_info of the other mods were regenerated in /mnt/project-files; their repositories (AIPatch, Hotfix, i18n) must drop the same line at their next commit.
- Unchanged since 2.0.0-SNAPSHOT.20261209+d73b610 / 0cf8fe2.debug: Lobby v11, Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5, Hotfix 2026.12.1, LLM Commander 0.2.0-preview. Only their `mod_info.lua` are regenerated (order block without the two removed mods; LLM Commander's, which belongs to its own repository, still names the old uids, harmless).

## 3.0.0-SNAPSHOT.20261210+2fe819f (2026-12-10)

## 3.0.0-SNAPSHOT.20261209+2fe819f (2026-12-09)

- **Modset** (2026-12-03): stop enabling Infinite Mass Extractors, a duplicate of DarkLegacy Units v26. The `after` block of our mods still names it, harmless when it is not installed.

## 3.0.0-SNAPSHOT.20261209+ddea162 and 3.0.0-SNAPSHOT.20261209+dfb159e.debug (2026-12-09, not tested in game)

**MAJOR: 3.0.0.** Two mods leave the pack (merged into others): an existing modset can no longer be reused as is, hence the major bump (judged on 12-09; the author's rule only covers adding a mod). Two distributions, like 2.0.0 of 12-09: classic (`WAFL_pack-3.0.0-SNAPSHOT.20261209+ddea162.zip`) and debug (`WAFL_pack-3.0.0-SNAPSHOT.20261209+dfb159e.debug.zip`, only LLM Commander differs, memory bisection and probe compiled in).

- **WAFL_SupplyNetwork v23** (2026-12-09, monorepo wafelmolt/faf-WAFL_SupplyNetwork, PR #1): Evolving Unit Cap (v26) merged into Supply Network; lobby switches `EUC_Enabled` and `SN_Enabled` (on by default); factories rebalanced (range 17, throughput 20, limited battery via `SN_FactoryBattery` 1500/2000/3000, no longer root or relay). Not tested in game. Removed from the pack: Evolving Unit Cap (conflicts).
- **WAFL_SupplyNetworkDLAICompat v22** (2026-12-09, same repository): merge of EvolvingCap DLAI Compat (v21: `CapAI.lua`) and SupplyNetwork DLAI Compat (`SupplyAI.lua`). Removed from the pack: EvolvingCap DLAI Compat (conflicts).
- **Removed from the pack**: WAFL_EvolvingUnitCap (v26, merged into Supply Network v23) and WAFL_EvolvingCapDLAICompat (v21, merged into SupplyNetwork DLAI Compat v22). Do not enable them with this pack.
- Load order: `wafl_order.py` updated (chain without EUC or EvolvingCap Compat, monorepo sources via `WAFL_SN_REPO`). The mod_info of the other mods were regenerated in /mnt/project-files; their repositories (AIPatch, Hotfix, i18n) must drop the same line at their next commit.
- Unchanged since 2.0.0-SNAPSHOT.20261209+d73b610 / 0cf8fe2.debug: Lobby v11, Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5, Hotfix 2026.12.1, LLM Commander 0.2.0-preview. Only their `mod_info.lua` are regenerated (order block without the two removed mods; LLM Commander's, which belongs to its own repository, still names the old uids, harmless).

## 2.0.0-SNAPSHOT.20261209+d73b610 and 2.0.0-SNAPSHOT.20261209+0cf8fe2.debug (2026-12-09, not tested in game)

**Two distributions of the pack** (author's request, 12-09). Only LLM Commander differs; the other mods are identical to 28f97fb.

- **Classic** (`WAFL_pack-2.0.0-SNAPSHOT.20261209+d73b610.zip`): no memory bisection, benches or probe (code stripped at build time by `tools/strip_debug.py` of the LLM Commander repository).
- **Debug** (`WAFL_pack-2.0.0-SNAPSHOT.20261209+0cf8fe2.debug.zip`): lobby option `WAFL_LLM_Bisect` (full, state, probe, etapes, bench, bench1 to bench6) and memory probe compiled in.
- LLM Commander 0.2.0-preview: release/0.2.0-preview (62c111a, PR #73 merged) + PR #77 (cd09e9e, not merged). The AI debug chat (`WAFL_LLM_Debug`) stays in both.
- Built by `WAFL_Pack/tools/build_variants.py`.

## 2.0.0-SNAPSHOT.20261208+28f97fb — WAFL_pack-2.0.0-SNAPSHOT.20261208+28f97fb.zip (2026-12-08, not tested in game)

New archive of 2.0.0 (not frozen). Two mods have a new version since 84ed11a:

- **Supply DLAI Compat v22, snapshot 7180365** (restart diagnostic log added) (2026-12-08, patch): relay engineer and delay chosen from the real path length (navigation mesh), places with an excessive detour refused.
- **LLM Commander 0.2.0-preview** (repository wafelmolt/faf-WAFL_LLMCommander, branch `release/0.2.0-preview`, 3724d2a, not validated in a game, uid `...7f2e9d3cv0-2-0`, `version = 0.2`): game-side mod only. New: `lua/sim/LLMPower.lua` (force-ratio measurement), fix for loading `LLMSim.lua` under Lua 5.0 (`%` operator), experimental observer host (lobby option, default off). Details: the repository's CHANGELOG.
- i18n and Hotfix sources: their repositories merged CI checks (Lua 5.0 load) on 12-08; mod content unchanged (verified by diff), so no new version or snapshot.
- Other mods identical to 84ed11a: Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5 (76dfbf7), Hotfix 2026.12.1 (16eaaea).

## 2.0.0-SNAPSHOT.20261208+84ed11a — WAFL_pack-2.0.0-SNAPSHOT.20261208+84ed11a.zip (2026-12-08, not tested in game)

New archive of 2.0.0 (not frozen). One mod has a new version since 6243214:

- **DarkLegacy Hotfix 2026.12.1, snapshot 16eaaea** (repository wafelmolt/faf-WAFL_DarkLegacyHotfix, branch `claude/project-thread-d12552`, PR #1 not merged): switch to calver `YYYY.MM.Iterator` (2026.12.1 = former v6); uid `...1d7313035dv2026-12-1`, `version = 2026.12`. Functional content identical to v6 (6d60fb3).
- Other mods identical to 6243214: Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Supply DLAI Compat v22 (96cde3e), Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5 (76dfbf7), LLM Commander 0.1.0-preview (52eb3e3).

## 2.0.0-SNAPSHOT.20261208+6243214 — WAFL_pack-2.0.0-SNAPSHOT.20261208+6243214.zip (2026-12-08, not tested in game)

**MAJOR: two mods added to the pack** (author's request, 12-08). Content = latest archives of each mod.

- **DarkLegacy Hotfix v6, snapshot 6d60fb3** (`DarkLegacyHotfix/WAFL_DarkLegacyHotfix_v6-SNAPSHOT.20261206+6d60fb3.zip`, uid `...1d7313035dv6`): automatic restart of frozen constructions only when Building/Repairing (not Reclaiming); engineering posts removed (fixed upstream by DarkLegacy Units v27); SMD/ADM BuildRate restored (DLU forces 50 on DEFENSE; restored for DEFENSE+SILO/ANTIMISSILE); Legacy ACU Recovery button. Last in the load-order chain, also after DarkLegacyUnits.
- **LLM Commander 0.1.0-preview "Monkeylord"** (repository wafelmolt/faf-WAFL_LLMCommander, `main` 52eb3e3, uid `...7f2e9d3cv0-1-0`): game-side mod only. Every player needs the mod; only the player who runs the bridge needs the `wafl-llm-bridge` program (CI archive of the repository, separate). Own numbering (semver, VERSION file), its load-order block is in its own mod_info.lua.
- Other mods identical to pack 1.1.0-SNAPSHOT.20261208+548b1a8: Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Supply DLAI Compat v22 (96cde3e), Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261208+548b1a8 — WAFL_pack-1.1.0-SNAPSHOT.20261208+548b1a8.zip (2026-12-08, not tested in game)

Archive requested by the author (12-08): latest versions of each mod, snapshots included. One mod has a new snapshot since b180861:

- **DarkLegacyAI Coop Patch v10-SNAPSHOT.20261207+e9fd5da** (2026-12-07, not tested): the AIs now build [WAFL] research stations (3 max, surplus energy, idle engineer).
- Unchanged since b180861: Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Supply DLAI Compat v22 (96cde3e), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261207+b180861 — WAFL_pack-1.1.0-SNAPSHOT.20261207+b180861.zip (2026-12-07, not tested in game)

New archive of 1.1.0 (not frozen). Three mods have a new snapshot since f529f78:

- **Supply DLAI Compat v22, snapshot 96cde3e** (2026-12-07, patch): the engineer of a relay site is taken back from M28 within 2 s if it escapes; relay refused when energy surplus or stock (20%) is insufficient, upkeep of ongoing sites counted; `supply_energy` alert to LLM Commander.
- **Supply DLAI Compat v22, snapshot 96cde3e** (2026-12-07, patch): relay engineer and delay chosen from the real path length (navigation mesh), places with an excessive detour refused.
- **Cap DLAI Compat v21, snapshot cea491b** (2026-12-07, patch): the engineer of the Center site is no longer taken back from the AI by M28's reset thread (future reservation end time instead of -1).
- **DarkLegacyAI Coop Patch v10, snapshot 3384142** (2026-12-07, new feature; `DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261207+3384142.zip`, uid unchanged): flags read for the LLM Commander `acu` levers (ACU allowed to advance: flee at threat 3x, upgrade threshold 1) and `eco` (no fist on ally signal) (PR #39). Replaces e66315e.
- Unchanged since f529f78: Lobby v11, Cap v26, Supply v22 (500552d), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261207+f529f78 — WAFL_pack-1.1.0-SNAPSHOT.20261207+f529f78.zip (2026-12-07, not tested in game)

New archive of 1.1.0 (not frozen). Two mods have a new snapshot since c3b4ed2:

- **Supply DLAI Compat v22, snapshot 81fd663** (2026-12-07, patch): the engineer of a relay site is taken back from M28 within 2 s if it escapes; relay refused when energy surplus or stock (20%) is insufficient, upkeep of ongoing sites counted; `supply_energy` alert to LLM Commander.
- **DarkLegacyAI Coop Patch v10, snapshot e66315e** (2026-12-07, patch; `DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261207+e66315e.zip`, uid unchanged): conditional mex gift (donor mass income up ≥ 5% over 60 s, or receiver dry); human ally signal refused if army < 1/4 of the enemy's. `mex_gift`/`mex_release` events and LLM Commander orders unchanged.
- Unchanged since c3b4ed2: Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply v22 (500552d), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261206+c3b4ed2 — WAFL_pack-1.1.0-SNAPSHOT.20261206+c3b4ed2.zip (2026-12-06, not tested in game)

New archive of 1.1.0 (not frozen). Two mods have a new snapshot since 3b77fbb:

- **Supply DLAI Compat v22, snapshot d41edcf** (2026-12-06, patch): the engineer of a relay site is taken back from M28 within 2 s if it escapes; relay refused when energy surplus or stock (20%) is insufficient, upkeep of ongoing sites counted; `supply_energy` alert to LLM Commander.
- **DarkLegacyAI Coop Patch v10, snapshot aa9d46b** (2026-12-06, patch; `DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261206+aa9d46b.zip`, uid unchanged): `PingOrder` accepts a guard duration (4th argument); LLM Commander (PR #36) asks for 40 s instead of DLAI's fixed 150 s after defend/hold. Human pings unchanged.
- Unchanged since 3b77fbb: Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply v22 (500552d), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261206+3b77fbb — WAFL_pack-1.1.0-SNAPSHOT.20261206+3b77fbb.zip (2026-12-06, not tested in game)

New archive of 1.1.0 (not frozen). Two mods moved since archive 3e49eee:

- **Supply Network v22, new snapshot 500552d** (`SupplyNetwork/WAFL_SupplyNetwork_v22-SNAPSHOT.20261203+500552d.zip`, uid unchanged `...9ec1e5dev22`, patch): without Research Mode, progression respects tech. T2 relays buildable by the ACU after T2 engineering, T3 and Logistics Node after T3 engineering (before: everything from the start). Relay upgrades and Command Battery II / III refused without a T2 / T3 factory.
- **DarkSide i18n v5, snapshot 76dfbf7** (repository wafelmolt/faf-WAFL_DarkSideI18n, `main` after PR #2 merged on 12-06, uid unchanged `...bc5559adv5`): translations in XLIFF 1.2 (OASIS), single source; Lua tables regenerated from the XLIFF, content identical to v5 (verified table by table); the mod folder embeds `xliff/`. No in-game effect.
- Unchanged since 3e49eee: Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply DLAI Compat v22 (b359ed6), Station v18, Pacing v6, AI Patch v10 (fbbf925), Perf v6.
- Archive SHA: first 7 characters of the sha256 of the `sha256  path` list (sha256sum format) of the mod files, paths sorted, excluding WAFL_pack-*.md.

## 1.1.0-SNAPSHOT.20261203+3e49eee — WAFL_pack-1.1.0-SNAPSHOT.20261203+3e49eee.zip (2026-12-03, not tested in game)

New archive of 1.1.0 (not frozen). Two mods moved since archive 1aaec1c:

- **DarkLegacyAI Coop Patch v10, snapshot fbbf925** (`DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261203+fbbf925.zip`, uid unchanged `...b1f822v10`): the AI's mobile shields and stealth limited to its army ratio (at least 2, then 1 per 6 combat units, stealth 1 per 8; shield-spam fix). Sharing of extractors and hydros by **conversion** (lobby option `DLAIP_MexShare`): the allied AI's building directly becomes the player's, in their faction and at the highest tier they unlocked, with the adjacent mass storages. Replaces the release-with-reservation of snapshot 6b92192, bypassed by M28 (68 releases, same spot up to 18 times in game_28212625).
- **SupplyNetwork DLAI Compat v22** (`SupplyNetwork/WAFL_SupplyNetworkDLAICompat_v22-SNAPSHOT.20261203+b359ed6.zip`, new feature): structured AI network. Targets by priority (army rally and extractors early, then groups and forward posts), one relay line at a time with up to 4 places planned ahead, a defense placed next to each finished relay (anti-air first), and every site extension logged (diagnostic of "en route" engineers).
- Unchanged since 1aaec1c: Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply v22 (4089600), Station v18, Pacing v6, Perf v6, i18n v5.

## 1.1.0-SNAPSHOT.20261203+1aaec1c — WAFL_pack-1.1.0-SNAPSHOT.20261203+1aaec1c.zip (2026-12-03, not tested in game)

New archive of 1.1.0 (not frozen). Same mod numbers as archive 620e7ac; two mods have a new snapshot of the same vN:

- **EvolvingCap DLAI Compat v21, new snapshot** (`EvolvingCapDLAICompat/WAFL_EvolvingCapDLAICompat_v21-SNAPSHOT.20261203+a0a582a.zip`, uid unchanged `...86d4v21`): timers removed (no more fixed delay between tiers nor wait after a cut; the AI simply does not upgrade during a cut); the Center is no longer rebuilt or finished in an enemy-held zone (3 or more armed units within 60). After a destruction, engineers assist upgrades again until the former tier is recovered.
- **Supply Network v22, new snapshot** (`SupplyNetwork/WAFL_SupplyNetwork_v22-SNAPSHOT.20261203+4089600.zip`, uid unchanged `...9ec1e5dev22`): low-reserve penalty on an exponential curve validated by the author, 8 tiers of 12.5% (rate of fire / speed: 1 / 1 at 75% and above, 0.70 / 0.69, 0.49 / 0.47, 0.34 / 0.31, 0.23 / 0.19, 0.16 / 0.11, then 0.10 / 0.05 below 12.5% and when empty). Replaces the table of the pack's v22 (empty: 0.25 / 0.6).
- Unchanged since 620e7ac: Lobby v11, Cap v26, SupplyNetwork DLAI Compat v21, Station v18, Pacing v6, AI Patch v10, Perf v6, i18n v5.

## 1.1.0-SNAPSHOT.20261203+620e7ac — WAFL_pack-1.1.0-SNAPSHOT.20261203+620e7ac.zip (2026-12-03, not tested in game)

New archive of 1.1.0: 1.1.0 is not frozen yet (not validated in game), so no new pack number.

| Mod | Archive 20261202+01d1404 | Now |
|---|---|---|
| EvolvingCap DLAI Compat | v20 | v21 |
| Supply Network | v21 | v22 |
| SupplyNetwork DLAI Compat | v20 | v21 |
| Lobby Patch, Cap, Station, Pacing, AI Patch, Perf, i18n | — | unchanged (v11, v26, v18, v6, v10, v6, v5) |

- **EvolvingCap DLAI Compat v21** (balance fix → PATCH): AI energy margin raised (x3, reserve ≥ 50%), 4 min minimum between two tiers, no upgrade within 2 min after a cut, no more engineers on upgrades.
- **Supply Network v22**: batteries x3 (ACU 9,000 to 72,000, support ACU 3,000 to 15,000). Out of range of a node, recharging is paid in energy (20 E per point, only if the stock is at 10% or more). Low-battery penalties more punishing (empty: rate of fire 0.25, speed 0.6).
- **SupplyNetwork DLAI Compat v21**: the AI's relay sites are no longer interrupted while the engineer builds or approaches (before: 38 to 56 sites started for 2 to 15 relays finished).

## Reference: last game played (game_28211118, 2026-12-02)

Played with an assembly outside the pack, close to 1.0.1 with Perf v6: Lobby v11, Cap v26, Cap DLAI Compat v20, Supply v21, Supply DLAI Compat v20, Station v17, Pacing v6, AI Patch v10 (before the 12-03 snapshots), Perf v6, i18n v5. Outside the pack: DarkLegacy Hotfix v3, LLM Commander v14 (bridge SNAPSHOT.20261202+6b63a47).

## 1.1.0-SNAPSHOT.20261202+01d1404 — WAFL_pack-1.1.0-SNAPSHOT.20261202+01d1404.zip (2026-12-02, not tested in game)

| Mod | Pack 1.0.1 | Now |
|---|---|---|
| Research Station | v17 | v18 |
| Perf | v5 | v6 |
| Lobby Patch, Cap, Cap DLAI Compat, Supply, Supply DLAI Compat, Pacing, AI Patch, i18n | — | unchanged (v11, v26, v20, v21, v20, v6, v10, v5) |

- **Research Station v18** (new feature → MINOR): dedicated button (flask) to toggle research, with its tooltip (Legacy ACU occupied the production button); the T1 → T2 upgrade can be paused without being cancelled.
- **Perf v6** (new feature → MINOR): memory report every minute in the log (Lua memory, units, wrecks, units per army). Log only.

## 1.0.1-SNAPSHOT.20261201+802779a — WAFL_pack-1.0.1-SNAPSHOT.20261201+802779a.zip (2026-12-01, not tested in game)

| Mod | Pack 1.0.0 | Now |
|---|---|---|
| Evolving Unit Cap | v24 | v26 |
| Supply Network | v19 | v21 |
| Research Station | v13 | v17 |
| Perf | v4 | v5 |
| Lobby Patch, Cap DLAI Compat, Supply DLAI Compat, Pacing, AI Patch, i18n | — | unchanged (v11, v20, v20, v6, v10, v5) |

- **Evolving Unit Cap v25**: Aeon palace (xac2101) reduced (×0.55), it overflowed onto neighbouring buildings.
- **Evolving Unit Cap v26**: false energy shortage fixed ("cut in 8 s" bar with a full energy reserve, when mass was lacking during an upgrade).
- **Supply Network v20**: the beam no longer flickers between the relay and the map origin.
- **Supply Network v21**: relays no longer step in front of engineers inside a selection box.
- **Research Station v17**: Seraphim model = xsc2201 "Rift Support Structures". v14 (xsc1501, taken by the relay), v15 (xsb1105, playable building) and v16 (xsc1301, taken by Dark Legacy) discarded. To validate visually.
- **Perf v5**: Dark Legacy Units' tifmissilecruise09 cruise missile gets the model of an original missile (3,084 "Failed to load mesh" errors per game). Display only.

## 1.0.0 — WAFL_pack-SNAPSHOT-20261201+3421f6c.zip (2026-12-01, not tested in game)

Reference version assigned after the fact. Lobby v11, Cap v24, Cap DLAI Compat v20, Supply v19, Supply DLAI Compat v20, Station v13, Pacing v6, AI Patch v10, Perf v4, i18n v5.
