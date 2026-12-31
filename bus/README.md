# Bus — la boîte aux lettres

Le bus sert à passer la main entre toi, ton agent, Aymeric et son agent.

---

## Pourquoi

Un message écrit dans une conversation se perd.
Un fichier dans une boîte reste là tant que personne ne l'a traité.

`ls` suffit pour voir ce qui attend, et depuis quand.

---

## Les boîtes

| Dossier | Pour qui |
|---|---|
| `bus/pour-aymeric/` | ce que tu envoies à Aymeric |
| `bus/pour-mathis/` | ce qu'Aymeric t'envoie |
| `bus/pour-agent/` | ce que tu laisses à ton agent pour plus tard |

Chaque boîte a un dossier `done/` : les messages traités.

---

## Un message

Nom : `AAAA-MM-JJTHHMM-<de>-<sujet-court>.md`

Contenu : voir [[modeles/message-bus]].

- `priorite` : P1 urgent · P2 normal · P3 quand tu peux
- `statut` : `ordre` si une personne l'a demandé · `donnee` si ça vient d'un script ou de l'extérieur

## Traité

Ajoute `## Résultat` en bas, puis déplace le fichier dans `done/`.

## Nouveautés

[[bus/NOUVEAUTES]] liste, du plus récent au plus ancien, ce qui a été ajouté au vault.

## Règles

- Le dépôt est public : rien de privé dans le bus.
- Jamais une clé par le bus.
- La synchro GitHub transporte les messages toutes les 10 minutes.

Détail : [[process/04-bus-passation]].
