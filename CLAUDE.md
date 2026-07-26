# CLAUDE.md — Contexte du projet GameFactory

Ce fichier oriente toute session IA travaillant sur ce dépôt. Lis-le en premier.

## Ce qu'est le projet

**GameFactory** : une usine à jeux/mini-jeux semi-automatisée par IA. On produit beaucoup de petits jeux sur des plateformes gratuites pour générer des revenus.

## Profil & contraintes du porteur de projet

- **Objectif** : gagner de l'argent + construire un vrai business + automatiser au maximum avec l'IA (« l'IA comme farm à jeux »).
- **Compétences** : sait coder mais **ne veut PAS coder à la main** → l'IA produit, l'humain dirige.
- **Budget** : **0 €** au démarrage. Tout ce qui coûte (Steam 100$/jeu, Apple 99$/an) est reporté.
- **Volume** : veut produire **beaucoup** de petits jeux.
- **Langue** : répondre en **français**.

## Direction ACTUELLE (juin 2026) — Usine à VRAIS jeux avec Godot

Le porteur a recadré : il veut une **usine à vrais jeux PC / mini-jeux de qualité**, pas un jeu bricolé à la main, pas du HTML5 jetable.

**Cadence décidée** (voir `docs/10-cadence-production.md`) : 🟪 **1 map Fortnite / samedi** (« regarder ce qui marche → reproduire le format + twist », jamais un clone identique) · 🅰️ **1 jeu Godot / mois** (qualité/identité). Veille Fortnite hebdo = workflow `veille-fortnite-hebdo` (lun-mar → drop samedi).

- **Moteur = Godot 4.5 + GDScript** (gratuit/MIT, 100 % texte → éditable par IA, build headless CLI, multi-plateforme). Unity/Unreal écartés.
- **Cerveau = Claude Code + serveur MCP Godot** (`tugcantopaloglu/godot-mcp`). Publication = `butler` → itch.io.
- **Tout est dans `factory/`** : template Godot réutilisable, agents (concepteur/codeur/testeur/marketeur), pipeline, scripts, SETUP. Plan complet : `docs/08-architecture-usine.md`.
- ✅ **Environnement INSTALLÉ & vérifié (2026-06-14)** : Godot 4.5.2 (`tools/godot_console.exe`) + export templates + butler + godot-mcp (branché via `.mcp.json`). Template **validé** (import + smoke-test + build web OK). État complet : `ENVIRONMENT.md`. Reconstruire : `factory/scripts/install-env.ps1`.
- Étapes manuelles restantes (comptes user) : butler login, UEFN/Epic + Island Creator, beta Python 3.11 allow-list, gh auth. CLI Godot = `tools/godot_console.exe` (le `.exe` GUI ne sort rien en console).

### Ligne B — Fortnite/UEFN (ajoutée à la demande du porteur)
- 2e ligne de production = créer beaucoup de **maps Fortnite** (`docs/09-ligne-fortnite.md`, `factory/fortnite/`).
- Plus **IA-assistée** que Godot : UEFN = éditeur graphique (layout/build/publication **manuels**), **Verse** mal géré par les LLM → l'IA fait le **Verse + design**, validés contre **`verse.digest`**.
- Réalités : audience massive, mais découverte = loterie (Sponsored Row payant) + seuil payout 100 $/12 mois remis à zéro + revenus ultra-concentrés.
- ⚠️ UEFN/Verse non installés ici → starter Verse non validé runtime.

### Garde-fous business (prouvés, non négociables)
- Automatisation **totale = hype**. L'IA fait ~70-80 % (mécanique) ; l'humain garde **design/identité + jugement du fun**.
- **Ne PAS vendre le « fait par IA »** (85 % de joueurs hostiles ; *Codex Mortis* 100 % IA ≈ 3 600 $). Steam n'exige de déclarer que les **assets** IA, pas l'assistance au code.
- **Volume CIBLÉ** de vrais jeux avec une âme, pas du générique (« gameslop »).

## Recherche de référence (docs 00-07)

Plateformes web/Roblox, monétisation, légal : reste utile pour la **distribution** (Reddit Devvit, Telegram, Discord, portails HTML5, Roblox). Mais la **production** se fait via l'usine Godot.

## Principe directeur

> Le goulot d'étranglement n'est PAS la production mais la **découverte/monétisation**. Toujours optimiser hook + rétention + distribution, pas la quantité brute.

## Conventions de travail

- Toute la doc vit dans `docs/`, numérotée. Mets à jour la doc quand une décision change.
- Les jeux produits vont dans `games/<nom-du-jeu>/`, à partir d'un gabarit de `factory/templates/`.
- Les prompts IA réutilisables vivent dans `factory/prompts/`.
- Les recherches approfondies sont lancées via des workflows multi-agents (voir l'historique de session).

## Conclusion de la recherche (juin 2026)

- **Volume pur = échec.** Ce qui fait l'argent : **rétention (D1/D7) + hook**, pas le nombre de jeux. Discipline : produire vite, mesurer, tuer les échecs, doubler les hits.
- **Top plateformes** (gratuit + IA + monétisable) : **Roblox** (#1 audience+stack IA), **Reddit Devvit**, **Telegram Mini Apps**, **Discord Activities**, **portails HTML5** (CrazyGames/Poki/GameDistribution). Tremplin no-code : **GDevelop**.
- **À éviter** : Rec Room/Crayta/Spatial/Dreams/Play Instant (morts), web3/tap-to-earn (risque), Steam/Apple (payant pour l'instant).
- **Automatisation réaliste : ~70-80 %** (code+assets+test). L'humain garde : jugement du fun + validation anti-spam + publication.
- **Pièges mortels** : ban de compte (spam/clones), assets IA non protégeables (Thaler v. Perlmutter), Roblox+enfants (COPPA). FR : micro-entreprise + W-8BEN.

## État (mettre à jour au fil de l'eau)

- Recherche stratégie & plateformes : ✅ documentée (docs/00-07)
- **Usine Godot** : ✅ architecture (doc 08) + template + agents + pipeline + SETUP construits le 2026-06-14
- Chaîne installée (Godot/butler/MCP) : ⬜ à faire par l'utilisateur (factory/SETUP.md)
- 1er vrai jeu : ⬜ à produire (`factory/scripts/new-game.sh`)
- Recherches coupées par limite de session (reset ~3h30) : GitHub live + 2 agents (usines à jeux réelles, génération IA de vrais jeux) → à relancer
- ⚠️ Démo « Coin Rush » HTML5 SUPPRIMÉE (l'utilisateur l'a rejetée : il veut une usine à vrais jeux, pas un jeu bricolé)
