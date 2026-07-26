# 💸 Pourquoi Steam et le mobile sont payants (et pas Roblox/Fortnite/web)

> Question : « Pourquoi mobile / Steam c'est payant ? »

## TL;DR

Steam et les stores mobiles sont des **boutiques fermées et contrôlées** : tu vends **ton** jeu, et ils encaissent **ton** argent. Le frais d'entrée sert de **barrière anti-spam + vérification d'identité** et finance l'infrastructure (paiement, hébergement, anti-fraude, certification). Les plateformes **gratuites** (Roblox, Fortnite, portails web) ne te font pas payer parce qu'elles se rémunèrent **autrement** : elles prennent une part de ta monétisation. Donc plus tu publies, plus *elles* gagnent → aucun intérêt à te facturer l'entrée.

---

## 1. Steam — 100 $ par jeu

- **Le frais** : « **Steam Direct** » = **100 $ USD une fois par jeu** (par fiche/app) à publier.
- **C'est récupérable** : Valve te **rembourse les 100 $** une fois que le jeu a généré **1 000 $** de revenus. C'est donc plus un **dépôt de garantie** qu'un coût pur.
- **En plus** : Valve prend une **commission de ~30 %** sur les ventes (dégressive à gros volume).

### Pourquoi ce frais existe
- Avant 2017, Steam utilisait « **Greenlight** » (vote communautaire). Résultat : flot de jeux bâclés, faux jeux, fraude.
- Valve l'a remplacé par **Steam Direct + frais fixe** : le frais rend le **spam de masse coûteux** et force une **vérification fiscale/d'identité** (formulaire fiscal, infos bancaires).
- Traduction : la barrière est **volontairement conçue pour décourager exactement une « farm » de jeux jetables**.

### Conséquence pour notre projet
- 100 $ × beaucoup de jeux = **cher et risqué** (la majorité ne récupèrent jamais leurs 1 000 $).
- ➡️ **Steam = pour 1 jeu fini et soigné plus tard, pas pour la farm.** Reporté tant qu'on est à 0 €.

---

## 2. Mobile — Google Play & Apple

### Google Play (Android)
- **Frais** : **25 $ une seule fois** (à vie, couvre toutes tes apps).
- **Commission** : 15 % (premier million $/an) à 30 %.
- **Pourquoi** : vérification d'identité du développeur + réduction du spam/fraude. Google impose aussi (depuis 2023-2024) une **vérification renforcée** et, pour les nouveaux comptes perso, une phase de **test obligatoire** avant publication.

### Apple App Store (iOS)
- **Frais** : **99 $ par AN** (abonnement Apple Developer Program, **récurrent**).
- **Commission** : 15-30 %.
- **Contraintes cachées** : il faut un **Mac** pour compiler/signer une app iOS → coût matériel indirect.
- **Pourquoi** : finance la certification (notarization), la signature de code, et sert de **filtre qualité/identité**.

### Conséquence pour notre projet
- Google Play (25 $ unique) est **presque accessible**, mais Apple (99 $/an + Mac) ne l'est pas à 0 €.
- Le vrai mur du mobile n'est même pas le frais d'inscription : c'est le **coût d'acquisition d'utilisateurs** (sans pub payante, ton app est invisible).
- ➡️ **Mobile = plus tard**, quand un petit budget pub existe.

---

## 3. Pourquoi Roblox / Fortnite / portails web sont GRATUITS

C'est le point clé à comprendre — leur **modèle économique est inversé** :

| | Steam / Apple | Roblox / Fortnite / Poki / CrazyGames |
|---|---|---|
| **Tu vends quoi ?** | Ton jeu, directement | Rien à toi — tu nourris LEUR plateforme |
| **Qui encaisse ?** | Toi (ils prennent une part) | Eux d'abord (ils te reversent une part) |
| **Frais d'entrée** | Oui (barrière anti-spam) | **Non** |
| **Leur intérêt** | Limiter le volume / fraude | **Maximiser le volume** de contenu |
| **Comment ils gagnent** | Commission + frais | Robux, pub, engagement, achats in-app |

Sur ces plateformes, **plus il y a de jeux, plus les gens restent, plus la plateforme gagne**. Te faire payer l'entrée freinerait leur propre croissance. À la place, ils prennent leur marge **sur ce que tu génères** (ex. Roblox garde une grosse part de chaque Robux dépensé ; les portails web partagent les revenus pub).

> 🧠 **Règle simple** : *Payant à l'entrée = boutique fermée et curée. Gratuit à l'entrée = la plateforme se sert sur ta monétisation.* Pour une farm à 0 €, on veut le second modèle.

---

## 4. Synthèse pour la stratégie « 0 € »

| Plateforme | Coût d'entrée | Verdict farm IA |
|---|---|---|
| **Portails HTML5** (Poki, CrazyGames…) | 0 € | ✅ Idéal au départ |
| **Roblox** | 0 € | ✅ Cible argent/audience |
| **Fortnite UEFN** | 0 € | 🟡 À étudier |
| **Google Play** | 25 $ (1 fois) | 🟡 Plus tard |
| **Apple App Store** | 99 $/an + Mac | 🔴 Reporté |
| **Steam** | 100 $/jeu | 🔴 Reporté (pas pour la farm) |

> Les chiffres ci-dessus seront recoupés par la recherche en cours (voir [05-legal-et-conditions.md](../05-legal-et-conditions.md) et [04-monetisation.md](../04-monetisation.md)).
