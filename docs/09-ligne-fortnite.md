# 09 — Ligne de production Fortnite (UEFN)

2ᵉ ligne de l'usine : produire des **maps Fortnite**. ✅ **Vérifié par 2 agents (juin 2026).**

## 🔑 La correction de stratégie (importante)

> **L'angle « l'IA écrit le Verse pour pondre des maps à la chaîne » est un piège.** Verse reste un langage de niche que les LLM **hallucinent (15-52 %+)**, qui casse à la compilation et subit des dépréciations.
>
> **La vraie voie viable** pour un solo : **cloner des TEMPLATES éprouvés** (device-based / no-code) de genres qui marchent, et utiliser **l'IA là où elle excelle** : **thumbnails, noms, descriptions, idéation, assets 2D/3D, scripts de test, analyse de tendances** — **PAS** la logique Verse.

➡️ La ligne Fortnite est donc une **« farm assistée par IA »**, pas une usine de maps générées de zéro. On vise **peu de maps à forte rétention**, sorties en cadence, sur des genres porteurs.

## ⚙️ Degré d'automatisation réel (vérifié)

| Couche | Automatisable ? |
|---|---|
| Code Verse | 🟡 60-70 % **mais** à valider contre `verse.digest` (sinon hallucinations) |
| World-building (placement, layout) | 🟡 30-50 % via scripting **Python 3.11** (beta Epic, **allow-list** à demander) |
| Build / Publication / Discover | 🔴 **~0 %** — pas de headless ni de CLI ; **publication manuelle** au Creator Portal |

> **Verrous** : l'éditeur UEFN doit être **lancé** (l'IA pilote par-dessus le GUI, pas de mode headless). La publication finit **à la main**.

## 🎯 Stratégie « la moins mauvaise » (solo, 0 €)

1. **Genres** : viser **tycoon / simulator / brainrot** (steal/dig/merge). Ils paient **3-5× un box fight** à audience égale (sessions longues + retour). Éviter FFA/box-fights comme revenu principal.
2. **Production** : partir de **templates device-based prouvés** (ex. « Steal a Brainrot », packs tycoon — gratuits ou 10-50 $). **Reskin + twist**, pas de clone brut. Verse minimal, copié de patterns connus, **validé contre `verse.digest`**.
3. **Rôle de l'IA** : thumbnails accrocheurs (impact visibilité renforcé depuis juin 2026), noms/descriptions, idéation de twists, assets 2D/3D d'appoint, QA, veille de tendances.
4. **Rétention = priorité n°1** : optimiser **D1/D7**, Average Playtime (cap 120 min), QPTR. C'est ce qui déclenche l'amplification pendant la **fenêtre "New" gratuite de 2 semaines** — la seule porte d'entrée sans budget (la **Sponsored Row** est payante).
5. **Cadence** : plusieurs maps/mois (le template le permet) = plus de tickets de loterie. **Tuer vite** ce qui ne retient pas, **doubler** ce qui marche.
6. **Différenciation** : un thème/twist/qualité visuelle pour survivre à la modération anti-clone d'Epic + à la concurrence.

## 💰 Économie (vérifiée)

- **Engagement payout** = 40 % du revenu net réparti selon l'engagement (~**0,05-0,15 €/1000 min**, pool ~10-20 M€/mois partagé entre **tous** les créateurs).
- **+ Ventes d'items in-island** : **100 % de la valeur V-Bucks jusqu'au 31 janv. 2027** (fenêtre à exploiter !), puis ~74 %. ⚠️ **Jamais** de cosmétiques standards (interdit).
- **Seuil 100 $ / 12 mois glissants — sinon REMISE À ZÉRO.**
- **Réalité** : solo débutant **100-300 €/mois** les 3-6 premiers mois ; **500-3000 $/mois** en croissance si 1-2 maps accrochent ; ~**4 %** des créateurs font ≥ 20 000 $/an (concentration extrême). 1er paiement 60-90 j après publication.

## 🚫 Interdits (pénalités jusqu'au ban)
- Maps / marketing **« XP / AFK / coin farm »** trompeurs (Epic escalade jusqu'au bannissement).
- Clones identiques en masse sans valeur ajoutée.

## 🧰 Outillage (gratuit sauf mention)

| Outil | Rôle | Coût |
|---|---|---|
| **Epic Developer Assistant** | Assistant IA officiel (Verse + Scene Graph) — base de génération | Gratuit |
| **`verse.digest`** | Fichiers d'API officiels Epic → **valider** tout Verse généré (anti-hallucination) | Gratuit |
| **UEFN-TOOLBELT** | 287+ outils Python (scattering, arènes, boilerplate Verse, 4698 devices) | Gratuit (open-source) |
| **Python 3.11 éditeur** | Scripting de world-building | Gratuit — ⚠️ **beta allow-list à demander** (verrou n°1) |
| **MCP UEFN** (`KirChuvakov/uefn-mcp-server`, `quangdang46/uefn-verse-mcp`) | Piloter un éditeur UEFN **lancé** depuis Claude Code | Gratuit |
| **Templates** (Delta UEFN, packs tycoon/brainrot) | Squelettes à reskin (le vrai levier) | 0-50 $ |
| **Fortnite.GG / Creator Portal Analytics** | Veille tendances + métriques rétention/payout | Gratuit |
| UEFN Central | Pipeline payant (Verse validé digest + thumbnails) — **optionnel** | 19,99-29,99 €/mois |

## 🔧 Installation
Voir [../factory/fortnite/SETUP-fortnite.md](../factory/fortnite/SETUP-fortnite.md).

## La ligne dans l'usine
[../factory/fortnite/](../factory/fortnite/) (agents + setup). Référence : fiche Fortnite dans [01-plateformes/](01-plateformes/).
