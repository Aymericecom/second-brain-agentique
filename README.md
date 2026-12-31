# Second brain agentique

Le second brain de ton collègue, prêt à l'emploi.

C'est un dossier de notes Obsidian,
relié à un dépôt GitHub,
qu'un agent (Claude Code ou Cursor) lit et tient à jour.

Tout est en français.

---

## Le système en une image

```
Toi  ──parles──▶  Ton agent  ──lit──▶  INDEX.md + domaines/<X>/CONTEXTE.md
                      │
                      ├──exécute──▶  process/ et .claude/skills/
                      │
                      ├──range────▶  learning/  (+ une ligne dans l'INDEX)
                      │
                      └──écrit────▶  bus/pour-aymeric/   ◀──messages──  Aymeric
                                          ▲
                              synchro GitHub toutes les 10 min
```

---

## Chaque pièce, et pourquoi elle est là

**Le vault (ce dossier)**
C'est la mémoire commune.
Ce que l'agent apprend aujourd'hui, il le retrouve demain,
même dans une conversation neuve.

**`CLAUDE.md`**
Les règles de ton agent.
Il le lit au début de chaque session.
C'est lui qui dit : lis le contexte d'abord, range ensuite, demande avant de publier.

**`INDEX.md`**
La carte du vault.
Une ligne par note importante, avec son chemin.
L'agent ne cherche pas au hasard : il ouvre l'index.

**`domaines/<X>/CONTEXTE.md`**
Le point d'entrée d'un sujet.
Il liste tout ce que ce sujet comporte : règles, process, skills, notes.
Pourquoi : une recherche par mots-clés rate ce qui est rangé loin.

**`learning/`**
Ce que tu apprends, rangé par branche.
Chaque branche a son `INDEX.md`.

**`process/`**
Les méthodes pas à pas.
Comment ranger, comment passer la main, comment vérifier un travail.

**`.claude/skills/`**
Les mêmes méthodes, au format que l'agent déclenche tout seul
quand ta demande correspond à leur description.

**`bus/`**
La boîte aux lettres entre toi, ton agent et Aymeric.
Un message = un fichier.
Traité = rangé dans `done/`.

**`memoire/`**
Les décisions et les reprises de session.
Pour qu'un agent qui revient sache où on en était.

**`automatisations/`**
Ce qui tourne tout seul : la synchro GitHub toutes les 10 minutes.

**`.obsidian/`**
Les réglages d'Obsidian. Rien à toucher.

---

## Démarrage en 10 minutes

### 1. Installer Obsidian (2 min)

Télécharge Obsidian sur le site officiel (obsidian.md), puis installe-le.

### 2. Récupérer le vault (2 min)

Dans le Terminal :

```bash
cd ~
git clone https://github.com/Aymericecom/second-brain-agentique.git
```

### 3. Ouvrir le vault dans Obsidian (1 min)

Obsidian → « Ouvrir un dossier comme coffre » → choisis `~/second-brain-agentique`.

Commence par lire ce README, puis [[INDEX]].

### 4. Installer Claude Code (3 min)

Installe Claude Code (suis la page d'installation officielle de Claude Code).

Puis, dans le Terminal :

```bash
cd ~/second-brain-agentique
claude
```

Dis-lui : « Lis CLAUDE.md et INDEX.md, puis explique-moi le vault. »

Si tu utilises Cursor : ouvre le même dossier, `AGENTS.md` renvoie aux mêmes règles.

### 5. Activer la synchro automatique (2 min)

```bash
cd ~/second-brain-agentique
bash automatisations/installer-sync-mac.sh
```

Toutes les 10 minutes, ton vault est envoyé sur GitHub,
et ce qui a changé sur GitHub est récupéré.

Vérifie :

```bash
tail -n 20 /tmp/second-brain-agentique-sync.log
```

### 6. Utiliser le bus

Pour écrire à Aymeric : crée un fichier dans `bus/pour-aymeric/`.

Pour lire ce qu'il t'a envoyé : ouvre `bus/pour-mathis/`.

Le détail : [[bus/README]].

---

## Les 3 gestes du quotidien

1. **Avant une tâche** : l'agent ouvre l'`INDEX.md` et le `CONTEXTE.md` du domaine.
2. **Après un apprentissage** : une note dans `learning/`, et une ligne ajoutée dans l'index de sa branche.
3. **Pour passer la main** : un message dans le bus.

---

## Ce dépôt est public

N'importe qui peut le lire.

N'y mets jamais :
- une clé, un mot de passe, un jeton
- une adresse e-mail ou un numéro de téléphone
- des chiffres d'argent, des données clients
- un lien vers un document privé
- ta vie personnelle
