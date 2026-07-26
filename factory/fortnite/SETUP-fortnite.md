# 🔧 SETUP — Ligne Fortnite (UEFN)

À faire une fois pour pouvoir produire et publier des maps Fortnite.

## 1. Compte & éligibilité

- **Compte Epic Games** avec **2FA** activé.
- **Island Creator Program** (gratuit) : il faut **18 ans**, compte d'**au moins 30 jours**, et **7 jours d'édition** Creative/UEFN sur les 30 derniers jours. Inscription : https://create.fortnite.com/
- Pour les payouts : interview fiscale (W-8BEN pour un résident FR → 0 % de retenue US au lieu de 30 %), versements via Hyperwallet, **seuil 100 $/12 mois (sinon remise à zéro)**.

## 2. UEFN (l'éditeur)

- Installe **UEFN** (Unreal Editor for Fortnite) via l'**Epic Games Launcher** (Windows, PC correct requis).
- UEFN inclut l'éditeur de Verse (VS Code intégré) et génère les fichiers **`verse.digest`** (la doc API locale — essentielle pour valider le code IA).

## 3. Outillage IA (vérifié — stack 0 €)

> ⚠️ **Rappel stratégie** (vérifié) : ne PAS compter sur l'IA pour écrire le Verse complexe (elle hallucine). Partir de **templates device-based** + IA pour assets/thumbnails/idéation. Verse **minimal**, **validé contre `verse.digest`**.

- **Epic Developer Assistant** (gratuit, officiel) : génère Verse + Scene Graph. Base de travail. https://dev.epicgames.com/community/assistant/fortnite
- **`verse.digest`** : fichiers d'API officiels générés par UEFN (versionnés par release). **Valider tout Verse généré contre eux** avant de compiler = la clé anti-hallucination.
- **UEFN-TOOLBELT** (open-source, gratuit) : 287+ outils Python (scattering de props, arènes procédurales, boilerplate Verse, 4698 devices). `undergroundrap/UEFN-TOOLBELT`. **Dépend de la beta Python 3.11.**
- **Python 3.11 dans l'éditeur** : ⚠️ **beta en allow-list Epic — DEMANDER L'ACCÈS dès maintenant** (c'est le verrou n°1 de l'automatisation du world-building). Sans ça : « Python disabled ».
- **MCP UEFN** (gratuit) pour piloter l'éditeur **lancé** depuis Claude Code : `KirChuvakov/uefn-mcp-server` (28 outils : spawn/transform acteurs, execute_python) ou `quangdang46/uefn-verse-mcp`.
- **Templates** à reskin (le vrai levier) : Delta UEFN, packs tycoon/brainrot (0-50 $).
- **Optionnel payant** : UEFN Central (19,99-29,99 €/mois) — pipeline Verse validé digest + thumbnails. À ne prendre que si le temps gagné le justifie.

> ❌ Pas de build/publication en ligne de commande : l'éditeur GUI reste requis et la **publication finit à la main** au Creator Portal.

## 4. Première map (validation de la chaîne)

1. Crée un projet UEFN vide.
2. Ajoute un **device Verse** depuis le starter : [templates/verse-starter/](templates/verse-starter/).
3. Compile le Verse (Build Verse Code) → vérifie zéro erreur.
4. Lance une session de test (Launch Session).
5. **Publie** une île privée pour valider tout le flux jusqu'au code d'île.

## ✅ Critère de réussite
Tu sais publier une île test de bout en bout (UEFN → code d'île jouable). À partir de là, l'IA accélère le Verse et le design ; toi tu gères l'éditeur et la publication.
