# Automatisations

Ce qui tourne tout seul sur ton Mac.

---

## Pourquoi

Sans automatisation, il faut penser à sauvegarder et à récupérer.
Avec elle, le vault reste à jour tout seul.

---

## Ce qui est installé

| Fichier | Ce qu'il fait |
|---|---|
| `sync.sh` | Enregistre, récupère et envoie le vault sur GitHub |
| `installer-sync-mac.sh` | Installe la synchro pour qu'elle tourne toutes les 10 minutes |
| `com.second-brain-agentique.sync.plist` | Le réglage Mac (launchd) utilisé par l'installation |

## Journal

`/tmp/second-brain-agentique-sync.log`

Méthode : [[process/08-synchro-github]].
