# Template de jeu Godot 4.5 — Usine à jeux

Squelette **réutilisable** : on le clone pour chaque nouveau jeu (`factory/scripts/new-game.sh`). Ce n'est **pas un jeu**, c'est un point de départ propre et automatisable par IA.

## Contenu

```
godot-game/
├── project.godot              ← config + autoloads déclarés
├── export_presets.cfg         ← presets Web + Windows (à valider 1× dans l'éditeur)
├── scenes/Main.tscn           ← scène d'entrée (minimale, code-driven)
├── scripts/Main.gd            ← À REMPLACER par ton jeu
├── scripts/autoload/          ← framework réutilisable :
│   ├── GameManager.gd         ·  état global + score + sauvegarde JSON
│   ├── AudioManager.gd        ·  musique + SFX (pool)
│   └── SceneLoader.gd         ·  changement de scène avec fondu
├── tests/                     ← smoke-tests
└── .github/workflows/         ← CI build headless + déploiement itch.io
```

## Démarrer (1re fois)

1. Installer **Godot 4.5** (voir [../../SETUP.md](../../SETUP.md)).
2. Ouvrir ce dossier dans Godot **une fois** → il importe les ressources et **complète `export_presets.cfg`** pour ta version.
3. `Project > Export` → vérifier que les presets **Web** et **Windows** sont verts (installer les *export templates* si demandé).
4. Lancer (F5) : tu vois l'écran « Template Godot ».

## Créer un jeu à partir d'ici

- Remplace `scripts/Main.gd` et `scenes/Main.tscn` par ta logique.
- Réutilise le framework : `GameManager.add_score(10)`, `AudioManager.play_sfx(son)`, `SceneLoader.change_scene("res://scenes/X.tscn")`.
- Garde la structure → la CI et le pipeline de l'usine marchent sans config.

## Build en ligne de commande (automatisable)

```bash
# Web
godot --headless --export-release "Web" build/web/index.html
# Windows
godot --headless --export-release "Windows Desktop" build/windows/game.exe
```

> ✅ **Template validé** sous Godot **4.5.2.stable** (import + smoke-test `OK`, le 2026-06-14). Les autoloads, la scène et les scripts se chargent sans erreur. Reste à valider une fois les **export presets** dans l'éditeur (étape 3 ci-dessus) pour les builds.
