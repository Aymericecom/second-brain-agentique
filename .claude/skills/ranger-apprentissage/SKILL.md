---
name: ranger-apprentissage
description: "Ranger un nouvel apprentissage, une règle ou une méthode dans le second brain, et l'indexer par ajout. À utiliser quand on dit « retiens ça », « range ça », « ajoute ce learning », « note cette règle ». Ne crée jamais de nouveau dossier."
---

# Ranger un apprentissage

## Quand l'utiliser

Une idée, une règle ou une méthode nouvelle doit être gardée dans le vault.

## Étapes

1. Résume l'idée en une phrase.
2. Trouve son usage (à quel travail ça sert) et son objectif final.
3. Choisis la branche dans `learning/competences/README.md` (liste fermée). Sinon : `_a-trier`.
4. Cherche un doublon. S'il existe, complète la note existante.
5. Écris la note depuis `modeles/note-apprentissage.md`, nom `AAAA-MM-JJ-titre-court.md`.
6. Ajoute une ligne dans le `INDEX.md` de la branche :
   `- JJ/MM/AAAA — [[note]] · usage : … · objectif final : …`
7. Ajoute la même ligne dans la section « Apprentissages » du `domaines/<X>/CONTEXTE.md`.
8. Vérifie que les liens s'ouvrent.

## Interdit

- Créer un dossier juste pour ranger.
- Réécrire ou supprimer des lignes d'index existantes.
- Écrire une info privée (dépôt public).

## C'est fait quand

La note est dans sa branche et citée dans les deux index, avec usage et objectif final.
