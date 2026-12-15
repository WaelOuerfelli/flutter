# Étape 12 – Tests, critères d'acceptation et livraison de l'APK

## 1. Lancer tous les tests

Copie ce dossier dans le projet, puis :
```bash
flutter analyze
flutter test
```
Tests présents : hash du PIN (étape 3), calcul du PK (6), V85 et histogramme (8), reprise après coupure (12).
`flutter analyze` doit être sans erreur ; corrige les avertissements simples.

## 2. Recette complète sur téléphone (à dérouler dans l'ordre)

| # | Scénario | Attendu | Besoin |
|---|---|---|---|
| 1 | Mode avion, connexion avec le PIN | Connexion réussie | BF01, BNF01 |
| 2 | Bascule en arabe sur chaque écran A1 à A8 | Texte traduit, mise en page RTL, aucun débordement | BNF02 |
| 3 | Télécharger la mission avec réseau, puis passer en avion | Carte et checklist utilisables | BF03 |
| 4 | Relevé de quelques minutes en avion | Vidéo, PK, détections enregistrés | BF04, BF05 |
| 5 | Confirmer une détection, en rejeter une | Compteur +1 ; rejet tracé en base | BF05 |
| 6 | Fiche anomalie avec 2 photos | Compteur +1 ; source « manual » | BF06 |
| 7 | Saisir 10 vitesses | V85 / moyenne / histogramme corrects | BF07 |
| 8 | Synchroniser avec coupure à 60 % puis réessayer | Reprise à 60 %, aucune perte | BF08 |
| 9 | Preuve de travaux avec photo et checklist | Envoyée à la synchro | BF09 |
| 10 | Tuer l'app en plein relevé, la rouvrir | Données déjà saisies conservées | BNF01 |
| 11 | Lecture avec gants / en véhicule : boutons atteints sans erreur | Zones tactiles suffisantes | BNF06 |

## 3. Mesures pour les critères d'acceptation du pilote (tableau 4.1)

| Critère | Ce que ton lot fournit |
|---|---|
| Relevé hors-ligne sans perte | Scénarios 4, 8 et 10 |
| Gain de temps | Chronomètre un relevé de 1 km et compare à la durée de codification 2022 (avec l'analyste) |
| Précision de l'IA | `loadAiStats(db, missionId)` (fichier `ai_stats.dart`) donne le taux de détections confirmées et le taux d'oublis rattrapés à la main |

Pour voir ces chiffres pendant un test, ajoute temporairement dans `SurveyController.stop()` :
```dart
final s = await loadAiStats(_db, _mission!.id);
debugPrint('IA: ${(s.confirmationRate * 100).round()} % confirmées, ${(s.missedRate * 100).round()} % oublis');
```
(import `ai_stats.dart` et `package:flutter/foundation.dart`).

## 4. Construire l'APK

```bash
flutter build apk --release --split-per-abi
```
Fichier produit : `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk` (le plus courant).
Pour une démonstration, la signature de debug suffit. Pour une diffusion réelle, crée un keystore et configure `android/app/build.gradle` (voir la doc Flutter « Build and release an Android app »).
Avec le vrai modèle : ajoute `--dart-define=REAL_MODEL=true`.

## 5. Ce qui n'est PAS couvert (à dire honnêtement à l'encadrante)

- Note vocale (bouton micro de la maquette A4) : hors besoins BF.
- Géométrie réelle des routes et vrai serveur : dépendent du Lot 2 (le PK actuel est une projection sur une droite).
- Vrai modèle IA : dépend du Lot 5 (étape 11 prête, à valider avec leur format).
- Floutage des visages et plaques (BNF03) : à faire côté serveur après l'envoi.
- Blocage après plusieurs PIN erronés, envoi automatique en arrière-plan : améliorations possibles.
- iOS : conversion d'images de l'IA non gérée (Android visé).
