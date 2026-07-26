# 08 — Architecture de l'usine (Godot)

Comment l'usine produit de **vrais jeux** (PC / mini-jeux de qualité) en série, pilotée par IA.

> Décision technique validée par la recherche « état de l'art mondial » (juin 2026). C'est le plan de construction de la machine.

> 🏗️ **L'usine a 2 lignes de production :**
> - **Ligne A — Godot** (ce document) : vrais jeux PC / mini-jeux, **l'IA pilote presque tout**.
> - **Ligne B — Fortnite/UEFN** ([09-ligne-fortnite.md](09-ligne-fortnite.md)) : maps Fortnite, **IA-assistée** (UEFN = éditeur graphique, Verse mal géré par les LLM), mais **audience massive intégrée**.

## 🎯 La décision : Godot 4.5 + GDScript

| Critère | Pourquoi Godot gagne |
|---|---|
| **Éditable par IA** | Tout est en **texte clair** (`.tscn`, `.gd`, `.tres`) → un LLM lit/écrit le projet directement. Unity sérialise en YAML + GUID (illisible pour une IA sans crawler tout le projet). |
| **Build automatisable** | Export **100 % headless** en ligne de commande : `godot --headless --export-release "Web" build/index.html`. |
| **Coût** | **Gratuit, open-source (MIT), zéro royalty.** Aligné budget 0 €. |
| **Multi-plateforme** | Windows / Linux / macOS / **Web** / Android / iOS (en **GDScript** ; ⚠️ le C# n'exporte pas vers le web). |
| **Écosystème IA** | Serveurs **MCP Godot** matures (`tugcantopaloglu/godot-mcp`, 149 outils, MIT). |

**Écartés** : Unity (format hostile à l'IA + risque licence), Unreal (C++/Blueprints, trop lourd, support LLM faible), Web pur/HTML5 (OK pour mini-jeux jetables, **pas** pour de vrais jeux PC vendables).

## 🧠 Le cerveau et la chaîne

```
   TOI (directeur créatif : l'accroche, l'identité)
                │
        Claude Code (agent CLI)
                │  ── serveur MCP Godot ──►  Godot 4.5 (édite scènes/scripts, lance, teste)
                │
   ┌────────────┼─────────────┬──────────────┐
 Code .gd    Assets IA     Test auto       Publication
 (Claude)  (Tripo/Suno…)  (MCP+captures)  (butler→itch / SteamPipe)
```

- **Cerveau** : Claude Code + serveur **MCP Godot** (`tugcantopaloglu/godot-mcp`). Modèles : Fable 5 / Opus (code).
- **Orchestration** : au départ, **scripts shell + GitHub Actions** suffisent. N'ajouter LangGraph/CrewAI que si une boucle nocturne autonome le justifie.

## 🔁 La boucle de production

```
1. IDÉE      → 🧑 Toi : donnes l'accroche + l'identité (le "hook", le twist)
2. CONCEPT   → 🤖 Agent concepteur : design doc court (boucle, contrôles, condition victoire)
3. CODE      → 🤖 Agent codeur : génère le jeu dans un clone du template (via MCP Godot)
4. ASSETS    → 🤖 Tripo/Meshy (3D), Scenario (2D), Suno (musique), ElevenLabs (SFX) + fallback Kenney (CC0)
5. TEST      → 🤖 Build headless + smoke-test (lancer, injecter entrées, captures, vérifier non-crash)
6. FEEL      → 🧑 Toi : joues 2-5 min, valides le fun / l'identité
7. POLISH    → 🤖 Agent codeur : juice, équilibrage, corrections
8. PUBLI     → 🤖 butler → itch.io (auto) / SteamPipe → Steam (semi-auto)
9. MESURE    → 🤖 Analyse ventes/rétention → 🧑 décision : doubler ou tuer
```

## 🗂️ Structure du dépôt

```
factory/
├── templates/godot-game/      ← squelette Godot réutilisable (cloné pour chaque jeu)
│   ├── project.godot
│   ├── export_presets.cfg
│   ├── scenes/Main.tscn
│   ├── scripts/Main.gd
│   ├── scripts/autoload/       ← framework réutilisable (GameManager, AudioManager, SceneLoader)
│   ├── tests/
│   └── .github/workflows/build-deploy.yml
├── agents/                     ← prompts réutilisables (concepteur, codeur, testeur, marketeur)
├── pipeline/                   ← la boucle + docs
├── scripts/                    ← automatisation (new-game, build…)
└── SETUP.md                    ← installer Godot/butler/gh + brancher godot-mcp

games/<slug>/                   ← un dossier par jeu (cloné du template)
```

## 🛡️ Garde-fous business (NON négociables — prouvés par les données)

1. **L'humain garde le DESIGN central et l'IDENTITÉ.** Le 1er prototype doit être « le tien, moche, reconnaissable » — l'IA polit ensuite. Inverser l'ordre = produire du générique invisible (« gameslop »).
2. **Ne PAS vendre le « fait par IA ».** 85 % des joueurs y sont hostiles ; *Codex Mortis* (100 % IA, buzz mondial) n'a fait **~3 600 $**. Bonne nouvelle : Steam **n'exige pas** de déclarer l'**assistance au code** IA (seuls les **assets** consommés par le joueur sont à déclarer) → privilégier code IA + assets soignés/originaux.
3. **Volume CIBLÉ, pas spam.** Beaucoup de petits jeux **avec une accroche claire** chacun. Le générique ne paie pas.
4. **Roder d'abord sur itch/web** (gratuit), monter vers Steam une fois la boucle fiable.

## ⚠️ Limites réelles assumées (2026)

- L'automatisation **totale** « idée → jeu → argent » est du **hype**. L'IA fait **~70-80 %** du travail mécanique ; le **design/identité** et le **jugement du fun** restent humains.
- Le test de jouabilité **par IA** est émergent (recherche CA2 ~47 % de réussite) — utilisable en smoke-test, pas encore en QA fiable autonome.
- Cible réaliste : **mini-jeux / petits jeux PC de vraie qualité, en série** — pas un AAA autonome.

> Détails d'installation : [../factory/SETUP.md](../factory/SETUP.md) · Boucle détaillée : [../factory/pipeline/boucle.md](../factory/pipeline/boucle.md)
