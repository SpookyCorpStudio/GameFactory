# 🟪 factory/fortnite/ — Ligne de production Fortnite (UEFN)

2ᵉ ligne de l'usine : produire des **maps Fortnite** (îles UEFN/Creative). Plus **IA-assistée** que la ligne Godot (UEFN est un éditeur graphique + Verse mal géré par les LLM).

> Plan & réalités : [../../docs/09-ligne-fortnite.md](../../docs/09-ligne-fortnite.md)

## 🔑 Stratégie vérifiée (à retenir avant tout)

- **NE PAS** générer le Verse de zéro par IA (elle hallucine, ça casse). **Partir de TEMPLATES device-based éprouvés** (tycoon/simulator/brainrot) → reskin + twist.
- **Rôle de l'IA ici** : thumbnails, noms/descriptions, idéation de twists, assets 2D/3D, QA, veille de tendances. Verse **minimal**, **validé contre `verse.digest`**.
- **Genres qui paient** : tycoon / simulator / brainrot (3-5× un box fight). **Rétention D1/D7 = priorité.** Sortir en **cadence**, tuer vite, doubler les hits.

## Contenu

| Élément | Rôle |
|---|---|
| [SETUP-fortnite.md](SETUP-fortnite.md) | UEFN + compte Epic + Island Creator Program + outillage Verse |
| [agents/](agents/) | Concepteur de map · Codeur Verse · Testeur/Publication |
| [templates/verse-starter/](templates/verse-starter/) | Device Verse de départ (à coller dans UEFN) |

## Boucle (qui fait quoi)

```
🧑 Accroche + genre de map
🤖 Concepteur de map  → design + structure de l'île
🤖 Codeur Verse       → code des devices (validé contre verse.digest)
🧑 UEFN               → layout (galleries/props/devices) + colle le Verse
🤖 Testeur            → checklist session + bugs
🧑 Publication        → publier l'île (code d'île)
🤖 Mesure             → engagement/rétention → doubler ou tuer
```

## ⚠️ Règle d'or Verse
L'IA **doit valider chaque appel d'API Verse contre les fichiers `verse.digest`** d'Epic (générés localement par UEFN). Sinon elle invente des fonctions qui n'existent pas → erreurs de compilation.

## Différence avec la ligne Godot
La partie **éditeur (layout, build, publication)** reste **manuelle** (pas de pipeline headless comme Godot). L'IA excelle sur le **Verse** et le **design**.
