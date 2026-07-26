# 🔧 SETUP — Installer la chaîne de l'usine

À faire **une fois**. À la fin, tu peux générer, builder et publier un jeu Godot de bout en bout.

> État de ta machine (vérifié le 2026-06-14) : **git ✓, Python ✓, Node v24 ✓** · **à installer : Godot, butler, gh**.

## 1. Godot 4.5 (le moteur)

- Télécharge **Godot 4.5 (Standard, pas .NET)** sur https://godotengine.org/download → c'est un `.exe` portable, aucune install.
- Lance-le une fois. Dans l'éditeur : `Editor > Manage Export Templates > Download and Install` (nécessaire pour builder).
- Ajoute Godot au PATH (pratique pour la ligne de commande) : renomme l'exe en `godot.exe` et mets son dossier dans le PATH Windows, ou crée un alias.
- Vérifie : `godot --version` doit répondre.

## 2. Ouvrir le template une fois (validation)

```bash
factory/scripts/new-game.sh test-setup "Test Setup"     # ou new-game.ps1
```
- Ouvre `games/test-setup/` dans Godot → il importe les ressources et **complète `export_presets.cfg`**.
- `Project > Export` → vérifie que les presets **Web** et **Windows Desktop** sont présents (ajoute-les si besoin).
- Lance (F5) : tu dois voir l'écran « Template Godot ».
- Build en ligne de commande pour valider :
  ```bash
  cd games/test-setup
  godot --headless --script res://tests/smoke_test.gd     # doit afficher "OK"
  godot --headless --export-release "Web" build/web/index.html
  ```

## 3. butler (publication itch.io, gratuit)

- Télécharge : https://itch.io/docs/butler/ (`butler` CLI).
- Connexion : `butler login`.
- Publier un build web :
  ```bash
  butler push games/test-setup/build/web ton-pseudo/test-setup:html5
  ```

## 4. Le serveur MCP Godot (piloter Godot par l'IA)

Permet à **Claude Code** d'éditer scènes/scripts, lancer le jeu, lire la console, injecter des entrées et prendre des captures.

- Repo : `tugcantopaloglu/godot-mcp` (Node, MIT, 149 outils). Cloner + `npm install` + build selon son README.
- Connecter à Claude Code : ajoute le serveur MCP (commande `claude mcp add ...` ou config `.mcp.json`).
- Dans Godot 4.x, certaines features MCP s'activent côté éditeur — suis le README du repo (versions Godot 4.4+ pour les UID).
- Vérifie que Claude Code voit les outils du serveur (ex. `run_project`, `get_console_output`, `screen_capture`).

> Alternative/complément : `mkdevkit/godot-mcp` (avec `deploy_to_android`).

## 5. gh (GitHub CLI, pour la CI — optionnel mais recommandé)

- Installe : https://cli.github.com/ → `gh auth login`.
- Crée un repo, pousse un jeu, et la CI ([build-deploy.yml](templates/godot-game/.github/workflows/build-deploy.yml)) buildera + déploiera sur itch.io.
- Ajoute le secret `BUTLER_API_KEY` (clé API itch.io) dans `Settings > Secrets` du repo.

## ✅ Critère de réussite du setup
Tu as réussi quand un jeu trivial part **du template → build headless → itch.io** sans intervention manuelle. **Valide cette chaîne AVANT** d'investir dans l'orchestration avancée.

## Outils d'assets (à brancher au besoin)
- **3D** : Tripo AI, Meshy.ai, Hunyuan3D · **2D** : Scenario, Layer · **Audio** : Suno (musique), ElevenLabs (SFX/voix) · **Libre/CC0** : Kenney.
- ⚠️ Vérifie les **droits commerciaux** de chaque free tier avant de publier.
