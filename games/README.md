# 🎮 games/ — Les jeux produits

Chaque jeu vit dans son dossier : `games/<slug>/`, **cloné du template Godot** via `factory/scripts/new-game.sh`.

## Créer un jeu

```bash
factory/scripts/new-game.sh mon-jeu "Mon Jeu"
# ou PowerShell :
.\factory\scripts\new-game.ps1 -Slug mon-jeu -Display "Mon Jeu"
```

## Convention

```
games/
└── mon-jeu/                 ← projet Godot complet (cloné du template)
    ├── project.godot
    ├── scenes/ · scripts/ · assets/ · tests/
    ├── export_presets.cfg
    └── .github/workflows/   ← CI build + déploiement
```

## Cycle de vie d'un jeu

1. **Créé** (cloné du template) → 2. **Conçu** (accroche humaine + design IA) → 3. **Codé** (IA via MCP Godot) → 4. **Testé** (smoke-test + feel humain) → 5. **Publié** (butler → itch.io) → 6. **Mesuré** → 7. **Doublé ou archivé**.

## Registre des jeux

| Jeu | Statut | Plateforme(s) | Note |
|---|---|---|---|
| _aucun pour l'instant_ | | | |

> La boucle complète : [../factory/pipeline/boucle.md](../factory/pipeline/boucle.md)
