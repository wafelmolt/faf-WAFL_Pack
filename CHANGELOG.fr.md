[English](CHANGELOG.md) — archive française figée jusqu'au 2026-12-10 ; les nouvelles entrées sont en anglais.

# Pack WAFL — journal des versions

Auteur : Wafèlmolt. Versions du pack en semver (MAJEUR.MINEUR.CORRECTIF), schéma validé par Wafèlmolt le 01/12/2026.

- MAJEUR : ajout d'un mod au pack.
- MINEUR : nouvelle fonction dans un mod.
- CORRECTIF : correction de bug.
- Tant que le pack n'est pas validé en jeu : `X.Y.Z-SNAPSHOT.aaaammjj+SHA` (SHA = 7 premiers caractères du sha256 du contenu). Une fois validé : `X.Y.Z` seul.
- Chaque mod garde son propre vN (uid = préfixe fixe + vN).

## [Non publié] — mods updated since 3.0.0-SNAPSHOT.20261210+2fe819f

## 3.0.0-SNAPSHOT.20261210+2fe819f (10/12/2026)

## 3.0.0-SNAPSHOT.20261209+2fe819f (09/12/2026)

- **Modset** (03/12/2026) : ne plus activer Infinite Mass Extractors, doublon de DarkLegacy Units v26. Le bloc `after` de nos mods le cite encore, sans effet s'il n'est pas installé.

## 3.0.0-SNAPSHOT.20261209+ddea162 et 3.0.0-SNAPSHOT.20261209+dfb159e.debug (09/12/2026, non testés en jeu)

