# Étape 3 – A1 Connexion (matricule + PIN, **hors réseau**) – BF01

**Objectif** : l'agent se connecte sans réseau. Le PIN est vérifié localement (hash + sel), la session est mémorisée dans le stockage sécurisé, et le routeur redirige selon l'état de connexion.

## À faire

1. Dépendances :
   ```bash
   flutter pub add flutter_secure_storage crypto
   ```
2. Copie ce dossier dans le projet (il **remplace** `main.dart`, `app.dart`, `app_router.dart` et les deux `.arb`).
3. Génère les textes :
   ```bash
   flutter gen-l10n
   ```
4. **Android** : dans `android/app/build.gradle(.kts)` mets `minSdk = 24` (nécessaire pour le stockage sécurisé et les étapes suivantes).
5. `flutter run`.

## Validation

- Au démarrage : écran A1. Matricule `ONSR-MED-0142`, PIN `123456` → arrive sur l'écran temporaire « Connecté ».
- Mauvais PIN → message « Code PIN incorrect ». Mauvais matricule → « Matricule inconnu ».
- **Passe en mode avion** et reconnecte-toi : ça doit marcher (BF01).
- Ferme et rouvre l'app : tu restes connecté. Bouton « Déconnexion » → retour à A1.
- Bouton `العربية` : l'écran passe en arabe, de droite à gauche.
- `flutter test` : le test du hash passe.

## Notes

- Le premier enrôlement d'un agent (création du compte et du PIN) sera fourni par le serveur (Lot 2). Ici, les agents viennent du seed.
- Amélioration possible (non faite) : blocage temporaire après 5 PIN erronés.
