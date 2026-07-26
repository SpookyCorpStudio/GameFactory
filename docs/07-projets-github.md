# 07 — Projets GitHub (point de départ)

Projets open-source à forker/utiliser pour **ne pas réinventer la roue**.

> ⚠️ **Statut** : la recherche GitHub automatisée a **échoué** (limite de session, reset 22h20 Paris). La liste ci-dessous est **basée sur la connaissance + les outils confirmés dans les autres recherches**. Les ⭐ étoiles et la maintenance exacte **restent à vérifier en live** — à rafraîchir quand la limite est levée (relancer le workflow `github-game-factory-survey`).

## ⭐ Stack recommandée (point de départ)

| Besoin | Repo / projet | Licence | Pourquoi |
|---|---|---|---|
| **Moteur HTML5 (riche)** | `photonstorm/phaser` | MIT | Le plus populaire, énorme doc, **bien géré par les LLM**. |
| **Moteur HTML5 (léger/fun)** | `kaplayjs/kaplay` (ex-Kaboom) | MIT | Syntaxe simple, idéale pour mini-jeux générés par IA. |
| **Moteur ultra-léger** | `KilledByAPixel/LittleJS` | MIT | Très petit, parfait pour jeux compacts. |
| **Test automatisé** | `microsoft/playwright` | MIT | Porte qualité technique (headless, FPS, console, screenshots). |
| **Reddit (distribution)** | `reddit/devvit` + templates Phaser officiels | — | Hosting gratuit + feed viral ; templates prêts à forker. |
| **Discord (distribution)** | `discord/embedded-app-sdk` | MIT | SDK officiel des Activities. |
| **SFX rétro** | `chr15m/jsfxr` (jsfxr/Bfxr) | libre | Génère des effets sonores gratuitement. |
| **Assets libres** | Kenney (kenney.nl) / OpenGameArt | CC0 | Banque d'assets utilisables commercialement. |
| **Web → mobile** | `ionic-team/capacitor` | MIT | Emballe un jeu web en app Android/iOS. |

## Par catégorie (à confirmer en live)

### Moteurs / frameworks HTML5
Phaser · Kaplay · LittleJS · melonJS · Excalibur.js · PlayCanvas (engine MIT) · Pixi.js (rendu) · Babylon.js (3D).

### Gabarits / boilerplates
Templates officiels Phaser (`phaserjs/template-*`) · kits de démarrage **js13k** (jeux minuscules) · le gabarit maison [`factory/templates/jeu-html5/`](../factory/templates/jeu-html5/).

### Outils IA → jeu
Plateformes plutôt que repos : **Rosebud AI**, **Astrocade** (cf. [01-plateformes](01-plateformes/)). Côté orchestration : Claude Code / Cursor + un moteur HTML5. *(Maturité réelle à confirmer — l'IA « one-shot » marche pour des prototypes triviaux, pas pour des jeux polis.)*

### Génération d'assets
jsfxr/Bfxr (SFX) · MusicGen / Stable Audio (musique, local) · banques CC0 (Kenney).

### Outillage Roblox (Voie 2)
`rojo-rbx/rojo` (workflow Git ↔ Studio) · `JohnnyMorganz/luau-lsp` (Language Server) · frameworks Knit / Matter (ECS) · **serveur MCP intégré à Studio** (l'ancien repo `Roblox/studio-rust-mcp-server` est **archivé** → utiliser le MCP natif de Studio).

## ⚠️ À éviter
- Repos non maintenus (dernier commit > 1-2 ans) pour un moteur central.
- Licences non commerciales (GPL strict / « no commercial ») pour des assets/moteurs destinés à un usage monétisé.

## 🔄 Prochaine étape
Relancer la recherche GitHub live (après reset de session) pour confirmer ⭐ étoiles, licences exactes et état de maintenance, et compléter ce tableau.