**MAJEUR : 3.0.0.** Deux mods disparaissent du pack (fusionnés dans d'autres) : un modset existant ne peut plus être repris tel quel, d'où le changement de majeur (jugé le 09/12 ; la règle de Wafèlmolt ne couvre que l'ajout de mod). Deux distributions, comme la 2.0.0 du 09/12 : classique (`WAFL_pack-3.0.0-SNAPSHOT.20261209+ddea162.zip`) et debug (`WAFL_pack-3.0.0-SNAPSHOT.20261209+dfb159e.debug.zip`, seul LLM Commander diffère, bissection mémoire et sonde compilées).

- **WAFL_SupplyNetwork v23** (09/12/2026, monorepo wafelmolt/faf-WAFL_SupplyNetwork, PR #1) : fusion d'Evolving Unit Cap (v26) dans Supply Network ; switches de lobby `EUC_Enabled` et `SN_Enabled` (actifs par défaut) ; usines rééquilibrées (portée 17, débit 20, batterie limitée via `SN_FactoryBattery` 1500/2000/3000, plus ni racine ni relais). Non testé en jeu. Retire du pack : Evolving Unit Cap (en conflit).
- **WAFL_SupplyNetworkDLAICompat v22** (09/12/2026, même dépôt) : fusion d'EvolvingCap DLAI Compat (v21 : `CapAI.lua`) et de SupplyNetwork DLAI Compat (`SupplyAI.lua`). Retire du pack : EvolvingCap DLAI Compat (en conflit).
- **Retirés du pack** : WAFL_EvolvingUnitCap (v26, fusionné dans Supply Network v23) et WAFL_EvolvingCapDLAICompat (v21, fusionné dans SupplyNetwork DLAI Compat v22). Ne plus les activer avec ce pack.
- Ordre de chargement : `wafl_order.py` mis à jour (chaîne sans EUC ni EvolvingCap Compat, sources du monorepo via `WAFL_SN_REPO`). Les mod_info des autres mods ont été régénérés dans /mnt/project-files ; leurs dépôts (AIPatch, Hotfix, i18n) devront prendre la même ligne en moins au prochain commit.
- Inchangés depuis 2.0.0-SNAPSHOT.20261209+d73b610 / 0cf8fe2.debug : Lobby v11, Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5, Hotfix 2026.12.1, LLM Commander 0.2.0-preview. Seuls leurs `mod_info.lua` sont régénérés (bloc d'ordre sans les deux mods retirés ; celui de LLM Commander, propre à son dépôt, cite encore les anciens uid, sans effet).

## 2.0.0-SNAPSHOT.20261209+d73b610 et 2.0.0-SNAPSHOT.20261209+0cf8fe2.debug (09/12/2026, non testés en jeu)

**Deux distributions du pack** (demande de Wafèlmolt, 09/12). Seul LLM Commander diffère ; les autres mods sont identiques à 28f97fb.

- **Classique** (`WAFL_pack-2.0.0-SNAPSHOT.20261209+d73b610.zip`) : sans bissection mémoire, bancs ni sonde (code retiré à la compilation par `tools/strip_debug.py` du dépôt LLM Commander).
- **Debug** (`WAFL_pack-2.0.0-SNAPSHOT.20261209+0cf8fe2.debug.zip`) : option de lobby `WAFL_LLM_Bisect` (full, state, probe, etapes, bench, bench1 à bench6) et sonde mémoire compilées.
- LLM Commander 0.2.0-preview : release/0.2.0-preview (62c111a, PR #73 fusionnée) + PR #77 (cd09e9e, non fusionnée). Le chat debug des IA (`WAFL_LLM_Debug`) reste dans les deux.
- Construit par `WAFL_Pack/tools/build_variants.py`.

## 2.0.0-SNAPSHOT.20261208+28f97fb — WAFL_pack-2.0.0-SNAPSHOT.20261208+28f97fb.zip (08/12/2026, non testé en jeu)

Nouvelle archive de la 2.0.0 (non figée). Deux mods ont une nouvelle version depuis 84ed11a :

- **Supply DLAI Compat v22, snapshot 7180365** (log de diagnostic des reprises ajouté) (08/12/2026, correctif) : ingénieur de relais choisi et délai calculés sur la longueur réelle du chemin (maillage de navigation), places à détour excessif refusées.
- **LLM Commander 0.2.0-preview** (dépôt wafelmolt/faf-WAFL_LLMCommander, branche `release/0.2.0-preview`, 3724d2a, non validée en partie, uid `...7f2e9d3cv0-2-0`, `version = 0.2`) : mod côté jeu seulement. Nouveau : `lua/sim/LLMPower.lua` (mesure des rapports de force), correctif du chargement de `LLMSim.lua` sous Lua 5.0 (opérateur `%`), hôte observateur expérimental (option de lobby, défaut off). Détails : CHANGELOG du dépôt.
- Sources de i18n et Hotfix : leurs dépôts ont fusionné des contrôles de CI (chargement Lua 5.0) le 08/12 ; contenu des mods inchangé (vérifié par diff), donc ni nouvelle version ni nouvelle snapshot.
- Autres mods identiques à 84ed11a : Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5 (76dfbf7), Hotfix 2026.12.1 (16eaaea).

## 2.0.0-SNAPSHOT.20261208+84ed11a — WAFL_pack-2.0.0-SNAPSHOT.20261208+84ed11a.zip (08/12/2026, non testé en jeu)

Nouvelle archive de la 2.0.0 (non figée). Un mod a une nouvelle version depuis 6243214 :

- **DarkLegacy Hotfix 2026.12.1, snapshot 16eaaea** (dépôt wafelmolt/faf-WAFL_DarkLegacyHotfix, branche `claude/project-thread-d12552`, PR #1 non fusionnée) : passage en calver `AAAA.MM.Iterateur` (2026.12.1 = ex-v6) ; uid `...1d7313035dv2026-12-1`, `version = 2026.12`. Contenu fonctionnel identique à la v6 (6d60fb3).
- Autres mods identiques à 6243214 : Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Supply DLAI Compat v22 (96cde3e), Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5 (76dfbf7), LLM Commander 0.1.0-preview (52eb3e3).

## 2.0.0-SNAPSHOT.20261208+6243214 — WAFL_pack-2.0.0-SNAPSHOT.20261208+6243214.zip (08/12/2026, non testé en jeu)

**MAJEUR : deux mods ajoutés au pack** (demande de Wafèlmolt, 08/12). Contenu = dernières archives de chaque mod.

- **DarkLegacy Hotfix v6, snapshot 6d60fb3** (`DarkLegacyHotfix/WAFL_DarkLegacyHotfix_v6-SNAPSHOT.20261206+6d60fb3.zip`, uid `...1d7313035dv6`) : relance auto des constructions figées seulement en Building/Repairing (pas Reclaiming) ; postes d'ingénierie retirés (corrigés en amont par DarkLegacy Units v27) ; restauration du BuildRate des SMD/ADM (DLU force 50 sur DEFENSE ; restauré pour DEFENSE+SILO/ANTIMISSILE) ; bouton Recovery Legacy ACU. Dernier de la chaîne d'ordre de chargement, aussi après DarkLegacyUnits.
- **LLM Commander 0.1.0-preview « Monkeylord »** (dépôt wafelmolt/faf-WAFL_LLMCommander, `main` 52eb3e3, uid `...7f2e9d3cv0-1-0`) : mod côté jeu seulement. Tous les joueurs ont besoin du mod ; seul le joueur qui lance le pont a besoin du programme `wafl-llm-bridge` (archive CI du dépôt, à part). Numérotation propre au mod (semver, fichier VERSION), son bloc d'ordre de chargement est dans son propre mod_info.lua.
- Autres mods identiques au pack 1.1.0-SNAPSHOT.20261208+548b1a8 : Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Supply DLAI Compat v22 (96cde3e), Station v18, Pacing v6, AI Patch v10 (e9fd5da), Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261208+548b1a8 — WAFL_pack-1.1.0-SNAPSHOT.20261208+548b1a8.zip (08/12/2026, non testé en jeu)

Archive demandée par Wafèlmolt (08/12) : dernières versions de chaque mod, snapshots comprises. Un mod a une nouvelle snapshot depuis b180861 :

- **DarkLegacyAI Coop Patch v10-SNAPSHOT.20261207+e9fd5da** (07/12/2026, non testé) : les IA construisent désormais des stations de recherche [WAFL] (3 max, énergie en surplus, ingénieur inactif).
- Inchangés depuis b180861 : Lobby v11, Cap v26, Cap DLAI Compat v21 (cea491b), Supply v22 (500552d), Supply DLAI Compat v22 (96cde3e), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261207+b180861 — WAFL_pack-1.1.0-SNAPSHOT.20261207+b180861.zip (07/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 (non figée). Trois mods ont une nouvelle snapshot depuis f529f78 :

- **Supply DLAI Compat v22, snapshot 96cde3e** (07/12/2026, correctif) : l'ingénieur d'un chantier de relais est repris à M28 en 2 s s'il lui échappe ; relais refusé si surplus d'énergie ou stock (20 %) insuffisants, entretien des chantiers en cours compté ; alerte `supply_energy` à LLM Commander.
- **Supply DLAI Compat v22, snapshot 96cde3e** (07/12/2026, correctif) : ingénieur de relais choisi et délai calculés sur la longueur réelle du chemin (maillage de navigation), places à détour excessif refusées.
- **Cap DLAI Compat v21, snapshot cea491b** (07/12/2026, correctif) : l'ingénieur du chantier du Centre n'est plus repris à l'IA par le fil de remise à zéro de M28 (heure de fin de réservation future au lieu de -1).
- **DarkLegacyAI Coop Patch v10, snapshot 3384142** (07/12/2026, nouvelle fonction ; `DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261207+3384142.zip`, uid inchangé) : drapeaux lus pour les leviers `acu` (ACU autorisé à avancer : fuite à menace 3x, seuil d'upgrades 1) et `eco` (pas de poing sur signal d'allié) de LLM Commander (PR #39). Remplace e66315e.
- Inchangés depuis f529f78 : Lobby v11, Cap v26, Supply v22 (500552d), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261207+f529f78 — WAFL_pack-1.1.0-SNAPSHOT.20261207+f529f78.zip (07/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 (non figée). Deux mods ont une nouvelle snapshot depuis c3b4ed2 :

- **Supply DLAI Compat v22, snapshot 81fd663** (07/12/2026, correctif) : l'ingénieur d'un chantier de relais est repris à M28 en 2 s s'il lui échappe ; relais refusé si surplus d'énergie ou stock (20 %) insuffisants, entretien des chantiers en cours compté ; alerte `supply_energy` à LLM Commander.
- **DarkLegacyAI Coop Patch v10, snapshot e66315e** (07/12/2026, correctif ; `DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261207+e66315e.zip`, uid inchangé) : don de mex conditionnel (revenu masse du donneur en hausse ≥ 5 % sur 60 s, ou receveur à sec) ; signal allié humain refusé si armée < 1/4 de l'ennemie. Événements `mex_gift`/`mex_release` et ordres LLM Commander inchangés.
- Inchangés depuis c3b4ed2 : Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply v22 (500552d), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261206+c3b4ed2 — WAFL_pack-1.1.0-SNAPSHOT.20261206+c3b4ed2.zip (06/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 (non figée). Deux mods ont une nouvelle snapshot depuis 3b77fbb :

- **Supply DLAI Compat v22, snapshot d41edcf** (06/12/2026, correctif) : l'ingénieur d'un chantier de relais est repris à M28 en 2 s s'il lui échappe ; relais refusé si surplus d'énergie ou stock (20 %) insuffisants, entretien des chantiers en cours compté ; alerte `supply_energy` à LLM Commander.
- **DarkLegacyAI Coop Patch v10, snapshot aa9d46b** (06/12/2026, correctif ; `DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261206+aa9d46b.zip`, uid inchangé) : `PingOrder` accepte une durée de garde (4e argument) ; LLM Commander (PR #36) demande 40 s au lieu des 150 s fixes de DLAI après défendre/tenir. Pings humains inchangés.
- Inchangés depuis 3b77fbb : Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply v22 (500552d), Station v18, Pacing v6, Perf v6, i18n v5 (76dfbf7).

## 1.1.0-SNAPSHOT.20261206+3b77fbb — WAFL_pack-1.1.0-SNAPSHOT.20261206+3b77fbb.zip (06/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 (non figée). Deux mods ont bougé depuis l'archive 3e49eee :

- **Supply Network v22, nouvelle snapshot 500552d** (`SupplyNetwork/WAFL_SupplyNetwork_v22-SNAPSHOT.20261203+500552d.zip`, uid inchangé `...9ec1e5dev22`, correctif) : sans Research Mode, la progression respecte la tech. Relais T2 constructibles par l'ACU après l'ingénierie T2, T3 et Noeud logistique après l'ingénierie T3 (avant : tout dès le départ). Améliorations Relais et Batterie de commandement II / III refusées sans usine T2 / T3.
- **DarkSide i18n v5, snapshot 76dfbf7** (dépôt wafelmolt/faf-WAFL_DarkSideI18n, `main` après fusion de la PR #2 le 06/12, uid inchangé `...bc5559adv5`) : traductions au format XLIFF 1.2 (OASIS), seule source ; tables Lua régénérées depuis le XLIFF, contenu identique à la v5 (vérifié table par table) ; le dossier du mod embarque `xliff/`. Aucun effet en jeu.
- Inchangés depuis 3e49eee : Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply DLAI Compat v22 (b359ed6), Station v18, Pacing v6, AI Patch v10 (fbbf925), Perf v6.
- SHA de l'archive : 7 premiers caractères du sha256 de la liste `sha256  chemin` (format sha256sum) des fichiers des mods, chemins triés, hors WAFL_pack-*.md.

## 1.1.0-SNAPSHOT.20261203+3e49eee — WAFL_pack-1.1.0-SNAPSHOT.20261203+3e49eee.zip (03/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 (non figée). Deux mods ont bougé depuis l'archive 1aaec1c :

- **DarkLegacyAI Coop Patch v10, snapshot fbbf925** (`DarkLegacyAIPatch/WAFL_DarkLegacyAIPatch_v10-SNAPSHOT.20261203+fbbf925.zip`, uid inchangé `...b1f822v10`) : boucliers et furtivité mobiles de l'IA limités au ratio de son armée (au moins 2, puis 1 pour 6 unités de combat, furtivité 1 pour 8 ; correctif du spam de boucliers). Partage des extracteurs et hydros par **conversion** (option de lobby `DLAIP_MexShare`) : le bâtiment de l'IA alliée devient directement celui du joueur, dans sa faction et au plus haut tier qu'il a débloqué, avec les stockages de masse adjacents. Remplace la libération avec réservation de la snapshot 6b92192, contournée par M28 (68 libérations, même emplacement jusqu'à 18 fois dans game_28212625).
- **SupplyNetwork DLAI Compat v22** (`SupplyNetwork/WAFL_SupplyNetworkDLAICompat_v22-SNAPSHOT.20261203+b359ed6.zip`, nouvelle fonction) : réseau structuré de l'IA. Cibles par priorité (rassemblement de l'armée et extracteurs en début de partie, puis groupes et postes avancés), une ligne de relais à la fois avec jusqu'à 4 places planifiées d'avance, une défense posée à côté de chaque relais fini (anti-air d'abord), et chaque prolongation de chantier loggée (diagnostic des ingénieurs « en route »).
- Inchangés depuis 1aaec1c : Lobby v11, Cap v26, Cap DLAI Compat v21 (a0a582a), Supply v22 (4089600), Station v18, Pacing v6, Perf v6, i18n v5.

## 1.1.0-SNAPSHOT.20261203+1aaec1c — WAFL_pack-1.1.0-SNAPSHOT.20261203+1aaec1c.zip (03/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 (non figée). Mêmes numéros de mods que l'archive 620e7ac ; deux mods ont une nouvelle snapshot du même vN :

- **EvolvingCap DLAI Compat v21, nouvelle snapshot** (`EvolvingCapDLAICompat/WAFL_EvolvingCapDLAICompat_v21-SNAPSHOT.20261203+a0a582a.zip`, uid inchangé `...86d4v21`) : minuteurs retirés (plus de délai fixe entre paliers ni d'attente après coupure ; l'IA n'améliore simplement pas pendant une coupure) ; le Centre n'est plus reposé ni terminé dans une zone tenue par l'ennemi (3 unités armées ou plus à moins de 60). Après une destruction, les ingénieurs aident de nouveau les améliorations jusqu'à retrouver l'ancien palier.
- **Supply Network v22, nouvelle snapshot** (`SupplyNetwork/WAFL_SupplyNetwork_v22-SNAPSHOT.20261203+4089600.zip`, uid inchangé `...9ec1e5dev22`) : malus de réserve basse sur une courbe exponentielle validée par Wafèlmolt, 8 paliers de 12,5 % (cadence / vitesse : 1 / 1 à 75 % et plus, 0,70 / 0,69, 0,49 / 0,47, 0,34 / 0,31, 0,23 / 0,19, 0,16 / 0,11, puis 0,10 / 0,05 sous 12,5 % et à sec). Remplace la table de la v22 du pack (épuisée : 0,25 / 0,6).
- Inchangés depuis 620e7ac : Lobby v11, Cap v26, SupplyNetwork DLAI Compat v21, Station v18, Pacing v6, AI Patch v10, Perf v6, i18n v5.

## 1.1.0-SNAPSHOT.20261203+620e7ac — WAFL_pack-1.1.0-SNAPSHOT.20261203+620e7ac.zip (03/12/2026, non testé en jeu)

Nouvelle archive de la 1.1.0 : la 1.1.0 n'est pas encore figée (pas validée en jeu), donc pas de nouveau numéro de pack.

| Mod | Archive 20261202+01d1404 | Maintenant |
|---|---|---|
| EvolvingCap DLAI Compat | v20 | v21 |
| Supply Network | v21 | v22 |
| SupplyNetwork DLAI Compat | v20 | v21 |
| Lobby Patch, Cap, Station, Pacing, AI Patch, Perf, i18n | — | inchangés (v11, v26, v18, v6, v10, v6, v5) |

- **EvolvingCap DLAI Compat v21** (correctif d'équilibrage → CORRECTIF) : marge d'énergie de l'IA relevée (x3, réserve ≥ 50 %), 4 min minimum entre deux paliers, pas d'amélioration dans les 2 min après une coupure, plus d'ingénieurs sur les améliorations.
- **Supply Network v22** : batteries x3 (ACU 9 000 à 72 000, ACU de soutien 3 000 à 15 000). Hors de portée d'un nœud, la recharge est payée en énergie (20 E par point, seulement si le stock est à 10 % ou plus). Malus de batterie basse plus punitifs (épuisée : cadence 0,25, vitesse 0,6).
- **SupplyNetwork DLAI Compat v21** : les chantiers de relais de l'IA ne sont plus interrompus tant que l'ingénieur construit ou s'approche (avant : 38 à 56 chantiers lancés pour 2 à 15 relais finis).

## Repère : dernière partie jouée (game_28211118, 02/12/2026)

Jouée avec un assemblage hors pack, proche de la 1.0.1 avec Perf v6 : Lobby v11, Cap v26, Cap DLAI Compat v20, Supply v21, Supply DLAI Compat v20, Station v17, Pacing v6, AI Patch v10 (avant les snapshots du 03/12), Perf v6, i18n v5. Hors pack : DarkLegacy Hotfix v3, LLM Commander v14 (pont SNAPSHOT.20261202+6b63a47).

## 1.1.0-SNAPSHOT.20261202+01d1404 — WAFL_pack-1.1.0-SNAPSHOT.20261202+01d1404.zip (02/12/2026, non testé en jeu)

| Mod | Pack 1.0.1 | Maintenant |
|---|---|---|
| Station de recherche | v17 | v18 |
| Perf | v5 | v6 |
| Lobby Patch, Cap, Cap DLAI Compat, Supply, Supply DLAI Compat, Pacing, AI Patch, i18n | — | inchangés (v11, v26, v20, v21, v20, v6, v10, v5) |

- **Station de recherche v18** (nouvelle fonction → MINEUR) : bouton dédié (fiole) pour basculer la recherche, avec son infobulle (Legacy ACU occupait le bouton production) ; l'amélioration T1 → T2 peut être mise en pause sans être annulée.
- **Perf v6** (nouvelle fonction → MINEUR) : relevé mémoire chaque minute dans le log (mémoire Lua, unités, épaves, unités par armée). Log seulement.

## 1.0.1-SNAPSHOT.20261201+802779a — WAFL_pack-1.0.1-SNAPSHOT.20261201+802779a.zip (01/12/2026, non testé en jeu)

| Mod | Pack 1.0.0 | Maintenant |
|---|---|---|
| Evolving Unit Cap | v24 | v26 |
| Supply Network | v19 | v21 |
| Station de recherche | v13 | v17 |
| Perf | v4 | v5 |
| Lobby Patch, Cap DLAI Compat, Supply DLAI Compat, Pacing, AI Patch, i18n | — | inchangés (v11, v20, v20, v6, v10, v5) |

- **Evolving Unit Cap v25** : palais Aeon (xac2101) réduit (×0,55), il débordait sur les bâtiments voisins.
- **Evolving Unit Cap v26** : fausse pénurie d'énergie corrigée (barre « coupure dans 8 s » avec la réserve d'énergie pleine, quand la masse manquait pendant une amélioration).
- **Supply Network v20** : le faisceau ne clignote plus entre le relais et l'origine de la carte.
- **Supply Network v21** : les relais ne passent plus devant les ingénieurs dans un cadre de sélection.
- **Station de recherche v17** : modèle Seraphim = xsc2201 « Rift Support Structures ». v14 (xsc1501, pris par le relais), v15 (xsb1105, bâtiment jouable) et v16 (xsc1301, pris par Dark Legacy) écartées. À valider visuellement.
- **Perf v5** : le missile de croisière tifmissilecruise09 de Dark Legacy Units reçoit le modèle d'un missile d'origine (3 084 erreurs « Failed to load mesh » par partie). Affichage seulement.

## 1.0.0 — WAFL_pack-SNAPSHOT-20261201+3421f6c.zip (01/12/2026, non testé en jeu)

Version de référence attribuée après coup. Lobby v11, Cap v24, Cap DLAI Compat v20, Supply v19, Supply DLAI Compat v20, Station v13, Pacing v6, AI Patch v10, Perf v4, i18n v5.
