# 01 — Plateformes (inventaire complet & classement)

Inventaire de **~40 plateformes** où créer/publier des mini-jeux, classées pour le profil du projet : **0 €**, **automatisable par IA**, **orienté revenus**, **beaucoup de petits jeux**.

> Données issues d'une recherche multi-agents (juin 2026). ⚠️ Le classement final automatique a été coupé par une limite de session ; **ce classement est synthétisé manuellement** à partir des fiches vérifiées. Les chiffres détaillés sont dans [04-monetisation.md](../04-monetisation.md).

---

## 🏆 TOP — à attaquer en priorité (gratuit + IA-friendly + monétisable + actif)

| Plateforme | Coût | Outil / langage | Monétisation | Auto. IA | Verdict |
|---|---|---|---|---|---|
| **Roblox** | 0 € | Studio + Luau · **Assistant IA agentique + MCP officiel + Cube 3D/4D** | Robux → DevEx (0,0038 $/Robux, seuil 30 000 Robux ≈ 114 $) | 🟢 Haute | **#1 global.** Plus grosse audience (132 M DAU), meilleure stack IA du marché. MAIS revenu médian faible (~1 440 $/an) → jeu de **volume + hit**, pas revenu garanti. |
| **Reddit Devvit** | 0 € | Web (Phaser/TS) · hosting **gratuit** front+back | Reddit Developer Funds (paliers : 500 $/500 joueurs qualifiés, etc.) | 🟢 Haute | **Pépite.** 100 % gratuit, distribution **virale native** dans le feed Reddit, stack web ultra-automatisable. Idéal pour farmer du volume. |
| **Telegram Mini Apps** | 0 € | Web pur · @BotFather + hosting gratuit | Pub récompensée (Adsgram/Monetag) + Telegram Stars | 🟢 Haute | **#2.** Audience colossale, viralité par invitation, monétisation réelle dès le départ. ⚠️ éviter le pur « tap-to-earn » crypto (saturé). |
| **Discord Activities** | 0 € | Web (Embedded App SDK) | **90 % au dev** / 10 % Discord (achats, cadeaux) | 🟢 Haute | **Très bon.** Excellent partage de revenus, monétisation « cadeau » virale. Un peu plus complexe (multijoueur temps réel). |
| **Portails HTML5** (CrazyGames, Poki, GameDistribution, GameMonetize) | 0 € | Web (leur SDK pub) | Partage revenus pub (≈1 €/1000 plays côté dev) | 🟡 Moy.* | **Le canal monétisation des jeux web.** *Poki/CrazyGames sont **curés** (anti-IA brute, exigent du polish) ; GameDistribution/GameMonetize sont auto-service → pour le volume. |

> 💡 **Stratégie gagnante** : produire des jeux web (Phaser/Kaboom) par IA → publier sur **Reddit + Telegram + Discord** (distribution gratuite intégrée) **et** sur les **portails HTML5** (revenus pub). Roblox en parallèle pour viser la grosse audience.

---

## 🤖 IA-NATIVES (automatisation max, mais bémols monétisation)

| Plateforme | Coût | Comment | Monétisation | Verdict |
|---|---|---|---|---|
| **GDevelop (+ gd.games)** | 0 € | No-code + assistant IA, arcade gratuite intégrée | Pub gd.games (~60 $ seuil) + export Poki/CrazyGames | ✅ **Meilleur point de départ no-code.** Gratuit, exporte vers les portails qui paient. |
| **Rosebud AI** | Gratuit limité | « Vibe coding » : décris → l'IA génère le jeu (Phaser/3D) | ⚠️ Droits commerciaux **réservés aux plans payants** | Incarnation de la vision « IA = farm ». Prototyper gratuit, payer **seulement** si traction. |
| **Astrocade** | Freemium | Prompt → jeu complet (art/son/méca), 100 % web | ⚠️ Monétisation créateur **encore floue** | Très financé (56 M$), automatisation max. Tester l'audience, ne pas compter dessus pour des revenus stables. |
| **Websim / Seele AI / Oasis** | Freemium | Génération IA expérimentale | ❌ Aucune monétisation fiable | **R&D / inspiration uniquement.** |

---

## 🥈 SECONDAIRES / cas spécifiques

