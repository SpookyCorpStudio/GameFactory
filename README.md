# 🎮 GameFactory — Usine à vrais jeux pilotée par IA

> Produire **en série** de **vrais petits jeux PC / mini-jeux de qualité**, avec l'IA comme ouvrier (code, assets, test, polish) et **toi** comme directeur créatif (l'accroche, l'identité).

## 🎯 En une phrase

Une **chaîne de production Godot** où l'IA fait ~70-80 % du travail mécanique, pendant que tu gardes le contrôle de ce qui fait vendre un jeu : **son âme**.

## 🧭 Le projet en bref

| Élément | Choix |
|---|---|
| **Objectif** | Gagner de l'argent + automatiser au maximum avec l'IA |
| **Cible** | De **vrais jeux** (mini-jeux/petits jeux PC de qualité) **+ des maps Fortnite**, en série |
| **2 lignes** | **A) Godot** (jeux PC/web, IA pilote tout) · **B) Fortnite/UEFN** (maps, IA-assistée, audience massive) |
| **Cadence** | 🟪 **1 map Fortnite / samedi** (reproduire le format gagnant + twist) · 🅰️ **1 jeu Godot / mois** ([docs/10](docs/10-cadence-production.md)) |
| **Moteur** | **Godot 4.5 + GDScript** (gratuit, 100 % texte → éditable par IA, build headless) |
| **Cerveau** | Claude Code + **serveur MCP Godot** |
| **Publication** | `butler` → itch.io (gratuit) ; Steam plus tard |
| **Budget** | 0 € pour démarrer |

> ⚠️ **Vérités assumées** (recherche vérifiée) : l'automatisation **totale** « idée → jeu → argent » est du hype. Le label « fait par IA » est un **repoussoir** (85 % des joueurs hostiles ; le jeu 100 % IA le plus médiatisé a fait ~3 600 $). Ce qui vend = un **hook** + une **identité humaine**. Donc : **volume ciblé de vrais jeux avec une âme**, pas du générique de masse.

## 📁 Structure du dépôt

```
GameFactory/
├── README.md · CLAUDE.md
├── docs/                       ← TOUTE la recherche & doc
│   ├── 00-vision · 01-plateformes · 02-strategie
│   ├── 03-pipeline-ia · 04-monetisation · 05-legal
│   ├── 06-feuille-de-route · 07-projets-github
│   ├── 08-architecture-usine  ← Ligne A : usine Godot (plan technique)
│   └── 09-ligne-fortnite      ← Ligne B : maps Fortnite (UEFN)
├── factory/                    ← LA CHAÎNE DE PRODUCTION
│   ├── SETUP.md                ← installer la chaîne Godot (à faire en 1er)
│   ├── templates/godot-game/   ← squelette Godot réutilisable
│   ├── agents/                 ← personnel IA Godot (concepteur, codeur, testeur, marketeur)
│   ├── pipeline/boucle.md      ← la boucle de production
│   ├── scripts/                ← new-game.sh / .ps1
│   └── fortnite/               ← LIGNE B : agents Verse + starter + SETUP-fortnite
├── games/                      ← un dossier par jeu produit
└── assets/                     ← ressources partagées
```

## 🚦 Statut actuel

- [x] Recherche stratégique & plateformes vérifiée ([docs/](docs/))
- [x] **Architecture de l'usine Godot** définie ([docs/08-architecture-usine.md](docs/08-architecture-usine.md))
- [x] **Template Godot réutilisable** + framework + CI ([factory/templates/godot-game/](factory/templates/godot-game/))
- [x] **Agents** + pipeline + scripts + SETUP ([factory/](factory/))
- [x] **Ligne B — Fortnite/UEFN** : doc 09 + [factory/fortnite/](factory/fortnite/) (agents Verse + starter + setup)
- [x] **Environnement Godot installé & vérifié** : Godot 4.5.2 + export templates + butler + MCP Godot — build web du template OK ([ENVIRONMENT.md](ENVIRONMENT.md))
- [ ] Étapes manuelles (tes comptes) : butler login, UEFN/Epic, beta Python — voir [ENVIRONMENT.md](ENVIRONMENT.md)
- [ ] 1er vrai jeu / 1re map produit & publié
- [ ] Recherches complémentaires à finir (agents coupés par limite de session)

## 🏁 Par où commencer

0. **État de l'environnement** (déjà installé) : [ENVIRONMENT.md](ENVIRONMENT.md)
1. **Étapes manuelles restantes** (tes comptes) : [factory/SETUP.md](factory/SETUP.md)
2. Comprendre l'usine : [docs/08-architecture-usine.md](docs/08-architecture-usine.md)
3. Créer un jeu : `factory/scripts/new-game.sh mon-jeu` → [factory/pipeline/boucle.md](factory/pipeline/boucle.md)
4. (Référence) Plateformes & monétisation : [docs/](docs/)
