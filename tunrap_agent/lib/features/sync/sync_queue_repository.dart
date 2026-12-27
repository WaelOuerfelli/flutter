import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/db/app_database.dart';

class SyncSourceSnapshot {
  const SyncSourceSnapshot({required this.sources, this.ownerId});

  final Map<String, List<int>> sources;
  final String? ownerId;

  String encode() {
    final sortedSources = <String, List<int>>{};
    for (final entry
        in sources.entries.toList()
          ..sort((left, right) => left.key.compareTo(right.key))) {
      final ids = entry.value.toSet().toList()..sort();
      sortedSources[entry.key] = ids;
    }
    return jsonEncode({
      'version': 1,
      'sources': sortedSources,
      if (ownerId != null) 'ownerId': ownerId,
    });
  }

  static SyncSourceSnapshot decode(String value) {
    final decoded = jsonDecode(value);
    if (decoded is! Map<String, dynamic> ||
        decoded['version'] != 1 ||
        decoded['sources'] is! Map) {
      throw const FormatException('Invalid sync source snapshot.');
    }

    final sources = <String, List<int>>{};
    for (final entry in (decoded['sources'] as Map).entries) {
      final rawIds = entry.value;
      if (entry.key is! String ||
          rawIds is! List ||
          rawIds.any((id) => id is! int || id <= 0)) {
        throw const FormatException('Invalid sync source snapshot.');
      }
      sources[entry.key as String] = rawIds.cast<int>();
    }
    final ownerId = decoded['ownerId'];
    if (ownerId != null && ownerId is! String) {
      throw const FormatException('Invalid sync source snapshot owner.');
    }
    return SyncSourceSnapshot(sources: sources, ownerId: ownerId as String?);
  }
}

class SyncQueueRepository {
  SyncQueueRepository(this._db);

  final AppDatabase _db;
  static final _mutexes = Expando<_QueueMutex>('sync queue repository');

  _QueueMutex get _mutex => _mutexes[_db] ??= _QueueMutex();

  Future<SyncItem> upsertAggregate({
    required String missionId,
    required String kind,
    required int totalBytes,
    required String detail,
    required String sourceSnapshotJson,
    String? missionLocalId,
    String? workProofLocalId,
  }) {
    if ((missionLocalId == null) == (workProofLocalId == null)) {
      throw ArgumentError(
        'An aggregate item must have exactly one local owner.',
      );
    }

    return _mutex.protect(() async {
      return _db.transaction(() async {
        final existingItems =
            await (_db.select(_db.syncItems)
                  ..where(
                    (item) =>
                        item.missionId.equals(missionId) &
                        item.kind.equals(kind) &
                        item.status.isNotValue('sent'),
                  )
                  ..orderBy([(item) => OrderingTerm.asc(item.id)]))
                .get();
        if (existingItems.isEmpty) {
          final id = await _db
              .into(_db.syncItems)
              .insert(
                SyncItemsCompanion.insert(
                  missionId: missionId,
                  missionLocalId: Value(missionLocalId),
                  workProofLocalId: Value(workProofLocalId),
                  kind: kind,
                  detail: Value(detail),
                  totalBytes: totalBytes,
                  sourceSnapshotJson: Value(sourceSnapshotJson),
                ),
              );
          return (_db.select(
            _db.syncItems,
          )..where((item) => item.id.equals(id))).getSingle();
        }

        final existing = existingItems.first;
        if ((missionLocalId != null && existing.workProofLocalId != null) ||
            (workProofLocalId != null && existing.missionLocalId != null)) {
          throw StateError('Sync item has a different local owner type.');
        }
        if (existing.missionLocalId != null &&
            missionLocalId != null &&
            existing.missionLocalId != missionLocalId) {
          throw StateError('Sync item mission owner does not match.');
        }
        if (existing.workProofLocalId != null &&
            workProofLocalId != null &&
            existing.workProofLocalId != workProofLocalId) {
          throw StateError('Sync item proof owner does not match.');
        }
        final batchChanged =
            existing.sourceSnapshotJson != sourceSnapshotJson ||
            existing.totalBytes != totalBytes;
        await (_db.update(
          _db.syncItems,
        )..where((item) => item.id.equals(existing.id))).write(
          SyncItemsCompanion(
            missionLocalId: existing.missionLocalId == null
                ? Value(missionLocalId)
                : const Value.absent(),
            workProofLocalId: existing.workProofLocalId == null
                ? Value(workProofLocalId)
                : const Value.absent(),
            detail: Value(detail),
            totalBytes: Value(totalBytes),
            sourceSnapshotJson: Value(sourceSnapshotJson),
            status: batchChanged && existing.status == 'sending'
                ? const Value('pending')
                : const Value.absent(),
            sentBytes: batchChanged ? const Value(0) : const Value.absent(),
            lastError: batchChanged ? const Value(null) : const Value.absent(),
            lastAttemptAt: const Value.absent(),
            nextAttemptAt: batchChanged
                ? const Value(null)
                : const Value.absent(),
          ),
        );
        return (_db.select(
          _db.syncItems,
        )..where((item) => item.id.equals(existing.id))).getSingle();
      });
    });
  }

  Future<int> enqueueVideo({
    required String missionId,
    required String missionLocalId,
    required int totalBytes,
    required String detail,
    required String filePath,
    required String sourceSnapshotJson,
  }) => _mutex.protect(() {
    return _db.transaction(
      () => _db
          .into(_db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: missionId,
              missionLocalId: Value(missionLocalId),
              kind: 'video',
              detail: Value(detail),
              filePath: Value(filePath),
              totalBytes: totalBytes,
              sourceSnapshotJson: Value(sourceSnapshotJson),
            ),
          ),
    );
  });
}

class _QueueMutex {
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
