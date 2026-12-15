# Étape 4 – A2 Missions du jour + bascule FR/AR – BF02

**Objectif** : afficher les missions de l'agent avec leur avancement (lues depuis Drift, en direct), les statistiques du jour, le bouton de bascule de langue et l'accès à la préparation (A3).

## À faire

1. Dépendances (déjà ajoutées normalement) : `flutter pub add intl:any`.
2. Copie ce dossier dans le projet (il remplace `main.dart`, `app_router.dart`, les `.arb`).
3. `flutter gen-l10n` puis `flutter run`.

## Validation

- Connecté, tu vois : en-tête avec matricule, date du jour (en français ou arabe), anneau de progression, 3 statistiques (km relevés, anomalies, missions) et 3 cartes de mission avec statut coloré.
- Le bouton `عربي / Français` change la langue **sans redémarrer** ; en arabe, la mise en page passe en RTL et la police devient Noto Kufi Arabic.
- Le bouton en bas « Démarrer le relevé · RN1 » ouvre un écran provisoire « A3 Préparation (étape 5) ». Toucher une carte fait pareil.
- Les chiffres sont **réactifs** : ils changeront tout seuls quand les étapes suivantes écriront en base.

## Notes

- `missionByIdProvider` et `anomaliesCountProvider` sont réutilisés aux étapes 5 à 9.
- Les couleurs des badges de route sont une simple convention d'affichage (maquette).
