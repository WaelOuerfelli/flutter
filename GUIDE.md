# TunRAP Lite – Lot 1 : application mobile de l'agent de terrain (Flutter)

Ce dossier contient **toutes les étapes de 2 à 12**. L'étape 1 (projet, thème, i18n FR/AR, routeur à 4 onglets) est déjà faite chez toi.

## Comment utiliser

1. Ouvre le dossier `etape_XX_...` de l'étape en cours et lis son `README.md`.
2. Copie le contenu du dossier **à la racine de ton projet** `tunrap_agent` (`lib/`, `test/`, etc.), en acceptant les remplacements. Chaque dossier contient les fichiers **complets** (jamais de « modifie la ligne X »), y compris `main.dart`, le routeur et les fichiers `.arb` quand ils changent.
3. Lance les commandes indiquées, puis fais la **validation** de l'étape.
4. **Ne passe à l'étape suivante que si la validation est OK.**

## Important : ce que je n'ai pas pu vérifier

Je n'ai pas Flutter dans mon environnement : le code n'a donc **pas été compilé**. Il est écrit pour Dart 3 / Flutter récent, en évitant les API qui changent entre Riverpod 2 et 3. Si une signature diffère selon la version d'un package, `flutter analyze` te le dira : corrige selon l'erreur, ou envoie-la-moi.

## Ordre des étapes

| Étape | Dossier | Écran / sujet | Besoins |
|---|---|---|---|
| 1 | (faite) | Projet, thème, i18n, routeur | BNF02 |
| 2 | etape_02_base_drift | Base locale Drift + données de démo | BNF01 |
| 3 | etape_03_connexion_a1 | A1 Connexion hors-ligne | BF01 |
| 4 | etape_04_missions_a2 | A2 Missions + bascule FR/AR | BF02 |
| 5 | etape_05_preparation_a3 | A3 Préparation, carte hors-ligne | BF03 |
| 6 | etape_06_releve_a4 | A4 Relevé : vidéo, GPS, PK, détections IA (mock) | BF04, BF05 |
| 7 | etape_07_anomalie_a5 | A5 Fiche anomalie | BF06 |
| 8 | etape_08_vitesses_a6 | A6 Vitesses et V85 | BF07 |
| 9 | etape_09_synchro_a7 | A7 Synchronisation reprenable | BF08 |
| 10 | etape_10_travaux_a8 | A8 Preuve de travaux | BF09 |
| 11 | etape_11_ia_tflite | Branchement du vrai modèle (Lot 5) | BF05 |
| 12 | etape_12_tests_livraison | Tests, critères d'acceptation, APK | tous |

## Dépendances (cumul)

```bash
flutter pub add flutter_riverpod go_router drift sqlite3_flutter_libs path_provider path crypto flutter_secure_storage intl:any http flutter_map latlong2 camera geolocator wakelock_plus image_picker connectivity_plus
flutter pub add flutter_localizations --sdk=flutter
flutter pub add dev:drift_dev dev:build_runner
# étape 11 seulement :
flutter pub add tflite_flutter
```
(Chaque README rappelle ce qu'il faut ajouter à son étape.)

## Mocks et dépendances avec les autres lots

| Dépend de | Ce que tu utilises pendant le développement | Remplacement réel |
|---|---|---|
| Lot 5 (modèle IA) | `MockDetector` (étape 6) | `TfliteDetector` (étape 11) |
| Lot 2 (API, auth, tus) | `MockTransport` (étape 9), agents de démo (étape 2) | `ApiTransport` + tus (voir `docs` de l'étape 9) |
| Lot 2 (géométrie routes) | droite départ → arrivée (étape 5) | géométrie PostGIS réelle |

## Matrice besoins → étapes

| Besoin | Étape(s) |
|---|---|
| BF01 connexion matricule + PIN hors réseau | 2, 3 |
| BF02 missions du jour, FR/AR | 4 |
| BF03 mission hors-ligne + checklist | 5 |
| BF04 vidéo + GPS + PK | 6 |
| BF05 détections IA, confirmer/rejeter | 6, 11 |
| BF06 anomalie manuelle | 7 |
| BF07 radar → V85 | 8 |
| BF08 synchro reprenable | 9 |
| BF09 preuve de travaux | 10 |
| BNF01 hors-ligne | 2 à 10 (tout est local d'abord) |
| BNF02 bilinguisme / RTL | 1, puis ARB à chaque étape |
| BNF05 traçabilité (source + validateur) | 6, 7 |
| BNF06 grandes zones tactiles | thème (boutons 56 dp) |
