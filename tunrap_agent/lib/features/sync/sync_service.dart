import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../core/db/app_database.dart';
import 'sync_queue_repository.dart';
import 'sync_transport.dart';

class SyncService {
  SyncService(this._db, this._transport);

  final AppDatabase _db;
  final SyncTransport _transport;
  static final _mutexes = Expando<_SyncMutex>('sync service mutex');

  _SyncMutex get _mutex => _mutexes[_db] ??= _SyncMutex();

  Future<void> collect() => _mutex.protect(_collect);

  Future<void> _collect() async {
    final queue = SyncQueueRepository(_db);
    final missions = await _db.select(_db.missions).get();
    for (final mission in missions) {
      final anomalies =
          await (_db.select(_db.anomalies)..where(
                (row) =>
                    row.missionId.equals(mission.id) & row.synced.equals(false),
              ))
              .get();
      SyncItem? anomalyItem;
      if (anomalies.isNotEmpty) {
        final anomalyIds = anomalies.map((row) => row.id).toList();
        final photoLinks = await (_db.select(
          _db.anomalyPhotos,
        )..where((link) => link.anomalyId.isIn(anomalyIds))).get();
        var bytes = anomalies.length * 400;
        var photos = 0;
        for (final anomaly in anomalies) {
          for (final path
              in (jsonDecode(anomaly.photosJson) as List).cast<String>()) {
            final file = File(path);
            if (await file.exists()) {
              bytes += await file.length();
              photos++;
            }
          }
        }
        anomalyItem = await queue.upsertAggregate(
          missionId: mission.id,
          missionLocalId: mission.id,
          kind: 'anomalies',
          totalBytes: bytes,
          detail: '${anomalies.length} anomalies · $photos photos',
          sourceSnapshotJson: SyncSourceSnapshot(
            sources: {
              'anomalies': anomalyIds,
              'anomalyPhotos': photoLinks.map((link) => link.photoId).toList(),
            },
            links: {
              'anomalyPhotos': photoLinks
                  .map(
                    (link) => SyncSourceLink(
                      sourceId: link.anomalyId,
                      relatedId: link.photoId,
                    ),
                  )
                  .toList(),
            },
          ).encode(),
        );
      }

      final speeds =
          await (_db.select(_db.speedMeasures)..where(
                (row) =>
                    row.missionId.equals(mission.id) &
                    row.attached.equals(true) &
                    row.synced.equals(false),
              ))
              .get();
      if (speeds.isNotEmpty) {
        await queue.upsertAggregate(
          missionId: mission.id,
          missionLocalId: mission.id,
          kind: 'radar',
          totalBytes: speeds.length * 48,
          detail: '${speeds.length} véhicules',
          sourceSnapshotJson: SyncSourceSnapshot(
            sources: {
              'speedMeasures': speeds.map((row) => row.id).toList(),
              'speedPoints': speeds
                  .map((row) => row.speedPointId)
                  .whereType<int>()
                  .toList(),
            },
          ).encode(),
        );
      }

      final pendingGpsPoints =
          await (_db.select(_db.gpsPoints)..where(
                (row) =>
                    row.missionId.equals(mission.id) & row.synced.equals(false),
              ))
              .get();
      final gpsCountsBySurvey = <int, int>{};
      for (final point in pendingGpsPoints) {
        final surveyId = point.surveyId;
        if (surveyId != null) {
          gpsCountsBySurvey.update(
            surveyId,
            (count) => count + 1,
            ifAbsent: () => 1,
          );
        }
      }
      final gpsPoints = pendingGpsPoints
          .where(
            (point) =>
                point.surveyId != null &&
                gpsCountsBySurvey[point.surveyId]! >= 2,
          )
          .toList(growable: false);
      final gpsSurveyIds = gpsPoints
          .map((row) => row.surveyId)
          .whereType<int>()
          .toSet()
          .toList();
      final surveys =
          await (_db.select(_db.surveys)..where(
                (row) =>
                    row.missionId.equals(mission.id) &
                    (row.syncStatus.isNotValue('sent') |
                        row.id.isIn(gpsSurveyIds)),
              ))
              .get();
      final detections =
          await (_db.select(_db.detections)..where(
                (row) =>
                    row.missionId.equals(mission.id) & row.synced.equals(false),
              ))
              .get();
      if (gpsPoints.isNotEmpty || detections.isNotEmpty || surveys.isNotEmpty) {
        final trackItem = await queue.upsertAggregate(
          missionId: mission.id,
          missionLocalId: mission.id,
          kind: 'track',
          totalBytes: gpsPoints.length * 40 + detections.length * 120,
          detail:
              '${gpsPoints.length} points · ${detections.length} détections',
          sourceSnapshotJson: SyncSourceSnapshot(
            sources: {
              'gpsPoints': gpsPoints.map((row) => row.id).toList(),
              'detections': detections.map((row) => row.id).toList(),
              'surveys': surveys.map((row) => row.id).toList(),
            },
          ).encode(),
        );
        if (surveys.isNotEmpty) {
          final surveyIds = surveys.map((row) => row.id).toList();
          final videos =
              await (_db.select(_db.syncItems)..where(
                    (item) =>
                        item.kind.equals('video') &
                        item.surveyLocalId.isIn(surveyIds) &
                        item.status.isNotValue('sent'),
                  ))
                  .get();
          for (final video in videos) {
            await queue.addDependency(
              syncItemId: video.id,
              dependsOnSyncItemId: trackItem.id,
            );
          }
          if (anomalyItem != null) {
            final linkedAnomalies =
                await (_db.select(_db.anomalies)..where(
                      (row) =>
                          row.id.isIn(anomalies.map((row) => row.id)) &
                          row.missionId.equals(mission.id) &
                          row.surveyId.isIn(surveyIds),
                    ))
                    .get();
            if (linkedAnomalies.isNotEmpty) {
              await queue.addDependency(
                syncItemId: anomalyItem.id,
                dependsOnSyncItemId: trackItem.id,
              );
            }
          }
        }
      }
    }

    final proofs = await (_db.select(
      _db.workProofs,
    )..where((row) => row.status.equals('ready'))).get();
    for (final proof in proofs) {
      final proofPhotos = await (_db.select(
        _db.proofPhotos,
      )..where((link) => link.workProofId.equals(proof.id))).get();
      var bytes = 2000;
      final path = proof.afterPhotoPath;
      if (path != null && await File(path).exists()) {
        bytes += await File(path).length();
      }
      await queue.upsertAggregate(
        missionId: proof.id,
        workProofLocalId: proof.id,
        kind: 'proof',
        totalBytes: bytes,
        detail: proof.title,
        sourceSnapshotJson: SyncSourceSnapshot(
          sources: {
            'proofPhotos': proofPhotos.map((link) => link.photoId).toList(),
          },
          ownerId: proof.id,
        ).encode(),
      );
    }
  }

