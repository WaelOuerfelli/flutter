import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_providers.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';

class MissionApiRepository {
  MissionApiRepository(this._db, this._api);

  final AppDatabase _db;
  final ApiClient _api;

  Future<int> refreshMissions() async {
    var cursor = '';
    var refreshed = 0;
    do {
      final page = ApiClient.objectMap(
        await _api.getJson(
          '/api/v1/me/missions',
          queryParameters: {
            'limit': '50',
            if (cursor.isNotEmpty) 'cursor': cursor,
          },
        ),
        'mission page',
      );
      final items = page['items'];
      if (items is! List) {
        throw const FormatException('Mission page has no items array.');
      }
      for (final item in items) {
        final summary = ApiClient.objectMap(item, 'mission summary');
        final serverId = ApiClient.requiredString(summary, 'id');
        final detail = ApiClient.objectMap(
          await _api.getJson('/api/v1/me/missions/$serverId'),
          'mission detail',
        );
        await _upsertMission(detail);
        refreshed++;
      }
      final nextCursor = page['next_cursor'];
      if (nextCursor != null && nextCursor is! String) {
        throw const FormatException('Invalid mission page cursor.');
      }
      cursor = nextCursor as String? ?? '';
    } while (cursor.isNotEmpty);
    return refreshed;
  }

  Future<void> startMission(
    String localMissionId, {
    required DateTime startedAt,
  }) async {
    final mission = await _getMission(localMissionId);
    final serverId = _requiredServerId(mission);
    final response = ApiClient.objectMap(
      await _api.postJson(
        '/api/v1/me/missions/$serverId/start',
        body: {'started_at': startedAt.toUtc().toIso8601String()},
      ),
      'mission start response',
    );
    await _writeServerStatus(localMissionId, response);
  }

  Future<void> completeMission(
    String localMissionId, {
    required DateTime completedAt,
  }) async {
    final mission = await _getMission(localMissionId);
    final serverId = _requiredServerId(mission);
    final response = ApiClient.objectMap(
      await _api.postJson(
        '/api/v1/me/missions/$serverId/complete',
        body: {'completed_at': completedAt.toUtc().toIso8601String()},
      ),
      'mission complete response',
    );
    await _writeServerStatus(localMissionId, response);
  }

  Future<void> _upsertMission(Map<String, dynamic> detail) async {
    final id = ApiClient.requiredString(detail, 'id');
    final section = ApiClient.objectMap(detail['section'], 'mission section');
    final geometry = ApiClient.objectMap(
      detail['section_geometry'],
      'mission section geometry',
    );
    final coordinates = geometry['coordinates'];
    if (coordinates is! List || coordinates.length < 2) {
      throw const FormatException(
        'Mission geometry needs at least two points.',
      );
    }
    final start = _coordinate(coordinates.first);
    final end = _coordinate(coordinates.last);
    final segments = detail['segments'];
    if (segments is! List) {
      throw const FormatException('Mission detail has no segments array.');
    }
    final scheduledOn = ApiClient.requiredString(detail, 'scheduled_on');
    final serverStatus = ApiClient.requiredString(detail, 'status');
    final route = ApiClient.requiredString(section, 'road_code');
    final label =
        section['name'] is String && (section['name'] as String).isNotEmpty
        ? section['name'] as String
        : ApiClient.requiredString(detail, 'code');

    await _db.transaction(() async {
      final existing = await (_db.select(
        _db.missions,
      )..where((row) => row.serverId.equals(id))).getSingleOrNull();
      final localId = existing?.id ?? 'server:$id';
      final companion = MissionsCompanion(
        id: existing == null ? Value(localId) : const Value.absent(),
        serverId: Value(id),
        route: Value(route),
        label: Value(label),
        fromPk: Value(_requiredInt(section, 'pk_start_m')),
        toPk: Value(_requiredInt(section, 'pk_end_m')),
        startLat: Value(start.$2),
        startLng: Value(start.$1),
        endLat: Value(end.$2),
        endLng: Value(end.$1),
        totalSegments: Value(segments.length),
        status: Value(_localStatus(serverStatus)),
        offlineReady: const Value(false),
        date: Value(scheduledOn),
      );
      if (existing == null) {
        await _db.into(_db.missions).insert(companion);
      } else {
        await (_db.update(
          _db.missions,
        )..where((row) => row.id.equals(localId))).write(companion);
      }
    });
  }

  Future<void> _writeServerStatus(
    String localMissionId,
    Map<String, dynamic> response,
  ) async {
    final status = ApiClient.requiredString(response, 'status');
    await (_db.update(_db.missions)
          ..where((row) => row.id.equals(localMissionId)))
        .write(MissionsCompanion(status: Value(_localStatus(status))));
  }

  Future<Mission> _getMission(String localId) async {
    final mission = await (_db.select(
      _db.missions,
    )..where((row) => row.id.equals(localId))).getSingleOrNull();
    if (mission == null) throw StateError('Mission $localId was not found.');
    return mission;
  }

  String _requiredServerId(Mission mission) {
    final id = mission.serverId;
    if (id == null || id.isEmpty) {
      throw StateError('Mission ${mission.id} has no server UUID.');
    }
    return id;
  }

  String _localStatus(String serverStatus) => switch (serverStatus) {
    'planned' => 'todo',
    'in_progress' => 'inProgress',
    'completed' || 'synced' || 'cancelled' => 'done',
    'draft' => 'todo',
    _ => throw FormatException('Unsupported mission status "$serverStatus".'),
  };

  (double, double) _coordinate(Object? value) {
    if (value is! List ||
        value.length < 2 ||
        value[0] is! num ||
        value[1] is! num) {
      throw const FormatException('Invalid GeoJSON coordinate.');
    }
    return ((value[0] as num).toDouble(), (value[1] as num).toDouble());
  }

  int _requiredInt(Map<String, dynamic> map, String key) {
    final value = map[key];
    if (value is int) return value;
    throw FormatException('Missing or invalid "$key".');
  }
}

final missionApiRepositoryProvider = Provider<MissionApiRepository>(
  (ref) => MissionApiRepository(
    ref.watch(databaseProvider),
    ref.watch(apiClientProvider),
  ),
);
