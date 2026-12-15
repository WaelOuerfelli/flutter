# Étape 10 – A8 Preuve de travaux – BF09

**Objectif** : à la demande du décideur, photographier un aménagement réalisé, cocher les points de conformité demandés, et envoyer la preuve (par la synchronisation).

## À faire

1. Aucune nouvelle dépendance (image_picker est déjà là).
2. Copie ce dossier dans le projet, puis `flutter gen-l10n` et `flutter run`.

## Validation

- Onglet **Travaux** : une demande « Passage piéton surélevé · RL941 · PK 24+300 » avec le badge « À vérifier » (elle vient du seed de l'étape 2).
- Ouvre-la : photo « AVANT · 2022 » (emplacement), bouton pour prendre la photo « APRÈS », checklist de 4 points. Les cases sont **sauvegardées immédiatement** (ferme l'écran, rouvre : elles sont toujours cochées).
- Le bouton **Envoyer la preuve** est grisé tant qu'il n'y a pas de photo « après ». Une fois envoyé, le badge passe à « Prête à envoyer ».
- Onglet **Synchro** : « Preuve de travaux » apparaît dans la file ; après synchronisation, le badge de la demande devient « Envoyée ».
- En arabe, libellés et mise en page sont traduits.

## Notes

- La photo « avant » est un emplacement : à remplacer par l'image 2022 de la mission quand le serveur la fournira (Lot 2).
- Les points demandés sont des codes (`plateau`, `marquage`, `panneaux`, `eclairage`) traduits côté app : le décideur pourra en demander d'autres plus tard sans changer le schéma.
