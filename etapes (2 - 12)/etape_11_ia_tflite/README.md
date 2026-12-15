# Étape 11 – Brancher le vrai modèle (TensorFlow Lite) – BF05

**Objectif** : remplacer `MockDetector` par `TfliteDetector`, qui lit le flux de la caméra, exécute le modèle livré par le **Lot 5** et émet les mêmes `DetectedDefect`. L'écran A4 **ne change pas**.

## 1. Contrat à valider avec le Lot 5 (avant d'écrire une ligne)

| Point | Hypothèse du code fourni | À confirmer |
|---|---|---|
| Fichier | `assets/models/defects.tflite` | oui |
| Entrée | 1 × 320 × 320 × 3, float32, RGB, valeurs 0..1 | taille, normalisation |
| Sortie | `[1, 4 + nc, N]` (style YOLOv8 exporté) : cx, cy, w, h puis scores par classe | forme exacte |
| Boîtes | normalisées 0..1 (sinon en pixels : le code détecte et divise) | oui |
| Classes | dans l'ordre de `AnomalyType` : fishtail, unconnectedRail, obstacle5m, unpavedShoulder, longCrossing, leftTurnFromRight | ordre des 6 classes |
| Seuil | 0,5 | à régler avec les mesures de précision |

**Si le Lot 5 livre un autre format, seules `_toInput` et `_decode` changent.**

## 2. À faire

1. Dépendance : `flutter pub add tflite_flutter`.
2. Place le modèle dans `assets/models/defects.tflite`, et déclare dans `pubspec.yaml` :
   ```yaml
   flutter:
     assets:
       - assets/models/
   ```
3. Copie ce dossier dans le projet (il **remplace** `detector_provider.dart`).
4. Lance avec le vrai modèle :
   ```bash
   flutter run --dart-define=REAL_MODEL=true
   ```
   Sans cette option, le mock reste actif (pratique pour continuer à développer).

## 3. Validation

- Sur un **téléphone Android réel** : pointe la caméra vers une image/vidéo d'un défaut ; la carte de détection apparaît avec le bon type.
- Une détection n'apparaît pas plus d'une fois par défaut (anti-doublon de l'étape 6).
- Rejeter / confirmer fonctionne comme avant, et le relevé continue de s'enregistrer.
- Le téléphone ne surchauffe pas et l'aperçu reste fluide (le code limite l'analyse à ~3 images par seconde).

## 4. Risques à tester tout de suite

1. **Flux d'images + enregistrement vidéo en même temps** : selon le téléphone, le plugin `camera` peut ne pas supporter les deux simultanément. Teste dès le premier jour. Plan B : enregistrer sans flux, puis analyser la vidéo au bureau (moins « temps réel », mais conforme au principe « l'IA propose, l'humain décide »).
2. **Orientation** : le code suppose un capteur orienté à 90° (cas courant des téléphones Android). Vérifie que le cadre rouge tombe bien sur le défaut.
3. **Android uniquement** : la conversion YUV420 → RGB est écrite pour Android. L'iOS (BGRA) n'est pas géré.
4. **Performance** : si c'est lent, utilise `IsolateInterpreter` de `tflite_flutter` pour sortir l'inférence du thread principal.
