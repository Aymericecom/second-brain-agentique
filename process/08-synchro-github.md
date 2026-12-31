# 08 — Synchro GitHub

## Ce que c'est

Un script qui, toutes les 10 minutes :
1. enregistre tes changements
2. récupère ceux des autres
3. envoie le tout sur GitHub

## Pourquoi

Le vault est partagé entre ton Mac, GitHub et Aymeric.
Sans synchro, chacun travaille sur une version différente.

---

## Installer

```bash
cd ~/second-brain-agentique
bash automatisations/installer-sync-mac.sh
```

## Lancer à la main

```bash
bash ~/second-brain-agentique/automatisations/sync.sh
```

## Vérifier

```bash
tail -n 20 /tmp/second-brain-agentique-sync.log
```

## Si ça bloque

- « rebase/merge en cours » ou « conflit » : deux versions du même fichier se contredisent.
  Le script s'arrête exprès. Demande à ton agent de régler le conflit, ou à Aymeric.
- « fetch ÉCHEC » : pas de réseau, ou pas le droit d'écrire sur le dépôt. Réessaie plus tard.
- « gros fichier retiré » : un fichier de plus de 95 Mo n'est pas envoyé.

## Arrêter

```bash
launchctl bootout gui/$(id -u)/com.second-brain-agentique.sync
```
