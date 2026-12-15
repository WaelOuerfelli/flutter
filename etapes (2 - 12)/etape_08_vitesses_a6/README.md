# Étape 8 – A6 Mesures de vitesse et calcul de la V85 – BF07

**Objectif** : saisir les vitesses mesurées au radar avec la garde nationale ; **recalculer à chaque saisie** la V85, la moyenne, le maximum et l'histogramme ; rattacher les mesures au segment.

## À faire

1. Aucune nouvelle dépendance.
2. Copie ce dossier dans le projet (il **remplace** `radar_row.dart` de l'étape 6), puis `flutter gen-l10n`.
3. Lance les tests : `flutter test` (le calcul de la V85 est testé).
4. `flutter run`.

## Validation

- Dans A4, la ligne Radar ouvre l'écran des vitesses.
- Saisis 60, 62, 65, 70, 71, 72, 75, 80, 85, 90 : la **V85 affichée est 85**, la moyenne **73** et le maximum **90**.
- L'histogramme se met à jour à chaque ajout ; les classes au-dessus de la limite sont en rouge.
- Une valeur hors 5 à 200 km/h affiche « Vitesse invalide ».
- **Valider et rattacher au segment** : retour à A4 ; la ligne Radar affiche maintenant « N véhicules · V85 X km/h ».

## Définition utilisée

V85 = vitesse en dessous de laquelle roulent 85 % des véhicules (85e percentile, méthode du rang supérieur : valeur de rang ⌈0,85 × n⌉ dans la liste triée). Les classes de l'histogramme font 10 km/h, de 40 à 110+.
