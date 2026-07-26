#!/usr/bin/env bash
# new-game.sh — crée un nouveau jeu en clonant le template Godot.
# Usage : factory/scripts/new-game.sh <slug> ["Nom Affiché"]
# Exemple : factory/scripts/new-game.sh dash-ninja "Dash Ninja"
set -euo pipefail

SLUG="${1:-}"
DISPLAY="${2:-$SLUG}"

if [ -z "$SLUG" ]; then
  echo "Usage : $0 <slug> [\"Nom Affiché\"]" >&2
  exit 1
fi

# Racine du dépôt (ce script est dans factory/scripts/)
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
TEMPLATE="$ROOT/factory/templates/godot-game"
DEST="$ROOT/games/$SLUG"

if [ -d "$DEST" ]; then
  echo "ERREUR : $DEST existe déjà." >&2
  exit 1
fi

mkdir -p "$ROOT/games"
cp -r "$TEMPLATE" "$DEST"

# Renomme le projet dans project.godot
if [ -f "$DEST/project.godot" ]; then
  sed -i "s/^config\/name=.*/config\/name=\"$DISPLAY\"/" "$DEST/project.godot"
fi

echo "✅ Jeu créé : games/$SLUG  (nom : \"$DISPLAY\")"
echo "Prochaines étapes :"
echo "  1. Ouvre games/$SLUG dans Godot 4.5 (1re fois → valide les export presets)"
echo "  2. Donne ton accroche à l'agent concepteur (factory/agents/01-concepteur.md)"
echo "  3. Laisse l'agent codeur générer le jeu (factory/agents/02-codeur-godot.md)"
