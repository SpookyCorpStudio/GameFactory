# 02 — Stratégie

> Synthétisée à partir de la recherche vérifiée (juin 2026). C'est le document le plus important du projet.

## ⚠️ Le constat central (anti-hype) — à lire en premier

**La stratégie « volume pur » échoue.** Les chiffres sont sans appel :

- Roblox : payout **médian** d'un dev ≈ **1 440 $/an** ; ~**7,9 millions** d'expériences ont **< 1 000 heures** jouées sur 12 mois, contre seulement ~526 au-dessus de 10 M d'heures.
- itch.io : 900 000+ jeux, revenu **moyen** ~1 200 $/titre, la plupart ≈ 0.
- Le revenu suit une **loi de puissance** brutale : une fraction infime des jeux capte 90 %+ des revenus.

**Ce qui distingue les jeux qui gagnent de l'argent n'est PAS leur nombre, mais :**

1. **La rétention** (D1/D7) — c'est le **signal n°1** des algorithmes de découverte (Roblox « Recommended For You », portails). Un seul jeu à forte rétention bat 50 jeux jetables.
2. **Le hook des premières secondes** — sur Roblox, les joueurs « casual » partent en < 2 min, les « core » restent ~37 min (**écart 15×**). Le hook conditionne la rétention D1, donc l'algorithme.
3. **La viralité / co-play** + le marketing short-form (clips TikTok/Shorts du hook).

> 🎯 **La bonne formulation de la « farm »** : non pas « beaucoup de petits jeux », mais **« beaucoup de tentatives rapides + sélection darwinienne sur la rétention, le tout automatisé par l'IA »**. Produire 100 jeux à D1 = 10 % rapporte ~0 €. Produire 30 jeux et concentrer l'IA sur les 2 qui atteignent D1 = 35 % peut faire un vrai business.

## L'approche retenue (multi-canal)

### 🥇 Cœur de la farm — Jeux web HTML5 + distribution sociale intégrée
Générer des jeux web (Phaser/Kaboom.js) par IA, puis les diffuser là où la **distribution est gratuite et intégrée** :
- **Reddit Devvit** (hosting gratuit + feed viral)
- **Telegram Mini Apps** (audience massive + pub/Stars)
- **Discord Activities** (90 % revshare + cadeaux viraux)
- **Portails HTML5** (CrazyGames/Poki/GameDistribution) pour les revenus pub

**Pourquoi** : 100 % gratuit, 100 % web (donc le plus automatisable par IA), et ces plateformes **apportent le trafic** (contrairement à itch.io qui n'apporte rien).

### 🥈 Audience & argent — Roblox
La plus grosse audience (132 M DAU) et la meilleure stack IA (Assistant agentique + serveur MCP officiel + génération 3D Cube). On pilote la production via IA (Claude + MCP → Studio).
**Réserve** : revenu médian faible + seuil DevEx 30 000 Robux (~114 $) → viser le volume + un hit, pas un revenu rapide.

### 🛠️ Tremplin — GDevelop (no-code + IA)
Pour produire vite sans coder, avec arcade gratuite intégrée et export vers les portails.

## Discipline de portefeuille (la clé opérationnelle)

1. **Instrumenter** chaque jeu avec des analytics de rétention dès le départ.
2. Fixer un **seuil objectif** : ex. **D1 > 25-30 %**, **D7 > 8-10 %**.
3. **Tuer vite** (1-2 semaines) tout jeu sous le seuil.
4. **Concentrer 80 %** des itérations IA sur les 1-2 jeux qui montrent un signal.
5. Le volume sert à **trouver le hit**, pas à empiler des revenus.

## Niches / formats à privilégier

- **Itérer sur des mécaniques déjà virales** plutôt qu'inventer (l'algo récompense les genres prouvés) : co-op, RNG/idle-collect, « brainrot »/tendances, tycoon, obby.
- Formats **multijoueur / co-play** (Roblox récompense le « jouer avec des amis »).
- Party-games entre amis (Discord).

> **Décision ouverte à trancher avec le porteur de projet** : quelle niche/thème viser en premier ? (jeux entre amis ? tendance virale ? puzzle ? .io multijoueur ?)

## Anti-stratégie (ce qui tue le business)

- ❌ Volume pur sans hook/rétention → multiplier des zéros.
- ❌ Publier en masse des jeux IA quasi-identiques → **bannissement de compte** (voir [05-legal-et-conditions.md](05-legal-et-conditions.md)).
- ❌ Compter sur le marketing gratuit comme solution miracle (l'organique TikTok s'est effondré début 2025 ; conversion < 1 %). Le marketing **amplifie** un bon jeu, il ne sauve pas un mauvais.
- ❌ Démarrer sur une plateforme payante (Steam/Apple) avant d'avoir un jeu prouvé rentable.
