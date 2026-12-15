import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:drift/drift.dart';
import '../../core/db/app_database.dart';
import 'sync_transport.dart';

class SyncService {
  SyncService(this._db, this._transport);
  final AppDatabase _db;
  final SyncTransport _transport;

  /// Met à jour la file d'envoi avec ce qui n'est pas encore synchronisé.
  Future<void> collect() async {
    final missions = await _db.select(_db.missions).get();
    for (final m in missions) {
      // Anomalies + photos
      final anos = await (_db.select(_db.anomalies)
            ..where((a) => a.missionId.equals(m.id) & a.synced.equals(false)))
          .get();
      if (anos.isNotEmpty) {
        var bytes = anos.length * 400; // estimation du JSON
        var photos = 0;
        for (final a in anos) {
          for (final path in (jsonDecode(a.photosJson) as List).cast<String>()) {
            final f = File(path);
            if (await f.exists()) {
              bytes += await f.length();
              photos++;
            }
          }
        }
        await _upsert(m.id, 'anomalies', bytes, '${anos.length} anomalies · $photos photos');
      }

      // Mesures radar rattachées
      final speeds = await (_db.select(_db.speedMeasures)
            ..where((s) =>
                s.missionId.equals(m.id) &
                s.attached.equals(true) &
                s.synced.equals(false)))
          .get();
      if (speeds.isNotEmpty) {
        await _upsert(m.id, 'radar', speeds.length * 48, '${speeds.length} véhicules');
      }

      // Trace GPS + détections IA (confirmées et rejetées : sert à améliorer le modèle)
      final gps = await (_db.select(_db.gpsPoints)
            ..where((g) => g.missionId.equals(m.id) & g.synced.equals(false)))
          .get();
      final dets = await (_db.select(_db.detections)
            ..where((d) => d.missionId.equals(m.id) & d.synced.equals(false)))
          .get();
      if (gps.isNotEmpty || dets.isNotEmpty) {
        await _upsert(m.id, 'track', gps.length * 40 + dets.length * 120,
            '${gps.length} points · ${dets.length} détections');
      }
    }

    // Preuves de travaux prêtes à l'envoi (étape 10) : missionId = id de la preuve
    final proofs = await (_db.select(_db.workProofs)
          ..where((w) => w.status.equals('ready')))
        .get();
    for (final w in proofs) {
      var bytes = 2000;
      final path = w.afterPhotoPath;
      if (path != null && await File(path).exists()) {
        bytes += await File(path).length();
      }
      await _upsert(w.id, 'proof', bytes, w.title);
    }
  }

  Future<void> _upsert(String refId, String kind, int bytes, String detail) async {
    final existing = await (_db.select(_db.syncItems)
          ..where((s) =>
              s.missionId.equals(refId) &
              s.kind.equals(kind) &
              s.status.isNotValue('sent')))
        .getSingleOrNull();
    if (existing == null) {
      await _db.into(_db.syncItems).insert(SyncItemsCompanion.insert(
            missionId: refId,
            kind: kind,
            totalBytes: bytes,
            detail: Value(detail),
          ));
    } else {
      // Si le contenu a changé, on repart de zéro pour cet élément.
      await _patch(
        existing.id,
        SyncItemsCompanion(
          totalBytes: Value(bytes),
          detail: Value(detail),
          sentBytes: existing.totalBytes == bytes ? const Value.absent() : const Value(0),
        ),
      );
    }
  }

  Future<void> _patch(int id, SyncItemsCompanion c) =>
      (_db.update(_db.syncItems)..where((s) => s.id.equals(id))).write(c);

  /// Envoie tous les éléments en attente. true si tout est envoyé, false si coupure.
  Future<bool> run() async {
    await collect();
    final items = await (_db.select(_db.syncItems)
          ..where((s) => s.status.isNotValue('sent'))
          ..orderBy([(s) => OrderingTerm.asc(s.id)]))
        .get();

    for (final it in items) {
      await _patch(it.id, const SyncItemsCompanion(status: Value('sending')));
      try {
        await _transport.send(
          it,
          (sent) => unawaited(_patch(it.id, SyncItemsCompanion(sentBytes: Value(sent)))),
        );
        await _patch(
          it.id,
          SyncItemsCompanion(status: const Value('sent'), sentBytes: Value(it.totalBytes)),
        );
        await _markRowsSynced(it);
      } on TransportException {
        // Coupure : on garde sentBytes pour reprendre plus tard.
        await _patch(it.id, const SyncItemsCompanion(status: Value('failed')));
        return false;
      }
    }
    return true;
  }

  Future<void> _markRowsSynced(SyncItem it) async {
    switch (it.kind) {
      case 'anomalies':
        await (_db.update(_db.anomalies)
              ..where((a) => a.missionId.equals(it.missionId) & a.synced.equals(false)))
            .write(const AnomaliesCompanion(synced: Value(true)));
      case 'radar':
        await (_db.update(_db.speedMeasures)
              ..where((s) =>
                  s.missionId.equals(it.missionId) &
                  s.attached.equals(true) &
                  s.synced.equals(false)))
            .write(const SpeedMeasuresCompanion(synced: Value(true)));
      case 'track':
        await (_db.update(_db.gpsPoints)
              ..where((g) => g.missionId.equals(it.missionId) & g.synced.equals(false)))
            .write(const GpsPointsCompanion(synced: Value(true)));
        await (_db.update(_db.detections)
              ..where((d) => d.missionId.equals(it.missionId) & d.synced.equals(false)))
            .write(const DetectionsCompanion(synced: Value(true)));
      case 'proof':
        await (_db.update(_db.workProofs)..where((w) => w.id.equals(it.missionId)))
            .write(const WorkProofsCompanion(status: Value('sent')));
      default:
        break; // 'video' : rien d'autre à marquer
    }
  }
}