  Future<bool> run() => _mutex.protect(() async {
    await _collect();
    final snapshot = await _readQueueSnapshot();
    final plan = _plan(snapshot);
    var succeeded = true;
    final completed = snapshot.items
        .where((item) => item.status == 'sent')
        .map((item) => item.id)
        .toSet();

    for (final entry in plan.blocked.entries) {
      await _markBlocked(entry.key, entry.value);
      succeeded = false;
    }

    for (final item in plan.ordered) {
      final requiredIds = plan.prerequisites[item.id] ?? const <int>{};
      final unsatisfied = requiredIds.where((id) => !completed.contains(id));
      if (unsatisfied.isNotEmpty) {
        await _markBlocked(
          item.id,
          'Prerequisite sync item ${unsatisfied.first} is not sent.',
        );
        succeeded = false;
        continue;
      }

      final nextAttemptAt = item.nextAttemptAt;
      if (nextAttemptAt != null && nextAttemptAt.isAfter(DateTime.now())) {
        succeeded = false;
        continue;
      }

      if (await _sendOne(item)) {
        completed.add(item.id);
      } else {
        succeeded = false;
      }
    }

    await _collect();
    final remaining = await (_db.select(
      _db.syncItems,
    )..where((item) => item.status.isNotValue('sent'))).get();
    return succeeded && remaining.isEmpty;
  });

