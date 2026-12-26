# Plan — game-install
**Objective:** Retrouver League of Legends sur tous les postes, proposer de l'installer s'il manque, traduire l'appli dans huit langues de plus.
**Date:** 2026-12-26
**Estimate:** ≈ 49 files · ≈ 25 min (17-32) · indicative
**Actual:** ≈ 11.8 min agent (incl. 0.0 min checks) · human 25.2 min (3 questions, 1.7 min) · delegates 26.5 min in parallel · total ≈ 37.0 min · partial (log started after the branch, 4 unmeasured tasks)

## Tasks

### T1 — Retrouver LoL quand `associated_client` est vide
**Effort:** S
**Estimated time:** ≈ 3 min (2-4)
**Files:** `app/lib/riot-install.lib.ps1`, `app/detect-config.ps1`, `app/i18n/fr.json`, `app/i18n/en.json`, `app/i18n/ja.json`, `tests/riot-install.lib.tests.ps1`
**Description:** `Find-LeagueClientPath` cherche dans l'ordre : `associated_client`, `product_install_full_path` du yaml Riot, `C:\Riot Games\League of Legends`. Le chemin du yaml passe de `detect-config.ps1` à la lib. Avertissement `shortcuts.leagueClientMissing` reformulé (FR validé).
[x] ( ) icônes d'origine après un nouveau passage dans l'assistant

### T2 — Proposer d'installer League of Legends
**Effort:** M
**Estimated time:** ≈ 6 min (4-7)
**Actual time:** —
**Files:** `app/lib/riot-game-install.lib.ps1`, `app/setup.ps1`, `app/i18n/fr.json`, `app/i18n/en.json`, `app/i18n/ja.json`, `tests/riot-game-install.lib.tests.ps1`, `tests/setup.tests.ps1`, `README.md`, `README.fr.md`, `README.ja.md`, `.forge/project.md`
**Description:** Page 1 de l'assistant, seulement si LoL est introuvable : bouton d'installation. Installeur officiel Riot du serveur déduit de la région Windows (repli EUW), signature « Riot Games, Inc. » vérifiée avant exécution ; téléchargement impossible → page officielle. Page mise à jour seule à l'apparition du jeu, avancer reste possible, rappel dans le résumé final. Tests simulés.
[x] ( ) installation réelle sur un poste sans LoL

### T3 — Nouvelles langues : es, de, it, pt, pl, tr, ru, ko
**Effort:** M
**Estimated time:** ≈ 8 min (6-11)
**Actual time:** —
**Files:** `app/lib/i18n.lib.ps1`, `app/i18n/{es,de,it,pt,pl,tr,ru,ko}.json`, `app/companion-apps.json`, `tools/installer/hex-launcher.iss`, tests, `.forge/project.md` (≈ 17)
**Description:** Assistant, messages, notices des applis compagnon et installeur. Langue de Windows par défaut, sélecteur complété. Tests : mêmes clés et placeholders partout, aucun débordement dans la fenêtre.
[x] 2026-12-26 — 1090 tests verts, installeur compilé avec les onze langues

### T4 — README traduit dans les huit langues
**Effort:** M
**Estimated time:** ≈ 6 min (4-8)
**Actual time:** —
**Files:** `README.{es,de,it,pt,pl,tr,ru,ko}.md`, `README.md`, `README.fr.md`, `README.ja.md`, `.forge/project.md` (≈ 12)
**Description:** Demande utilisateur en cours de T1. Traduction intégrale de `README.md`, mention légale Riot en tête, barre de langues complétée dans les onze fichiers. `LISEZMOI.txt` remplacé par `README.txt`, onze langues dans un seul fichier (choix utilisateur).
[x]

### T5 — Chercher LoL sur tous les disques fixes
**Effort:** XS
**Estimated time:** ≈ 2 min (1-2)
**Actual time:** ≈ 0.8 min agent (incl. 0.0 min checks) · human 2.6 min (0 questions) · 2 files · total ≈ 3.4 min
**Files:** `app/lib/riot-install.lib.ps1`, `tests/riot-install.lib.tests.ps1`, `.forge/project.md`
**Description:** Dernier recours étendu à `\Riot Games\League of Legends` sur chaque disque fixe (Windows réinstallé, jeu resté sur `D:`). Demande utilisateur du 2026-12-26. Écrit puis retiré le jour même (choix utilisateur) : le yaml Riot donne déjà le chemin choisi à l'installation.
[x]

## Risks
- Installation réelle de LoL non testée : l'installeur Riot demande une connexion et n'est jamais lancé pendant le développement.
- Traductions sans relecture par un natif.

## Deployment
None

## Summary
| Task | Effort | Files | Estimated | Actual | Status |
|---|---|---|---|---|---|
| T1 — Retrouver LoL | S | 6 | ≈ 3 min | — | [x] |
| T2 — Installer LoL | M | 11 | ≈ 6 min | — | [x] |
| T3 — Nouvelles langues | M | 17 | ≈ 8 min | — | [x] |
| T4 — README traduit | M | 12 | ≈ 6 min | — | [x] |
| T5 — Chercher LoL sur tous les disques fixes | XS | 3 | ≈ 2 min | ≈ 0.8 min agent (incl. 0.0 min checks) · human 2.6 min (0 questions) · 2 files · total ≈ 3.4 min | [x] |
| **Total** (1/5 measured) | **1XS** | **3** | **≈ 2 min** | **≈ 0.8 min** | |
| **Unplanned** | | | | **≈ 37.5 min** | |
