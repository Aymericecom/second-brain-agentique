# Skills

Un skill = un dossier `.claude/skills/<nom>/SKILL.md`.

---

## Pourquoi

Claude Code lit la `description` de chaque skill.
Quand ta demande y correspond, il charge le skill tout seul.

Tu n'as pas à te souvenir du nom de la méthode.

---

## Le format

```
---
name: nom-du-skill
description: "Ce que fait le skill. Les phrases qui le déclenchent. Ce qu'il ne fait pas."
---

# Titre

## Quand l'utiliser
## Étapes
## Interdit
## C'est fait quand
```

---

## Les skills de ce vault

| Skill | Ce qu'il fait | Process lié |
|---|---|---|
| `ranger-apprentissage` | Range une note et l'indexe par ajout | [[process/02-ranger-un-apprentissage]] |
| `bus` | Lit, écrit et clôt les messages du bus | [[process/04-bus-passation]] |
| `verifier-livrable` | Contrôle un travail avant de le rendre | [[process/06-deleguer-et-verifier]] |

Pour en créer un : [[process/05-creer-un-skill]].
