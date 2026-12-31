# 10 — Nettoyer le vault

## Ce que c'est

Retirer ce qui gêne : doublons, fichiers périmés, notes jamais indexées.

## Pourquoi

Un vault encombré fait perdre du temps à l'agent,
et lui fait lire d'anciennes versions.

---

## Étapes

1. **Doublons** : deux notes disent la même chose ?
   Garde la plus complète, fusionne l'autre dedans.
2. **Périmés** : une V2 a remplacé une V1 ?
   La V1 va dans `_perime/` à côté, avec « PÉRIMÉ le JJ/MM — remplacé par … ».
3. **Orphelines** : une note n'est citée dans aucun index ?
   Indexe-la ([[process/03-indexer-par-ajout]]).
4. **À trier** : regarde `learning/competences/_a-trier/` et range ce qui peut l'être.
5. **Liens cassés** : un lien d'index ne s'ouvre plus ? Corrige-le.

## Règles

- Ne supprime pas un travail validé sans l'accord d'Aymeric.
- Avant de supprimer, vérifie que rien ne cite le fichier.
- Git garde l'historique : un fichier supprimé peut être récupéré.