| Plateforme | Coût | Note | Verdict |
|---|---|---|---|
| **Fortnite Creative / UEFN** | 0 € | Verse (mal géré par les LLM), payouts généreux mais découverte = loterie + Sponsored Row payante | Pari secondaire à fort potentiel, **pas** le pilier d'une farm IA. |
| **Minecraft Marketplace** (Bedrock) | 0 € | Add-ons = JSON → **très automatisable par IA** ; revshare 70 % | ⚠️ Goulot = **acceptation au Partner Program** (lent/sélectif). Objectif moyen terme. |
| **Construct 3** | Gratuit limité | Moteur mûr, mais **licence payante** (~99-150 $/an) pour monétiser | Plan B qualité, pas farm gratuite de masse. |
| **Snapchat Lens / Snap Games** | 0 € | Lens Studio (éditeur proprio), 175 M+ joueurs/mois | Monétisation à l'engagement (moins directe). Si tu acceptes d'apprendre l'outil. |
| **s&box** (Facepunch) | 0 €* | Source 2 + C#, export Steam **royalty-free** | ⚠️ Très récent (avr. 2026), économie non éprouvée, **hostile au contenu IA**. À surveiller. |
| **Meta Horizon Worlds** | 0 € | TypeScript + IA générative intégrée | Audience modeste, revenus dépendants des bonus/concours Meta. |
| **GameMaker + GX.games** | 0 € | GML, publication Opera GX | Monétisation floue (surtout prix de game jams). |

---

## 🔴 À ÉVITER / mortes / risquées

| Plateforme | Statut | Pourquoi éviter |
|---|---|---|
| **Rec Room** | ☠️ **Fermée** (1 juin 2026) | Plateforme fermée, programme créateur clos. |
| **Crayta** | ☠️ Fermée (2023) | Hors course depuis longtemps. |
| **Google Play Instant** | ☠️ Arrêtée (déc. 2025) | Plus aucune publication possible. |
| **Dreams** (PlayStation) | ☠️ Support arrêté | Payant, écosystème fermé, pas de vente/export. |
| **Spatial** | ☠️ Tiers gratuits fermés (27 juil. 2026) | Pivot enterprise payant → tu jetterais ton travail. |
| **Meta FB/IG Instant Games** | 📉 Déclin | Sunset / migration forcée sept. 2026. |
| **The Sandbox / Decentraland** | 📉 Web3 en repli | Revenus en token volatil, audience minuscule, peu IA-friendly. |
| **Telegram TON « tap-to-earn »** | ⚠️ Risque/arnaque | Tokens spéculatifs (peuvent valoir 0), phishing, secteur en déclin. |
| **WeChat Mini Games** | 🚫 Inaccessible | Exige entité/licence chinoise (ICP). Énorme marché mais fermé. |
| **iMessage Games** | 🚫 Payant | 99 $/an Apple + Swift/Xcode/Mac, peu automatisable. |
| **Steam Workshop (skins CS2/Dota)** | ❌ Hors-cible | Ce sont des items cosmétiques, pas des jeux ; très sélectif. |
| **Minecraft serveurs / Realms** | ❌ Hors-cible | Business de communauté (hosting + modération continue), pas une farm. |
| **Core, VRChat, Highrise, LINE, Trailmakers** | 🟠 Faible priorité | Audience faible / niche / peu automatisable / statut incertain. |
| **Kongregate, Y8, Lagged, Armor Games, Newgrounds, Coolmath, Miniclip** | 🟠 Mineurs | Portails web mineurs ou fermés au self-serve (Miniclip = éditeur mobile fermé). |
| **Steam (PC)** | 💸 Payant | 100 $/jeu — voir [pourquoi-steam-mobile-payant.md](pourquoi-steam-mobile-payant.md). Plus tard, pour 1 jeu fini. |
| **Mobile (Apple)** | 💸 Payant | 99 $/an + le vrai mur = coût d'acquisition utilisateur. |

---

## 🧭 Conclusion : la combinaison recommandée

1. **Voie web automatisée** (cœur de la farm) : générer des jeux HTML5 par IA → publier sur **Reddit Devvit + Telegram + Discord + portails HTML5**. Tout est gratuit, web (donc 100 % automatisable), et la distribution est intégrée.
2. **Voie Roblox** (audience + argent) : viser la plus grosse audience via l'Assistant IA + MCP, en acceptant que le revenu dépend du volume et d'un hit.
3. **Tremplin no-code** : **GDevelop** pour produire vite sans coder.

> Voir le « pourquoi » et les détails : [02-strategie.md](../02-strategie.md) · [04-monetisation.md](../04-monetisation.md) · [05-legal-et-conditions.md](../05-legal-et-conditions.md)

> ⚠️ **Le piège n°1 reste valable** : le volume pur échoue. Ce qui fait l'argent = **rétention + hook**, pas le nombre de jeux. Détail dans [02-strategie.md](../02-strategie.md).
