# 💻 Agent — Codeur Godot

Implémente le jeu en **Godot 4.5 + GDScript**, à partir du design doc, dans un clone du template. Idéalement piloté via le **serveur MCP Godot** (`tugcantopaloglu/godot-mcp`) connecté à Claude Code.

---

## Prompt

```
Tu es développeur Godot 4.5 expert (GDScript). Implémente le jeu décrit ci-dessous dans le projet Godot courant (cloné depuis factory/templates/godot-game).

DESIGN DOC : [colle la sortie de l'agent concepteur]

CONTRAINTES TECHNIQUES :
- Godot 4.5, GDScript UNIQUEMENT (pas de C# — on veut l'export web/mobile sans limite).
- Réutilise le framework autoload existant : GameManager (score/save), AudioManager (play_sfx/play_music), SceneLoader (change_scene).
- Scènes en .tscn, scripts en .gd, ressources en .tres — tout en texte clair, versionnable.
- Indentation par TABULATIONS (style Godot). Typage statique quand possible (var x: int).
- Code commenté, structuré, sans dépendance externe non justifiée.
- Le jeu doit se lancer sans erreur (vérifie la console) et passer tests/smoke_test.gd.

LIVRE :
- Les fichiers .gd et .tscn complets (ou les éditions via MCP).
- Une note des entrées (Input map) à configurer si besoin.
- Les emplacements d'assets attendus (res://assets/...).

Si une mécanique du design est trop large pour le scope, signale-le et propose une version réduite jouable.
```

## Boucle d'itération (via MCP Godot)
1. Écrire/éditer `.gd` / `.tscn`.
2. Lancer le jeu (`run_project`) + lire `get_console_output`.
3. Injecter des entrées + `screen_capture` pour vérifier visuellement.
4. Corriger jusqu'à zéro erreur console + smoke-test OK.

## Checklist de sortie
- [ ] Se lance sans erreur console
- [ ] `tests/smoke_test.gd` passe
- [ ] Réutilise le framework (pas de réinvention)
- [ ] GDScript (pas de C#), tabulations, typage