  Future<_QueueSnapshot> _readQueueSnapshot() => _db.transaction(() async {
    return _QueueSnapshot(
      items: await _db.select(_db.syncItems).get(),
      dependencies: await _db.select(_db.syncItemDependencies).get(),
    );
  });

  _ExecutionPlan _plan(_QueueSnapshot snapshot) {
    final allById = {for (final item in snapshot.items) item.id: item};
    final activeItems = snapshot.items
        .where((item) => item.status != 'sent')
        .toList(growable: false);
    final activeIds = activeItems.map((item) => item.id).toSet();
    final prerequisites = <int, Set<int>>{
      for (final id in activeIds) id: <int>{},
    };
    final blocked = <int, String>{};

    for (final item in activeItems) {
      final rawSnapshot = item.sourceSnapshotJson;
      if (rawSnapshot != null) {
        try {
          SyncSourceSnapshot.decode(rawSnapshot);
        } on FormatException catch (error) {
          blocked[item.id] = error.message;
        }
      }
    }

    for (final dependency in snapshot.dependencies) {
      final dependent = allById[dependency.syncItemId];
      if (dependent == null || dependent.status == 'sent') continue;
      final prerequisite = allById[dependency.dependsOnSyncItemId];
      if (prerequisite == null) {
        blocked.putIfAbsent(
          dependent.id,
          () => 'A prerequisite sync item is missing.',
        );
      } else if (prerequisite.status != 'sent') {
        prerequisites[dependent.id]!.add(prerequisite.id);
      }
    }

    void propagateBlockedDependencies() {
      var changed = true;
      while (changed) {
        changed = false;
        for (final item in activeItems) {
          if (blocked.containsKey(item.id)) continue;
          final blockedPrerequisite = prerequisites[item.id]!.firstWhere(
            blocked.containsKey,
            orElse: () => -1,
          );
          if (blockedPrerequisite != -1) {
            blocked[item.id] =
                'Prerequisite sync item $blockedPrerequisite is invalid or blocked.';
            changed = true;
          }
        }
      }
    }

    propagateBlockedDependencies();
    final remaining = activeIds.difference(blocked.keys.toSet());
    final indegree = <int, int>{
      for (final id in remaining)
        id: prerequisites[id]!.where(remaining.contains).length,
    };
    final dependents = <int, Set<int>>{};
    for (final id in remaining) {
      for (final prerequisiteId in prerequisites[id]!) {
        if (remaining.contains(prerequisiteId)) {
          dependents.putIfAbsent(prerequisiteId, () => <int>{}).add(id);
        }
      }
    }

    final ready = SplayTreeSet<int>.from(
      indegree.entries
          .where((entry) => entry.value == 0)
          .map((entry) => entry.key),
    );
    final orderedIds = <int>[];
    while (ready.isNotEmpty) {
      final id = ready.first;
      ready.remove(id);
      orderedIds.add(id);
      for (final dependentId in dependents[id] ?? const <int>{}) {
        indegree[dependentId] = indegree[dependentId]! - 1;
        if (indegree[dependentId] == 0) ready.add(dependentId);
      }
    }

    final cyclicOrDependent = remaining.difference(orderedIds.toSet());
    for (final id in cyclicOrDependent) {
      blocked[id] = 'Dependency cycle detected or prerequisite is cyclic.';
    }
    return _ExecutionPlan(
      ordered: orderedIds.map((id) => allById[id]!).toList(growable: false),
      prerequisites: prerequisites,
      blocked: blocked,
    );
  }

