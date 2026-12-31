# 09 — Routines quotidiennes

## Ce que c'est

Les petits gestes qui gardent le vault utile, chaque jour.

## Pourquoi

Un second brain ne sert que s'il est tenu à jour.
Quelques minutes par jour suffisent.

---

## Le matin

1. Ouvre `bus/pour-mathis/` : messages en attente ?
2. Lis [[bus/NOUVEAUTES]] : quelque chose de nouveau ?
3. Lis [[memoire/REPRISE]] : prochaine étape ?

## Pendant la journée

- Un apprentissage → range-le et indexe-le ([[process/02-ranger-un-apprentissage]]).
- Une question ou un rendu pour Aymeric → un message dans `bus/pour-aymeric/`.

## Le soir

1. Mets à jour [[memoire/REPRISE]].
2. Marque traités les messages finis (dans `done/`).
3. Vérifie la synchro :

```bash
tail -n 5 /tmp/second-brain-agentique-sync.log
```

## Une fois par semaine

Fais un tour de nettoyage : [[process/10-nettoyer-le-vault]].
