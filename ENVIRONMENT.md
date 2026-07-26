# 🧰 ENVIRONMENT — État de l'environnement de travail

Ce que j'ai **installé et vérifié** sur la machine, comment l'utiliser, et les **rares étapes manuelles** qui restent (liées à tes comptes).

> Vérifié le **2026-06-14**. Tout est dans `tools/` (gitignoré). Reconstruire : `factory/scripts/install-env.ps1`.

## ✅ Installé & vérifié (par moi)

| Outil | Version | Chemin | Statut |
|---|---|---|---|
| **Godot** (éditeur) | 4.5.2.stable | `tools/godot.exe` (GUI) · `tools/godot_console.exe` (CLI) | ✅ `--version` OK |
| **Export templates** Godot | 4.5.2.stable | `%APPDATA%\Godot\export_templates\4.5.2.stable` | ✅ 36 fichiers |
| **butler** (itch.io CLI) | v15.27.0 | `tools/butler/butler.exe` | ✅ installé (login manuel) |
| **godot-mcp** (MCP, 149 outils) | 1.0.0 | `tools/godot-mcp/build/index.js` | ✅ buildé + branché (`.mcp.json`) |
| git · Python · Node | 2.52 · 3.12 · v24 | PATH | ✅ déjà présents |

### Preuves (ça marche vraiment)
- Template Godot : **import + smoke-test `OK`** (exit 0).
- **Build web** du template : `index.html` + `index.wasm` (38 Mo) générés (exit 0).

## ▶️ Commandes utiles

```powershell
$G = "tools\godot_console.exe"
# Smoke-test d'un projet
& $G --headless --path games\mon-jeu --script "res://tests/smoke_test.gd"
# Build web / windows
& $G --headless --path games\mon-jeu --export-release "Web" build\web\index.html
& $G --headless --path games\mon-jeu --export-release "Windows Desktop" build\windows\game.exe
# Ouvrir l'éditeur sur un projet
& "tools\godot.exe" --path games\mon-jeu --editor
# Publier sur itch (après butler login)
tools\butler\butler.exe push build\web $env:ITCH_USER/mon-jeu:html5
```

## 🤖 MCP Godot (piloter Godot depuis Claude Code)
- Configuré dans [.mcp.json](.mcp.json) (serveur `godot`, pointe sur `tools/godot-mcp/build/index.js`, `GODOT_PATH` = console exe).
- **Activation** : Claude Code charge `.mcp.json` au démarrage (peut demander une approbation / un redémarrage de session). Ensuite les 149 outils (`read_scene`, `attach_script`, `export_project`, `game_eval`…) sont dispos.

## 🧑 Étapes MANUELLES restantes (tes comptes — je ne peux pas les faire)

| # | Action | Pourquoi manuel |
|---|---|---|
| 1 | **`tools\butler\butler.exe login`** | Auth navigateur liée à ton compte itch.io |
| 2 | Créer un **compte itch.io** + récupérer une **clé API** (→ `.env`) | Compte perso |
| 3 | **Ligne Fortnite** : installer **UEFN** via l'Epic Games Launcher | App GUI liée au compte Epic |
| 4 | Rejoindre l'**Island Creator Program** (18+, compte 30j, 2FA) | Compte Epic |
| 5 | **Demander l'accès beta Python 3.11** d'UEFN (allow-list Epic) | Validation côté Epic |
| 6 | (option) Installer **gh** + `gh auth login` pour la CI GitHub | Compte GitHub |

> Voir [factory/SETUP.md](factory/SETUP.md) (Godot/itch) et [factory/fortnite/SETUP-fortnite.md](factory/fortnite/SETUP-fortnite.md) (UEFN).

## 🔁 Reconstruire l'environnement
```powershell
powershell -ExecutionPolicy Bypass -File factory\scripts\install-env.ps1
```
