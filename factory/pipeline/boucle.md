# 🔁 La boucle de production de l'usine

De ton accroche à un jeu publié et mesuré. Chaque étape dit **qui fait quoi** et **quel outil**.

| # | Étape | Qui | Outil / commande |
|---|---|---|---|
| 0 | **Nouveau jeu** | 🤖 | `factory/scripts/new-game.sh <slug>` (clone le template → `games/<slug>/`) |
| 1 | **Accroche + identité** | 🧑 **Toi** | Une phrase : l'idée + ce qui la rend unique |
| 2 | **Design** | 🤖 Concepteur | [agents/01-concepteur.md](../agents/01-concepteur.md) |
| 3 | **Code** | 🤖 Codeur | [agents/02-codeur-godot.md](../agents/02-codeur-godot.md) + MCP Godot |
| 4 | **Assets** | 🤖 | Tripo/Meshy (3D), Scenario (2D), Suno (musique), ElevenLabs (SFX), Kenney (CC0) |
| 5 | **Test technique** | 🤖 Testeur | [agents/03-testeur.md](../agents/03-testeur.md) + `smoke_test.gd` |
| 6 | **Validation fun** | 🧑 **Toi** | Joue 2-5 min, valide le feel/l'identité |
| 7 | **Polish** | 🤖 Codeur | juice, équilibrage, corrections |
| 8 | **Publication** | 🤖 | `butler push` → itch.io · SteamPipe → Steam (plus tard) |
| 9 | **Mesure & décision** | 🤖 + 🧑 | Ventes/rétention → **doubler ou tuer** |

## Discipline de portefeuille (rappel crucial)
- Seuil objectif par jeu (ex. rétention/feedback). **Tuer vite** ce qui ne prend pas.
- **Concentrer** les itérations sur les 1-2 jeux qui montrent un signal.
- Le volume sert à **trouver le hit**, pas à empiler du générique (« gameslop » ne paie pas).

## Commandes clés

```bash
# Créer un jeu
factory/scripts/new-game.sh mon-jeu

# Smoke-test (porte qualité)
cd games/mon-jeu && godot --headless --script res://tests/smoke_test.gd

# Build web + windows
godot --headless --export-release "Web" build/web/index.html
godot --headless --export-release "Windows Desktop" build/windows/game.exe

# Publier sur itch.io
butler push build/web ton-pseudo/mon-jeu:html5
```

## Niveau d'automatisation
- **Étapes 0, 2, 3, 4, 5, 7, 8, 9** : automatisables par l'IA / scripts.
- **Étapes 1 et 6** : **humaines** (accroche/identité + jugement du fun). Ce sont elles qui font la différence entre un vrai jeu et du générique.

> Architecture complète : [../../docs/08-architecture-usine.md](../../docs/08-architecture-usine.md)
