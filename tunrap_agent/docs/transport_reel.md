# Brancher le vrai serveur (à faire avec le Lot 2)

Ce document n'est **pas compilé** (il est hors de `lib/`). Il décrit ce qu'il faut convenir avec le Lot 2.

## Contrat à valider avec le Lot 2

| Donnée | Méthode | Endpoint (proposition) | Corps |
|---|---|---|---|
| Authentification | POST | `/api/v1/auth/login` | matricule + PIN, renvoie un JWT |
| Vidéo | tus (reprise) | `/files/` | métadonnées : mission, matricule |
| Anomalies | POST | `/api/v1/missions/{id}/anomalies` | JSON (+ photos en multipart) |
| Mesures radar | POST | `/api/v1/missions/{id}/speeds` | JSON |
| Trace GPS + détections | POST | `/api/v1/missions/{id}/track` | JSON |
| Preuve de travaux | POST | `/api/v1/works/{id}/proof` | multipart (photo + checklist) |

## Esquisse de `ApiTransport` (à adapter)

```dart
class ApiTransport implements SyncTransport {
  ApiTransport({required this.baseUrl, required this.tokenProvider});
  final String baseUrl;
  final Future<String> Function() tokenProvider;

  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    final token = await tokenProvider();
    try {
      if (item.kind == 'video') {
        // tus : le client crée l'envoi, mémorise son URL, et en cas de coupure
        // interroge le serveur (HEAD) pour reprendre à l'offset déjà reçu.
        // Package suggéré : tus_client_dart (vérifie dans la doc de la version
        // installée le nom de la classe de stockage persistant des envois).
        // onProgress(octetsEnvoyés) à chaque morceau.
      } else {
        // 1) construire le JSON depuis Drift selon item.kind
        // 2) http.post(...) avec l'en-tête Authorization: Bearer <token>
        // 3) onProgress(item.totalBytes) à la fin
      }
    } on SocketException {
      throw const TransportException('Réseau indisponible');
    } on http.ClientException {
      throw const TransportException('Réseau indisponible');
    }
  }
}
```

Puis dans `sync_providers.dart` : `transportProvider` renvoie `ApiTransport(...)` au lieu de `MockTransport()`.

## À retenir
- Toute erreur réseau doit être convertie en `TransportException` : c'est elle qui déclenche l'état « échec, reprise possible ».
- Le serveur doit être **idempotent** : renvoyer deux fois la même anomalie (ex. coupure juste avant l'accusé) ne doit pas créer de doublon.
