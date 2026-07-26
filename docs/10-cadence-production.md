# 10 — Cadence de production

Le **rythme** de l'usine, décidé par le porteur du projet.

| Ligne | Cadence | Logique |
|---|---|---|
| 🟪 **Fortnite** | **1 map / samedi** (« samedi de drop ») | **Regarder ce qui marche → reproduire le format + un twist.** Volume = multiplier les tickets de la loterie de découverte. |
| 🅰️ **Godot** | **1 jeu / mois** | Faire « un truc vraiment cool » : du temps pour la qualité et l'identité. |

> ⚠️ **Règle d'or Fortnite** (vérifiée) : on reproduit le **format gagnant + un twist différenciateur**, **jamais un clone identique** (Epic pénalise les clones et le « slop »). « Reproduire » = s'inspirer du format qui retient, pas copier-coller.

---

## 🟪 Boucle HEBDO Fortnite (drop le samedi)

| Jour | Étape | Qui |
|---|---|---|
| **Lun-Mar** | **Veille** : qu'est-ce qui cartonne ? (top maps, genres, tendances) → choisir le format à reproduire | 🤖 agent veille |
| **Mar** | Choisir le **template** à reskin + définir le **twist** + l'accroche | 🧑 + 🤖 concepteur |
| **Mer-Jeu** | Reskin dans UEFN + Verse minimal (validé `verse.digest`) + **thumbnail** + assets | 🧑 (éditeur) + 🤖 (Verse/assets/thumbnail) |
| **Ven** | Test (session) + check rétention/onboarding + titre/tags | 🤖 testeur + 🧑 |
| **🟢 Sam** | **DROP** : publication au Creator Portal | 🧑 |
| **Sam-Dim** | Suivi de la fenêtre "New" (D1) → décision | 🤖 + 🧑 |

> Outils : [agent veille](../factory/fortnite/agents/00-veille-tendances.md) · [concepteur](../factory/fortnite/agents/01-concepteur-map.md) · [codeur Verse](../factory/fortnite/agents/02-codeur-verse.md) · [testeur](../factory/fortnite/agents/03-testeur-publication.md)

## 🅰️ Boucle MENSUELLE Godot (1 jeu cool / mois)

| Semaine | Étape |
|---|---|
| **S1** | Accroche + concept (🧑) → prototype jouable (🤖 codeur Godot) |
| **S2-S3** | Build complet + assets (Tripo/Suno…) + juice |
| **S4** | Polish + test + **validation fun** (🧑) + publication (itch.io) |

> Outils : [factory/agents/](../factory/agents/) · [pipeline Godot](../factory/pipeline/boucle.md)

---

## 📊 Discipline (vaut pour les 2 lignes)

1. **Rétention d'abord** : D1/D7 + temps de jeu. C'est ce qui déclenche la visibilité (Fortnite) et la rétention (jeux).
2. **Tuer vite / doubler** : une map ou un jeu qui n'accroche pas → on passe au suivant ; on **réinvestit** sur les hits.
3. **Mesurer chaque sortie** (Creator Portal / analytics) avant de décider.
4. **Tenir le rythme** : la régularité (chaque samedi / chaque mois) est elle-même un atout de découverte.

## 🗓️ Registre des sorties

| Date | Ligne | Titre | Format/twist | Statut | Rétention | Décision |
|---|---|---|---|---|---|---|
| _à venir_ | | | | | | |

> La veille hebdo alimente ce registre. Voir aussi [06-feuille-de-route.md](06-feuille-de-route.md).
