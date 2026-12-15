# Étape 6 – A4 Relevé : vidéo + GPS + PK + détections IA – BF04, BF05

**Objectif** : l'écran central de l'app. Il filme, suit la position GPS, calcule le **PK** en continu, reçoit des détections de défauts (ici **simulées** par un `MockDetector`), laisse l'agent **confirmer ou rejeter**, et enregistre tout en base.

## À faire

1. Dépendances :
   ```bash
   flutter pub add camera geolocator wakelock_plus
   ```
2. **Android** – `android/app/src/main/AndroidManifest.xml`, avant `<application>` :
   ```xml
   <uses-permission android:name="android.permission.CAMERA"/>
   <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
   <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
   ```
   `minSdk = 24` dans `android/app/build.gradle(.kts)` (déjà fait à l'étape 3).
3. **iOS** (si tu testes dessus) – `ios/Runner/Info.plist` :
   ```xml
   <key>NSCameraUsageDescription</key><string>Filmer le tronçon à relever</string>
   <key>NSLocationWhenInUseUsageDescription</key><string>Calculer le point kilométrique</string>
   ```
4. Copie ce dossier dans le projet, puis `flutter gen-l10n` et `flutter run` (de préférence sur un **vrai téléphone**).

## Validation

- Depuis A3, après téléchargement et checklist : le bouton Démarrer mène à l'écran Relevé avec l'aperçu caméra.
- Bouton rouge : l'enregistrement démarre (chrono REC), le PK, la vitesse et la limite s'affichent. Toutes les ~8 s, une **détection simulée** apparaît (cadre rouge sur l'image + carte avec ✕ / ✓).
  - ✓ **Confirmer** : le compteur du type correspondant augmente (et l'anomalie est créée avec `source = ia` et ton matricule).
  - ✕ **Rejeter** : la détection est marquée rejetée (utile pour améliorer le modèle).
- Rebouton rouge : la vidéo est copiée dans le stockage de l'app et ajoutée à la file d'envoi (étape 9). Un message « Vidéo enregistrée » apparaît.
- Sans GPS réel (émulateur) : Android Studio > Extended controls > Location > charge un itinéraire (GPX) autour de 33.6, 10.3 pour voir le PK avancer.
- Toucher une tuile de type d'anomalie ouvre l'écran provisoire A5 (étape 7).
- `flutter test` : le test du calcul de PK passe.

## Comment c'est conçu

- `DefectDetector` est une **interface** : `MockDetector` aujourd'hui, `TfliteDetector` à l'étape 11. L'écran ne change pas.
- Un même défaut n'est pas re-proposé dans les 20 m (anti-doublon).
- Le PK est une **projection** sur la droite départ → arrivée (démo). Avec la géométrie réelle du Lot 2, seule `PkService.estimate` change.
- Bouton caméra (en bas à gauche) : crée une anomalie manuelle au PK courant. Le bouton micro de la maquette (note vocale) n'est pas dans les besoins BF et n'est pas implémenté.
