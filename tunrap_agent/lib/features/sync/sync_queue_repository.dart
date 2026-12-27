import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/db/app_database.dart';

class SyncSourceSnapshot {
  const SyncSourceSnapshot({
    required this.sources,
    this.links = const {},
    this.ownerId,
  });

  final Map<String, List<int>> sources;
  final Map<String, List<SyncSourceLink>> links;
  final String? ownerId;

  String encode() {
    final sortedSources = <String, List<int>>{};
    for (final entry
        in sources.entries.toList()
          ..sort((left, right) => left.key.compareTo(right.key))) {
      final ids = entry.value.toSet().toList()..sort();
      sortedSources[entry.key] = ids;
    }
    final sortedLinks = <String, List<Map<String, int>>>{};
    for (final entry
        in links.entries.toList()
          ..sort((left, right) => left.key.compareTo(right.key))) {
      final values = entry.value.toList()
        ..sort((left, right) {
          final sourceOrder = left.sourceId.compareTo(right.sourceId);
          return sourceOrder != 0
              ? sourceOrder
              : left.relatedId.compareTo(right.relatedId);
        });
      sortedLinks[entry.key] = [
        for (final link in values)
          {'sourceId': link.sourceId, 'relatedId': link.relatedId},
      ];
    }
    return jsonEncode({
      'version': 2,
      'sources': sortedSources,
      if (sortedLinks.isNotEmpty) 'links': sortedLinks,
      if (ownerId != null) 'ownerId': ownerId,
    });
  }

  static SyncSourceSnapshot decode(String value) {
    final decoded = jsonDecode(value);
    if (decoded is! Map<String, dynamic> ||
        (decoded['version'] != 1 && decoded['version'] != 2) ||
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
    final links = <String, List<SyncSourceLink>>{};
    final rawLinks = decoded['links'];
    if (rawLinks != null) {
      if (decoded['version'] != 2 || rawLinks is! Map) {
        throw const FormatException('Invalid sync source links.');
      }
      for (final entry in rawLinks.entries) {
        final rawValues = entry.value;
        if (entry.key is! String || rawValues is! List) {
          throw const FormatException('Invalid sync source links.');
        }
        final values = <SyncSourceLink>[];
        for (final rawValue in rawValues) {
          if (rawValue is! Map ||
              rawValue['sourceId'] is! int ||
              rawValue['relatedId'] is! int ||
              (rawValue['sourceId'] as int) <= 0 ||
              (rawValue['relatedId'] as int) <= 0) {
            throw const FormatException('Invalid sync source links.');
          }
          values.add(
            SyncSourceLink(
              sourceId: rawValue['sourceId'] as int,
              relatedId: rawValue['relatedId'] as int,
            ),
          );
        }
        links[entry.key as String] = values;
      }
    }
    final ownerId = decoded['ownerId'];
    if (ownerId != null && ownerId is! String) {
      throw const FormatException('Invalid sync source snapshot owner.');
    }
    return SyncSourceSnapshot(
      sources: sources,
      links: links,
      ownerId: ownerId as String?,
    );
  }
}

class SyncSourceLink {
  const SyncSourceLink({required this.sourceId, required this.relatedId});

  final int sourceId;
  final int relatedId;

  @override
  bool operator ==(Object other) =>
      other is SyncSourceLink &&
      other.sourceId == sourceId &&
      other.relatedId == relatedId;

  @override
  int get hashCode => Object.hash(sourceId, relatedId);
}

class SyncQueueRepository {
  SyncQueueRepository(this._db);

  final AppDatabase _db;
  // The mutex coordinates repositories sharing this AppDatabase, not other handles.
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
    required int surveyLocalId,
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
              surveyLocalId: Value(surveyLocalId),
              kind: 'video',
              detail: Value(detail),
              filePath: Value(filePath),
              totalBytes: totalBytes,
              sourceSnapshotJson: Value(sourceSnapshotJson),
            ),
          ),
    );
  });

  Future<void> addDependency({
    required int syncItemId,
    required int dependsOnSyncItemId,
  }) {
    if (syncItemId == dependsOnSyncItemId) {
      throw ArgumentError('A sync item cannot depend on itself.');
    }
    return _mutex.protect(() async {
      await _db.transaction(() async {
        await _db
            .into(_db.syncItemDependencies)
            .insert(
              SyncItemDependenciesCompanion.insert(
                syncItemId: syncItemId,
                dependsOnSyncItemId: dependsOnSyncItemId,
              ),
              mode: InsertMode.insertOrIgnore,
            );
      });
    });
  }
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
