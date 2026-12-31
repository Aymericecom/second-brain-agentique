# 03 — Indexer par ajout

## Ce que c'est

Après chaque nouvelle note, règle ou skill,
on ajoute une ligne dans deux fichiers :
- le `INDEX.md` de la branche
- le `CONTEXTE.md` du domaine

## Pourquoi

L'agent ne lit pas tout le vault.
Il lit les index.

Une note absente des index est invisible pour lui.

« Par ajout » : on n'efface ni ne réécrit les lignes existantes.
Ainsi rien de ce qui était trouvé avant ne disparaît.

---

## Étapes

1. Ouvre `learning/competences/<branche>/INDEX.md`.
2. Ajoute une ligne sous « Les notes » :

```
- JJ/MM/AAAA — [[nom-de-la-note]] · usage : … · objectif final : …
```

3. Ouvre `domaines/<X>/CONTEXTE.md` du domaine concerné.
4. Ajoute la même ligne dans la section « Apprentissages ».
5. Si c'est un process ou un skill nouveau, ajoute aussi sa ligne dans la section « Process et skills ».
6. Vérifie que le lien ouvre bien la note.

## Exemple

```
- 31/12/2026 — [[2026-12-31-relire-avant-de-livrer]] · usage : vérifier un livrable avant de le rendre · objectif final : des livrables justes du premier coup
```

## C'est fait quand

Les deux fichiers citent la note, avec usage et objectif final.
