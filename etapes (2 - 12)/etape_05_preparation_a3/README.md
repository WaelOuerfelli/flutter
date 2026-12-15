# Étape 5 – A3 Préparation de la mission (hors-ligne + checklist) – BF03

**Objectif** : télécharger la mission pour travailler sans réseau (cartes de la zone), vérifier le matériel avec la checklist, puis démarrer le relevé.

## À faire

1. Dépendances :
   ```bash
   flutter pub add http flutter_map latlong2
   ```
2. **Android** : dans `android/app/src/main/AndroidManifest.xml`, avant `<application>`, ajoute (la permission Internet n'est présente par défaut qu'en debug) :
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
   ```
3. Copie ce dossier dans le projet, puis `flutter gen-l10n` et `flutter run`.

## Validation

- Depuis A2, ouvre la mission RN1 : carte avec le tracé, statistiques (km à relever, segments, limite).
- Carte « Mission non téléchargée » → bouton **Télécharger la mission** : barre de progression, puis « Mission prête hors-ligne ».
- **Mode avion** : rouvre l'écran, la carte s'affiche encore (tuiles locales).
- Le bouton **Démarrer (n / 5 vérifiés)** reste grisé tant que les 5 cases ne sont pas cochées **et** que la mission n'est pas téléchargée. Une fois actif, il mène à l'onglet Relevé (écran provisoire).

## Notes importantes

- **Politique des tuiles OpenStreetMap** : le serveur public `tile.openstreetmap.org` interdit le téléchargement massif. Ce code se limite à une petite zone et aux zooms 10 à 13 (environ 200 tuiles) et envoie un `User-Agent` identifiable. Pour la version finale, utilisez un serveur de tuiles à vous (hébergé par le Lot 2) : change seulement `urlTemplate` dans `TileDownloader`.
- Le tracé est une **droite départ → arrivée** (démo). Le Lot 2 fournira la vraie géométrie (PostGIS).
- La checklist est gardée en mémoire (réinitialisée à la fermeture de l'app) : c'est voulu, elle se refait à chaque départ.
