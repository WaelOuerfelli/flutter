import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tunrap_agent/core/api/api_client.dart';
import 'package:tunrap_agent/core/api/field_dtos.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/missions/mission_api_repository.dart';

void main() {
  test('GeoJSON uses longitude then latitude and dates are UTC', () {
    final dto = SurveySyncDto(
      id: '550e8400-e29b-41d4-a716-446655440000',
      startedAt: DateTime.utc(2026, 12, 27, 8),
      gpsTrack: GeoLineStringDto([
        const GeoPointDto(longitude: 10.4, latitude: 33.3),
        const GeoPointDto(longitude: 10.5, latitude: 33.4),
      ]),
    );

    final json = dto.toJson();
    expect(json['started_at'], '2026-12-27T08:00:00.000Z');
    expect((json['gps_track'] as Map<String, Object?>)['coordinates'], [
      [10.4, 33.3],
      [10.5, 33.4],
    ]);
    expect(
      () => GeoLineStringDto(const [
        GeoPointDto(longitude: 10.4, latitude: 33.3),
      ]),
      throwsArgumentError,
    );
  });

  test('MissionSyncResponse parses individual rejected results', () {
    final response = MissionSyncResponseDto.fromJson({
      'mission_id': '550e8400-e29b-41d4-a716-446655440000',
      'mission_status': 'in_progress',
      'synced_at': '2026-12-27T08:00:00Z',
      'created_count': 0,
      'updated_count': 0,
      'unchanged_count': 0,
      'rejected_count': 1,
      'items': [
        {
          'kind': 'anomaly',
          'id': '550e8400-e29b-41d4-a716-446655440001',
          'status': 'rejected',
          'error': {'code': 'location_required', 'message': 'Invalid location'},
          'warnings': [],
        },
      ],
    });

    expect(response.items.single.status, 'rejected');
    expect(response.items.single.error?['code'], 'location_required');
  });

  test(
    'mission refresh stores server UUID separately from local Drift ID',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final calls = <http.Request>[];
      final client = ApiClient(
        tokenStore: _FakeTokenStore(),
        baseUrl: 'https://api.example.test',
        client: MockClient((request) async {
          calls.add(request);
          if (request.url.path == '/api/v1/me/missions') {
            return http.Response(
              jsonEncode({
                'items': [
                  {
                    'id': '550e8400-e29b-41d4-a716-446655440000',
                    'code': 'ONSR-MED-0142',
                    'status': 'planned',
                  },
                ],
                'next_cursor': null,
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({
              'id': '550e8400-e29b-41d4-a716-446655440000',
              'code': 'ONSR-MED-0142',
              'status': 'planned',
              'scheduled_on': '2026-12-27',
              'section': {
                'id': '550e8400-e29b-41d4-a716-446655440002',
                'road_code': 'RN1',
                'road_category': 'national',
                'name': 'Gabès - Médenine',
                'pk_start_m': 452100,
                'pk_end_m': 476700,
              },
              'section_geometry': {
                'type': 'LineString',
                'coordinates': [
                  [10.1, 33.8],
                  [10.5, 33.3],
                ],
              },
              'segments': [{}, {}],
            }),
            200,
          );
        }),
      );
      final repository = MissionApiRepository(db, client);

      expect(await repository.refreshMissions(), 1);
      final mission = await db.select(db.missions).getSingle();
      expect(mission.id, 'server:550e8400-e29b-41d4-a716-446655440000');
      expect(mission.serverId, '550e8400-e29b-41d4-a716-446655440000');
      expect(mission.startLng, 10.1);
      expect(mission.startLat, 33.8);
      expect(mission.endLng, 10.5);
      expect(mission.endLat, 33.3);
      expect(mission.status, 'todo');
      expect(calls.last.url.path, contains(mission.serverId!));
    },
  );
}

class _FakeTokenStore implements ApiTokenStore {
  @override
  Future<String?> readAccessToken() async => null;

  @override
  Future<String?> readRefreshToken() async => null;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {}

  @override
  Future<void> clearTokens() async {}
}
