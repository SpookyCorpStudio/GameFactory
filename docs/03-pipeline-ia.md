# 03 — Pipeline IA (la chaîne de l'usine)

Comment l'usine transforme une idée en jeu publié, avec le **rôle exact de l'IA** et les **outils gratuits** à chaque étape.

> Stack confirmée par la recherche (juin 2026). **Verdict clé : ~70-80 % de la chaîne est automatisable à 0 €, mais PAS 100 %.** Un humain reste requis pour juger le fun/la jouabilité et valider avant publication. Un pipeline 100 % sans humain produit surtout du « shovelware » non monétisable ou refusé/banni.

## Vue d'ensemble

```
[1] Idéation → [2] Design → [3] Génération → [4] Test → [5] Polish → [6] Publication → [7] Mesure & itération
        IA          IA         IA (code+assets)   IA+auto   IA+HUMAIN      semi-auto        IA + décision humaine
```

| # | Étape | Rôle de l'IA | Rôle de l'humain | Outils gratuits |
|---|---|---|---|---|
| 1 | **Idéation** | Propose des concepts selon une niche/tendance | Choisit | LLM (Claude) |
| 2 | **Design** | Brief : boucle, hook, contrôles, rétention | Valide le hook | LLM |
| 3 | **Génération** | Écrit le code + génère art 2D/3D + son | — | LLM code + générateurs (ci-dessous) |
| 4 | **Test technique** | Lance en navigateur headless : charge sans erreur, FPS, inputs, screenshots | — | **Playwright** (MIT, gratuit) |
| 5 | **Polish + jugement fun** | Corrige, équilibre, ajoute du « juice » | **Joue 2-5 min, valide le fun** | LLM |
| 6 | **Publication** | Build, métadonnées, **tag IA obligatoire**, upload | Crée/valide les comptes | SDK portails, butler (itch) |
| 7 | **Mesure** | Analyse rétention, propose itérations | **Décide : doubler ou tuer** | Analytics des plateformes |

## Stack d'outils GRATUITS (confirmée)

### Cerveau / génération de code
- **LLM cloud gratuit** : Google AI Studio (**Gemini free tier** ≈ 1500 req/jour, sans CB) — le plus généreux pour piloter un agent.
- **LLM local (illimité si bonne machine)** : via **Ollama** — Qwen3-Coder / Qwen2.5-Coder 32B, DeepSeek-Coder. Zéro quota, zéro coût.
- **Agent** : Claude Code / Cursor (orchestrent la génération + les outils).

### Moteurs de jeu (HTML5)
- **Phaser** et **Kaplay (ex-Kaboom.js)** — MIT, gratuits, **bien gérés par les LLM**, parfaits pour des mini-jeux web.
- Vanilla JS + Canvas pour le plus simple (voir le gabarit `factory/templates/jeu-html5/`).

### Génération d'assets
- **Art 2D** : SEELE AI, Sprite-AI, Pokecut (free tiers — ⚠️ **vérifier la licence commerciale**). Banques libres : Kenney, OpenGameArt.
- **3D** : Meshy / Tripo / Sloyd (free tiers) ou Hunyuan3D / TRELLIS en local.
- **Audio/SFX** : jsfxr/Bfxr (SFX rétro, libre), MusicGen / Stable Audio en local.

### Test & QA
- **Playwright** (headless, multi-navigateurs) : porte qualité **technique** automatisée (charge sans erreur console, FPS OK, inputs répondent, captures d'écran).

### Cas Roblox (Voie 2)
- **Serveur MCP intégré à Studio** (natif, recommandé depuis avril 2026 — l'ancien repo `Roblox/studio-rust-mcp-server` est **archivé**, ne plus l'utiliser). Active via Assistant → *Manage MCP Servers* → *Enable Studio as MCP server*. Outils : `execute_luau`, `insert_from_creator_store`, `console_output`, `start_stop_play`, `screen_capture`…
- **Assistant agentique** (mode Planning + auto-test auto-correcteur) + **Cube** (génération 3D/4D par prompt).

## Le pipeline « AI factory » HTML5 concret

1. LLM génère brief + design + code Phaser/Kaboom à partir d'un prompt ([gabarit](../factory/prompts/generer-jeu-html5.md)).
2. Générateurs IA produisent sprites/audio (**licence commerciale vérifiée**).
3. Build statique HTML5.
4. **Playwright** = porte qualité technique (zéro erreur, FPS, inputs, screenshots).
5. 🧑 **Humain joue 2-5 min**, valide le fun, demande des corrections.
6. Soumission multi-canal : Reddit/Telegram/Discord + portails non-exclusifs (GameDistribution/GameMonetize + CrazyGames), avec **tag IA** systématique.
7. Mesure rétention → doubler / tuer.

## Limites à assumer

- Le **jugement du fun**, le **debug de bugs logiques subtils**, l'**intégration SDK**, la **conformité licences/copyright** et la **soumission** restent humains.
- 1 valideur humain peut couvrir **beaucoup** de jeux générés → c'est le point de levier, pas le goulot.
- Privilégier le **self-host** (Ollama + ComfyUI + Playwright) pour lever les quotas et atteindre une cadence industrielle à coût marginal nul.

> Gabarits : [`factory/templates/`](../factory/templates/) · Prompts : [`factory/prompts/`](../factory/prompts/)
