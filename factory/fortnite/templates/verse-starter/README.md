# Starter Verse — device de départ

Un `creative_device` minimal pour amorcer une map UEFN.

## Utiliser
1. Dans ton projet UEFN : crée un dossier Verse, ajoute un fichier `hello_factory_device.verse` avec ce contenu.
2. **Build Verse Code** (vérifie zéro erreur).
3. Glisse le device `hello_factory_device` dans la scène.
4. Règle `MessageDelaySeconds` dans l'inspecteur.
5. Lance une session de test → tu vois les messages dans la console.

## ⚠️ Important
Ce starter est volontairement minimal et **non validé sur une install UEFN** (Godot/UEFN ne sont pas installés sur la machine de génération). Les API Verse évoluent : **valide toujours contre les `verse.digest`** de ton projet (l'agent codeur Verse le fait — voir [../../agents/02-codeur-verse.md](../../agents/02-codeur-verse.md)).

## Ensuite
Remplace ce device par la logique de ta map (voir l'agent concepteur → codeur Verse).
