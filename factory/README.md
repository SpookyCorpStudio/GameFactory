# 🏭 factory/ — La chaîne de production (Godot)

Le cœur de l'usine : le **moteur** (Godot 4.5), le **template** réutilisable, les **agents** (personnel IA), le **pipeline** et les **scripts**.

> Architecture & décisions : [../docs/08-architecture-usine.md](../docs/08-architecture-usine.md)

## Contenu

| Dossier / fichier | Rôle |
|---|---|
| [SETUP.md](SETUP.md) | Installer Godot / butler / gh + brancher le MCP Godot + 1er build |
| [templates/godot-game/](templates/godot-game/) | Squelette Godot réutilisable (framework + scène + CI) |
| [agents/](agents/) | Prompts par rôle : concepteur, codeur, testeur, marketeur |
| [pipeline/boucle.md](pipeline/boucle.md) | La boucle idée → jeu → test → publication |
| [scripts/](scripts/) | Automatisation : `new-game.sh` / `new-game.ps1` |

## Démarrage rapide

```bash
# 1. (une fois) Installer la chaîne — voir SETUP.md
# 2. Créer un jeu
factory/scripts/new-game.sh mon-jeu "Mon Jeu"
#    (ou PowerShell)
.\factory\scripts\new-game.ps1 -Slug mon-jeu -Display "Mon Jeu"
# 3. Ouvre games/mon-jeu dans Godot (1re fois)
# 4. Donne ton accroche → agents/01-concepteur.md → 02-codeur-godot.md
```

## La règle d'or
> 🧑 Toi = l'accroche + l'identité + le jugement du fun.
> 🤖 L'IA = le code, les assets, le test, le polish, la publication.
> On vise des **vrais petits jeux avec une âme**, en série — pas du générique.
