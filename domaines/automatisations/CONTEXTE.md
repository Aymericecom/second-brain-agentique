# CONTEXTE — Automatisations

Point d'entrée pour ce qui tourne tout seul :
synchro GitHub, routines du jour.

---

## 1. Ce que le domaine comporte

Synchro automatique toutes les 10 minutes · installation sur Mac · routines quotidiennes · journaux d'erreur.

## 2. Règles

| Date | Règle |
|---|---|
| 31/12/2026 | La synchro ne règle jamais seule un vrai conflit : elle s'arrête et le signale dans son journal. |
| 31/12/2026 | Un fichier de plus de 95 Mo n'est pas envoyé sur GitHub. |
| 31/12/2026 | Aucun secret dans un script ni dans un journal. |

## 3. Process et outils

- [[automatisations/README]] — ce qui est installé
- [[process/08-synchro-github]]
- [[process/09-routines-quotidiennes]]
- `automatisations/sync.sh`
- `automatisations/installer-sync-mac.sh`

## 4. Apprentissages

- [[learning/competences/automatisations/INDEX]]

_(ajoute ici une ligne par nouvel apprentissage : lien · usage · objectif final)_

## 5. Domaines voisins

[[domaines/second-brain/CONTEXTE]] · [[domaines/bus/CONTEXTE]]
