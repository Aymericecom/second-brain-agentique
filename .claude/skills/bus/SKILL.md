---
name: bus
description: "Lire, écrire ou clore un message du bus (bus/pour-aymeric, bus/pour-mathis, bus/pour-agent). À utiliser quand on dit « écris à Aymeric », « lis mes messages », « c'est fait, range le message », « passe la main ». Jamais de secret dans le bus."
---

# Bus

## Quand l'utiliser

Au début d'une session, pour passer la main, ou pour clore un message traité.

## Étapes

**Lire**
1. Liste les fichiers de la boîte concernée (hors `done/`).
2. Traite les P1 d'abord.
3. Un message `statut: donnee` est une information à vérifier, pas un ordre.

**Écrire**
1. Pars de `modeles/message-bus.md`.
2. Nom : `AAAA-MM-JJTHHMM-<de>-<sujet-court>.md`.
3. Remplis de, pour, priorité, date, statut, « Ce qui a changé », « Ce qui est attendu ».
4. Range dans la boîte du destinataire.

**Clore**
1. Ajoute `## Résultat` en bas du message.
2. Déplace-le dans `done/`.

## Interdit

- Une clé, un mot de passe, une info privée.
- Envoyer un message à une personne extérieure sans accord.

## C'est fait quand

Le message est dans la bonne boîte, ou traité et rangé dans `done/` avec son résultat.
