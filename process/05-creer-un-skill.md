# 05 — Créer un skill

## Ce que c'est

Un skill est une méthode rangée dans `.claude/skills/<nom>/SKILL.md`.
L'agent le lance tout seul quand ta demande correspond à sa description.

## Pourquoi

Un process doit être demandé.
Un skill se déclenche seul, au bon moment.

---

## Quand créer un skill

Quand tu refais la même méthode au moins deux fois.

## Étapes

1. Écris d'abord le process, en clair ([[process/README]]).
2. Crée le dossier `.claude/skills/<nom>/`.
3. Crée `SKILL.md` avec cet en-tête :

```
---
name: nom-du-skill
description: "Ce que fait le skill. Les phrases qui doivent le déclencher. Ce qu'il ne fait pas."
---
```

4. Écris le corps : quand l'utiliser, les étapes, ce qui est interdit, « c'est fait quand ».
5. Garde-le court : le bon contexte au bon moment vaut mieux que beaucoup d'instructions.
6. Teste : fais une demande qui doit le déclencher, vérifie qu'il est utilisé.
7. Indexe-le : ligne dans `.claude/skills/README.md` et dans le CONTEXTE du domaine.

## C'est fait quand

Le skill se déclenche sur une vraie demande,
et son résultat passe la vérification ([[process/06-deleguer-et-verifier]]).
