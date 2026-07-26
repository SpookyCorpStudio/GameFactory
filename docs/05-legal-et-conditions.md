# 05 — Légal, conditions & risques

> Vérifié (sources 2025-2026). ⚠️ **Ce document décrit les 3 pièges qui peuvent TUER le business.** À lire avant de produire en masse. (Ceci n'est pas un conseil juridique — pour la fiscalité FR, consulter un expert-comptable.)

## 🚨 Les 3 pièges mortels

### ☠️ Piège #1 — Bannissement de compte (spam / shovelware)
**TOUTES** les plateformes interdisent désormais le contenu IA « brut » non retravaillé et **bannissent le COMPTE développeur** (pas seulement le jeu) :
- **Steam** a supprimé ~90 jeux d'un coup ET banni leurs devs (« asset-flips »).
- **itch.io** retire de la recherche les pages produites en masse / « majoritairement IA avec intervention humaine minimale » / « itérations multiples du même contenu ».
- **Poki / CrazyGames** rejettent ce qui « manque d'originalité ».
- ➡️ **Un seul compte banni peut anéantir tout le portefeuille.** Produire 100 clones quasi-identiques = suicide.

### ☠️ Piège #2 — Aucune propriété sur les assets 100 % IA
Aux USA, le contenu **purement** généré par IA **n'est PAS protégeable par copyright** (arrêt *Thaler v. Perlmutter* ; Cour suprême a refusé la révision le **2 mars 2026**).
- ➡️ Tes assets IA sont **librement copiables**, tu n'as **aucun recours** contre un cloneur, aucun actif défendable.
- ➡️ La **couche humaine** (retouche, assemblage, design original) est ce qui crée une valeur protégeable.

### ☠️ Piège #3 — Roblox + enfants = bombe COPPA/RGPD
Roblox = audience mineure. FTC sous pression + litige en cours en 2026 sur les données des < 13 ans.
- ➡️ Toute **collecte de données** ou **monétisation agressive** ciblant les enfants expose à des sanctions lourdes. Zone à éviter sans conseil juridique.

## Règles sur le contenu IA (divulgation OBLIGATOIRE)

| Plateforme | Contenu IA | Divulgation |
|---|---|---|
| **Steam** | Autorisé (les « outils de coulisse » sont **exemptés**) | **Obligatoire** pour le contenu IA livré dans le jeu (case + texte) ; garde-fous requis pour l'IA en live. |
| **itch.io** | Autorisé | **Tag obligatoire** (jeux ET asset packs) sous peine de délistage. |
| **Google Play** | Catégorie réglementée | **Label obligatoire**, enforcement renforcé pour apps visant les jeunes. |
| **Poki** | « L'IA doit aider, pas remplacer » | Doit pouvoir **fournir prompts + historique** sur demande ; pas d'assets bruts ni de code non testé. |
| **Roblox** | Encouragé (Cube, Assistant) | Soumis à modération IA massive + DMCA strict (interdit les prompts imitant des IP). |
| **Fortnite UEFN** | Pas interdit | Pas de programme IA officiel ; respecter droits d'auteur. |

> ✅ **La divulgation IA n'est PAS un blocage** : utiliser l'IA comme accélérateur + garder une couche humaine de polish est **conforme partout**. Le risque vient du **spam**, pas de l'IA en soi.

## 🇫🇷 Fiscalité France (à confirmer avec un expert-comptable)

- **Statut micro-entreprise (auto-entrepreneur)** : à créer ; déclaration obligatoire **dès le 1er euro**. Revenus de jeux/pub = **BNC**. Seuil BNC 2026 : 77 700 € (déclaration via 2042-C PRO ; option versement libératoire à l'Urssaf).
- **W-8BEN** : **indispensable** pour les plateformes US (Steam/Apple/Google/itch/CrazyGames). Sans lui = **30 % de retenue** à la source. Avec lui, le traité France-USA ramène la retenue sur royalties à **0 %**.

## Barrières d'entrée méconnues

- **Google Play** : nouveaux comptes perso (après 13/11/2023) = **test fermé 12 testeurs / 14 jours** avant prod → incompatible avec une cadence rapide en solo.
- **CrazyGames** : phase « Basic Launch » = **aucun revenu** tant que pas en « Full Launch ».

## ✅ Checklist conformité avant publication

- [ ] Aucun asset sous copyright tiers (pas de prompt imitant une IP/marque)
- [ ] Licence commerciale des assets IA vérifiée
- [ ] **Tag / divulgation IA** présent là où c'est requis (Steam, Play, itch)
- [ ] Jeu **original** et non quasi-identique à un autre du portefeuille (anti-spam)
- [ ] Pas de collecte de données sur audiences enfants (Roblox)
- [ ] Micro-entreprise créée + **W-8BEN** déposé avant le 1er encaissement
- [ ] Modération du contenu généré en live (si applicable)

## Garde-fous à automatiser dans le pipeline

1. Tag/divulgation IA automatique sur chaque page.
2. **Check anti-similarité** entre jeux (éviter les itérations quasi-identiques détectées comme spam).
3. Cadence de publication **modérée** + un jeu **original** par lot plutôt que 100 clones.