  Future<bool> _sendOne(SyncItem item) async {
    final attemptedAt = DateTime.now();
    await _patch(
      item.id,
      SyncItemsCompanion(
        status: const Value('sending'),
        attemptCount: Value(item.attemptCount + 1),
        lastAttemptAt: Value(attemptedAt),
        lastError: const Value(null),
        nextAttemptAt: const Value(null),
      ),
    );

    var progressWrites = Future<void>.value();
    try {
      await _transport.send(item, (sent) {
        final sentBytes = sent.clamp(0, item.totalBytes).toInt();
        progressWrites = progressWrites.then(
          (_) =>
              _patch(item.id, SyncItemsCompanion(sentBytes: Value(sentBytes))),
        );
      });
      await progressWrites;
      await _markSent(item);
      return true;
    } catch (error, stackTrace) {
      try {
        await progressWrites;
      } catch (progressError, progressStackTrace) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: progressError,
            stack: progressStackTrace,
            library: 'sync service',
            context: ErrorDescription(
              'while persisting progress for sync item ${item.id}',
            ),
          ),
        );
      }
      try {
        await _markFailed(item.id, error, attemptedAt);
      } catch (persistError, persistStackTrace) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: persistError,
            stack: persistStackTrace,
            library: 'sync service',
            context: ErrorDescription(
              'while persisting the failed state for sync item ${item.id}',
            ),
          ),
        );
      }
      if (error is! TransportException) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'sync service',
            context: ErrorDescription('while processing sync item ${item.id}'),
          ),
        );
      }
      return false;
    }
  }

  Future<void> _markSent(SyncItem item) async {
    await _db.transaction(() async {
      final rawSnapshot = item.sourceSnapshotJson;
      final sourceSnapshot = rawSnapshot == null
          ? null
          : SyncSourceSnapshot.decode(rawSnapshot);
      final missionLocalId = item.missionLocalId;

      switch (item.kind) {
        case 'anomalies':
          final ids = sourceSnapshot?.sources['anomalies'] ?? const <int>[];
          if (missionLocalId != null && ids.isNotEmpty) {
            await (_db.update(_db.anomalies)..where(
                  (row) =>
                      row.id.isIn(ids) &
                      row.missionId.equals(missionLocalId) &
                      row.synced.equals(false),
                ))
                .write(const AnomaliesCompanion(synced: Value(true)));
          }
          break;
        case 'radar':
          final ids = sourceSnapshot?.sources['speedMeasures'] ?? const <int>[];
          if (missionLocalId != null && ids.isNotEmpty) {
            await (_db.update(_db.speedMeasures)..where(
                  (row) =>
                      row.id.isIn(ids) &
                      row.missionId.equals(missionLocalId) &
                      row.attached.equals(true) &
                      row.synced.equals(false),
                ))
                .write(const SpeedMeasuresCompanion(synced: Value(true)));
          }
          final speedPointIds =
              sourceSnapshot?.sources['speedPoints'] ?? const <int>[];
          if (missionLocalId != null) {
            for (final speedPointId in speedPointIds) {
              final measures = await (_db.select(
                _db.speedMeasures,
              )..where((row) => row.speedPointId.equals(speedPointId))).get();
              final fullySynced =
                  measures.isNotEmpty &&
                  measures.every(
                    (measure) =>
                        measure.missionId == missionLocalId &&
                        measure.attached &&
                        measure.synced,
                  );
              await (_db.update(_db.speedPoints)..where(
                    (point) =>
                        point.id.equals(speedPointId) &
                        point.missionId.equals(missionLocalId),
                  ))
                  .write(
                    SpeedPointsCompanion(
                      syncStatus: Value(fullySynced ? 'sent' : 'pending'),
                    ),
                  );
            }
          }
          break;
        case 'track':
          final gpsIds = sourceSnapshot?.sources['gpsPoints'] ?? const <int>[];
          final detectionIds =
              sourceSnapshot?.sources['detections'] ?? const <int>[];
          final surveyIds = sourceSnapshot?.sources['surveys'] ?? const <int>[];
          if (missionLocalId != null && gpsIds.isNotEmpty) {
            await (_db.update(_db.gpsPoints)..where(
                  (row) =>
                      row.id.isIn(gpsIds) &
                      row.missionId.equals(missionLocalId) &
                      row.synced.equals(false),
                ))
                .write(const GpsPointsCompanion(synced: Value(true)));
          }
          if (missionLocalId != null && detectionIds.isNotEmpty) {
            await (_db.update(_db.detections)..where(
                  (row) =>
                      row.id.isIn(detectionIds) &
                      row.missionId.equals(missionLocalId) &
                      row.synced.equals(false),
                ))
                .write(const DetectionsCompanion(synced: Value(true)));
          }
          if (missionLocalId != null && surveyIds.isNotEmpty) {
            await (_db.update(_db.surveys)..where(
                  (row) =>
                      row.id.isIn(surveyIds) &
                      row.missionId.equals(missionLocalId) &
                      row.syncStatus.isNotValue('sent'),
                ))
                .write(const SurveysCompanion(syncStatus: Value('sent')));
          }
          break;
        case 'proof':
          final proofId = item.workProofLocalId ?? sourceSnapshot?.ownerId;
          if (proofId != null) {
            await (_db.update(_db.workProofs)..where(
                  (row) => row.id.equals(proofId) & row.status.equals('ready'),
                ))
                .write(const WorkProofsCompanion(status: Value('sent')));
          }
          break;
        case 'video':
          break;
      }

      final updated =
          await (_db.update(_db.syncItems)..where(
                (row) => row.id.equals(item.id) & row.status.equals('sending'),
              ))
              .write(
                SyncItemsCompanion(
                  status: const Value('sent'),
                  sentBytes: Value(item.totalBytes),
                  lastError: const Value(null),
                  nextAttemptAt: const Value(null),
                ),
              );
      if (updated != 1) {
        throw StateError('Sync item ${item.id} changed during processing.');
      }
    });

    if (item.kind == 'video' && item.filePath != null) {
      try {
        final file = File(item.filePath!);
        if (await file.exists()) await file.delete();
      } catch (error, stackTrace) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'sync service',
            context: ErrorDescription(
              'while removing the confirmed local video for sync item ${item.id}',
            ),
          ),
        );
      }
    }
  }

  Future<void> _markFailed(int id, Object error, DateTime attemptedAt) =>
      _patch(
        id,
        SyncItemsCompanion(
          status: const Value('failed'),
          lastError: Value(error.toString()),
          nextAttemptAt: Value(attemptedAt),
        ),
      );

  Future<void> _markBlocked(int id, String reason) => _patch(
    id,
    SyncItemsCompanion(
      status: const Value('failed'),
      lastError: Value(reason),
      nextAttemptAt: const Value(null),
    ),
  );

  Future<void> _patch(int id, SyncItemsCompanion companion) => (_db.update(
    _db.syncItems,
  )..where((item) => item.id.equals(id))).write(companion);
}

class _QueueSnapshot {
  const _QueueSnapshot({required this.items, required this.dependencies});

  final List<SyncItem> items;
  final List<SyncItemDependency> dependencies;
}

class _ExecutionPlan {
  const _ExecutionPlan({
    required this.ordered,
    required this.prerequisites,
    required this.blocked,
  });

  final List<SyncItem> ordered;
  final Map<int, Set<int>> prerequisites;
  final Map<int, String> blocked;
}

class _SyncMutex {
  Future<void> _tail = Future<void>.value();

  Future<T> protect<T>(Future<T> Function() action) {
    final result = Completer<T>();
    final release = Completer<void>();
    final previous = _tail;
    _tail = release.future;

    () async {
      await previous;
      try {
        result.complete(await action());
      } catch (error, stackTrace) {
        result.completeError(error, stackTrace);
      } finally {
        release.complete();
      }
    }();
    return result.future;
  }
}
