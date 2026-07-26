# 🔭 Agent — Veille tendances Fortnite (hebdo)

Lancé **chaque semaine** (lun-mar) pour répondre : *« qu'est-ce qui cartonne là, et qu'est-ce qu'on reproduit pour le drop de samedi ? »*

> Implémenté comme workflow : `veille-fortnite-hebdo` (2 étapes : veille → propositions). Ce fichier = le prompt de référence si tu le lances à la main.

---

## Prompt

```
Tu fais la veille hebdo Fortnite Creative/UEFN pour une usine à maps (solo + IA, 1 map/samedi, stratégie = reproduire les FORMATS gagnants + un twist, jamais un clone identique).

ÉTAPE 1 — VEILLE (web, sources type Fortnite.GG, trackers, news, juin 2026) :
- Top maps actuelles par CCU / temps de jeu (nommées + créateur + métrique).
- Maps qui MONTENT cette semaine.
- Genres/formats dominants (tycoon, simulator, brainrot steal/dig/merge, horror, parkour…).
- Toute tendance virale récente à surfer.

ÉTAPE 2 — PROPOSITIONS pour le drop de samedi (x3) :
Pour chaque proposition : titre, genre à cloner, ce qu'on reproduit, LE TWIST différenciateur, pourquoi ça retient (D1/D7), piste de template device-based, effort (faible/moyen/élevé), risque (anti-clone Epic).
Termine par : le "pick de la semaine" + les garde-fous (pas de map XP/AFK farm = ban ; différenciation obligatoire).
```

## Cadence
- **Quand** : lundi/mardi, pour publier le **samedi**.
- **Sortie** : alimente le registre de [docs/10-cadence-production.md](../../../docs/10-cadence-production.md) et lance la boucle (concepteur → reskin → test → drop).

## Garde-fous
- Reproduire le **format**, pas la map → toujours un twist/thème propre.
- Rétention > volume : un format qui retient bat 10 clones.
- Jamais de « XP/AFK/coin farm » (pénalités Epic jusqu'au ban).
