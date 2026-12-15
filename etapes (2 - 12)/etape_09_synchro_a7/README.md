# Étape 9 – A7 Synchronisation reprenable – BF08

**Objectif** : au retour, envoyer au serveur les vidéos, anomalies + photos, mesures radar, trace GPS et preuves de travaux. Si le réseau coupe (ex. à 60 %), **rien n'est perdu** et l'envoi **reprend là où il s'est arrêté**.

## À faire

1. Dépendances (déjà ajoutées normalement) :
   ```bash
   flutter pub add connectivity_plus flutter_secure_storage
   ```
2. Copie ce dossier dans le projet, puis `flutter gen-l10n` et `flutter run`.

## Validation

1. Fais un relevé court (étape 6), ajoute une anomalie (étape 7) et une mesure radar rattachée (étape 8).
2. Onglet **Synchro** : la file d'envoi liste vidéo, anomalies et photos, radar, trace GPS, avec leur taille. L'anneau montre le pourcentage envoyé.
3. En **mode debug**, appuie sur « Simuler une coupure à 60 % » puis **Synchroniser** : l'envoi s'arrête vers 60 %, le bandeau rouge « Connexion perdue » apparaît, l'élément passe en échec **en gardant son avancement**.
4. Appuie sur **Réessayer** : l'envoi **reprend à 60 %** (pas à 0) et se termine ; tous les éléments passent à « Envoyé » et « Dernière synchro » s'affiche.
5. En **mode avion**, le badge devient « Hors-ligne » et le bouton est désactivé.

## Comment c'est conçu

- `SyncService` rassemble ce qui n'est pas encore envoyé (`collect`), puis envoie élément par élément (`run`). L'avancement (`sentBytes`) est écrit en base à chaque morceau : c'est lui qui permet la reprise.
- `SyncTransport` est une **interface**. `MockTransport` simule le réseau pendant le développement. Pour le vrai serveur, voir `docs/transport_reel.md` (tus pour les vidéos, REST pour le reste) : on change seulement le provider `transportProvider`.
- Les lignes envoyées sont marquées `synced = true` (anomalies, radar, trace, détections) ou `sent` (preuves).
