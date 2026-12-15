# Étape 7 – A5 Fiche anomalie – BF06

**Objectif** : signaler **manuellement** une anomalie (ce que le modèle n'a pas vu) avec type, côté de la route, gravité, commentaire et photos. L'anomalie est rattachée au PK et au segment courants.

## À faire

1. Dépendance :
   ```bash
   flutter pub add image_picker
   ```
   (Android : rien à ajouter pour la prise de photo. iOS : `NSCameraUsageDescription` déjà ajouté à l'étape 6.)
2. Copie ce dossier dans le projet, puis `flutter gen-l10n` et `flutter run`.

## Validation

- Dans A4, touche une tuile de type (ou le bouton caméra) : la fiche s'ouvre, avec le PK et le segment courants.
- Choisis type, côté (SegmentedButton), gravité, écris un commentaire, ajoute 1 ou 2 photos (appareil photo).
- **Enregistrer** : retour à A4 et le compteur du type **augmente de 1** (écriture Drift → l'écran se met à jour tout seul).
- Passe en arabe : tous les libellés, y compris les types, sont traduits et la mise en page est inversée.
- L'anomalie est enregistrée avec `source = manual` et ton matricule en `validatedBy` (traçabilité, BNF05).

## Notes

- Les photos sont **copiées** dans `<documents>/photos/` ; la base ne garde que les chemins (JSON).
- Elles seront envoyées à l'étape 9 (rubrique « Anomalies et photos »).
