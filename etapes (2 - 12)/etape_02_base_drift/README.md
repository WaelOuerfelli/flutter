# Étape 2 – Base de données locale (Drift / SQLite)

**Objectif** : stocker missions, anomalies, détections IA, mesures radar, trace GPS, file d'envoi et preuves de travaux **sur le téléphone** (BNF01), et charger des données de démo.

## À faire

1. Ajoute les dépendances (si pas déjà fait) :
   ```bash
   flutter pub add drift sqlite3_flutter_libs path_provider path crypto
   flutter pub add dev:drift_dev dev:build_runner
   ```
2. Copie le contenu de ce dossier dans ton projet (`lib/core/db/*`, `lib/core/utils/*`, `lib/main.dart`).
3. Génère le code Drift :
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
   Cela crée `lib/core/db/app_database.g.dart`. Relance cette commande **à chaque modification de `tables.dart`**.
4. Lance l'app : `flutter run`.

## Validation

- La console affiche : `Missions en base : 3`.
- Relance l'app : toujours 3 (le seed ne duplique pas).
- Si tu changes `tables.dart` plus tard, désinstalle l'app (ou passe `schemaVersion` à 2 avec une migration) sinon la base existante ne correspondra plus.

## Points à retenir

- **Les PK sont stockés en mètres** (`467420` = PK 467+420), affichés via `formatPk`.
- Dans les fichiers qui importent Flutter, importe Drift avec `show` (`import 'package:drift/drift.dart' show Value;`) : Drift et Flutter définissent tous deux `Column` et `Table`.
- Le matricule de démo est `ONSR-MED-0142`, PIN `123456` (utilisé à l'étape 3).
- Supprime la ligne `debugPrint` dans `main.dart` quand c'est validé.
