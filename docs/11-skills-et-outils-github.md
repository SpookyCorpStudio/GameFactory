# 11 — Skills & outils GitHub pour la création de jeux

Ratissage GitHub (juin 2026) : **skills Claude/agents + MCP game-dev + toolkits IA→jeu + assets**. 48 repos trouvés, voici les meilleurs pour NOTRE usine (Godot 4.5 + Claude Code + godot-mcp + ligne Fortnite). Licences vérifiées (commercial OK requis).

## 🥇 À adopter en priorité

| # | Repo | Pour quoi | Licence / état | Intégration |
|---|---|---|---|---|
| 1 | **jame581/GodotPrompter** | **48 skills SKILL.md Godot** (setup, gameplay, physique, UI, multi, shaders, déploiement). La couche « comment coder Godot » de l'agent. | MIT · 244★ · actif (mai 2026) | Copier `skills/` dans `.claude/skills/` |
| 2 | **Coding-Solo/godot-mcp** | MCP Godot le plus établi (run/stop, capture console debug). Alternative à notre godot-mcp. | MIT · 4170★ · actif | Tester en complément, garder UN seul en prod |
| 3 | **htdt/godogen** | Pipeline **text-to-game auto-réparant** (screenshot→diagnostic→fix). L'esprit « usine ». | MIT · 3408★ · actif | Réutiliser les **patterns** (sort du C#, pas GDScript) |
| 4 | **randroids-dojo/skills** | Skills **test/CI/build/déploiement itch.io** (GdUnit4, exports, GitHub Actions). La couche QA/ship. | MIT · 36★ · actif | `npx skills add` |
| 5 | **ahujasid/blender-mcp** | Claude pilote **Blender** → modèles 3D → export glTF → Godot. **La brique assets 3D gratuite.** | MIT · 22.7k★ · actif | Serveur MCP + Blender (gratuit) |
| 6 | **MubarakHAlketbi/game-asset-mcp** | Génération d'assets 2D/3D depuis texte (modèles Hugging Face). | MIT · 143★ · actif | Serveur MCP (quotas HF gratuits) |
| 7 | **csprance/gecs** | **ECS Godot** GDScript pur → code en petites unités testables (idéal boucle IA). | CC0 · 540★ · actif | Addon Godot |
| 8 | **KenneyNL/Starter-Kit-3D-*** | Templates Godot + **assets CC0** inclus (FPS, platformer, city…). | MIT + CC0 · actif | Cloner, swap d'assets |
| 9 | **chr15m/jsfxr** | Génération **SFX** rétro scriptable (Node, presets, export WAV). | Unlicense · 429★ · actif | Script batch → import Godot |
| 10 | **Donchitos/Claude-Code-Game-Studios** | « Studio » complet : 49 agents + ~72 skills (game design, art-bible, audio, GDD). | MIT · 21.6k★ · actif | Piocher les skills utiles (gros volume) |
| 11 | **NAJEMWEHBE/unreal-ai-connection** | MCP **Unreal** (ligne Fortnite, versant UE). ⚠️ pilote UE, **pas** la publi UEFN (manuelle). | MIT · 8★ (jeune) | À éprouver |
| 12 | **rohitg00/awesome-claude-code-toolkit** | Réservoir transverse (CI, hooks, configs MCP). | Apache-2.0 · 2052★ | Piocher des briques |

> 📌 Format de référence des skills : **anthropics/skills** (le standard SKILL.md officiel à imiter pour écrire les nôtres).

## 🎯 Ce qui règle nos galères directement
- **« Ça fait prototype »** → **blender-mcp (#5) + Kenney CC0 (#8) + game-asset-mcp (#6)** = de vrais assets 3D/2D, gratuits, licence OK.
- **« L'IA code mal Godot »** → **GodotPrompter (#1)** + **gecs (#7)** = l'agent sait coder Godot proprement et de façon testable.
- **« Boucle d'usine »** → **godogen (#3)** (patterns auto-réparation) + **randroids-dojo/skills (#4)** (test/build/ship itch.io).

## 🚫 À éviter
- **youichi-uda/godot-mcp-pro** : payant (15$) + licence floue → notre godot-mcp gratuit suffit.
- **PooDoge/godot-mcp-skills** : couplé au MCP payant ci-dessus.
- **Randroids-Dojo/Godot-Claude-Skills** (ancien) : déprécié → prendre `randroids-dojo/skills` (#4).
- **minosvasilias/godot-copilot**, **drakonkat/godot-copilot-selfhost** : périmés / Godot 4 mal couvert.
- **willibrandon/pixel-plugin** : dépend d'Aseprite (payant) + stale → préférer LibreSprite si besoin.
- **Unity MCP/rules** (CoplayDev, CoderGamester…) : hors stack (on est Godot/UEFN).
- **sprite-sheet-creator**, **eachlabs/skills** : licence floue / API payante.

## 🧩 Plan d'intégration recommandé (0€, licences OK)
1. **GodotPrompter** → skills Godot dans `.claude/skills/`
2. **randroids-dojo/skills** → couche test/CI/itch.io
3. **blender-mcp** + **Kenney CC0** → vrais assets 3D
4. **jsfxr** + **gecs** → SFX + architecture
5. Étudier **godogen** pour la boucle auto-réparation
