import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tunrap_agent/core/api/api_client.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/sync/api_sync_transport.dart';
import 'package:tunrap_agent/features/sync/photo_api_repository.dart';
import 'package:tunrap_agent/features/sync/sync_queue_repository.dart';
import 'package:tunrap_agent/features/sync/video_api_repository.dart';

void main() {
  test(
    'sends a mapped anomaly to its server mission and validates results',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      const serverMissionId = 'c7bca9a6-322a-42fd-9ac4-1f91b10ec3f0';
      const anomalyUuid = '1c6b680e-96db-44a7-943b-a21473907301';
      await db
          .into(db.missions)
          .insert(
            MissionsCompanion.insert(
              id: 'local-mission-1',
              serverId: const Value(serverMissionId),
              route: 'RN1',
              label: 'Sfax',
              fromPk: 0,
              toPk: 1000,
              startLat: 34.7,
              startLng: 10.7,
              endLat: 34.8,
              endLng: 10.8,
              totalSegments: 10,
              date: '2026-03-10',
            ),
          );
      final anomalyId = await db
          .into(db.anomalies)
          .insert(
            AnomaliesCompanion.insert(
              missionId: 'local-mission-1',
              clientUuid: const Value(anomalyUuid),
              segmentIndex: 2,
              pk: 240,
              type: 'fishtail',
              side: const Value('right'),
              severity: const Value('high'),
              source: 'manual',
              validatedBy: 'AG-1',
              createdAt: DateTime.utc(2026, 3, 10, 8),
            ),
          );
      final snapshot = SyncSourceSnapshot(
        sources: {
          'anomalies': [anomalyId],
        },
      ).encode();
      final syncItemId = await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-value-preserved',
              missionLocalId: const Value('local-mission-1'),
              kind: 'anomalies',
              totalBytes: 400,
              sourceSnapshotJson: Value(snapshot),
            ),
          );
      final item = await (db.select(
        db.syncItems,
      )..where((row) => row.id.equals(syncItemId))).getSingle();

      Map<String, dynamic>? sentBody;
      final api = ApiClient(
        tokenStore: _TestTokenStore(),
        baseUrl: 'https://api.example.test',
        client: MockClient((request) async {
          expect(request.url.path, '/api/v1/me/missions/$serverMissionId/sync');
          sentBody = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'mission_id': serverMissionId,
              'mission_status': 'in_progress',
              'synced_at': '2026-03-10T08:01:00Z',
              'created_count': 1,
              'updated_count': 0,
              'unchanged_count': 0,
              'rejected_count': 0,
              'items': [
                {
                  'kind': 'anomaly',
                  'id': anomalyUuid,
                  'status': 'created',
                  'error': null,
                  'warnings': [],
                },
              ],
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        }),
      );
      final transport = ApiSyncTransport(
        db,
        api,
        PhotoApiRepository(db, api),
        VideoApiRepository(db, api),
      );
      var progress = 0;

      await transport.send(item, (value) => progress = value);

      final anomaly = (sentBody!['anomalies'] as List).single as Map;
      expect(anomaly['id'], anomalyUuid);
      expect(anomaly['anomaly_type'], 'fishtail_end');
      expect(anomaly['pk_m'], 240);
      expect(anomaly['side'], 'right');
      expect(anomaly['severity'], 'high');
      expect(progress, 400);
    },
  );
}

class _TestTokenStore implements ApiTokenStore {
  @override
  Future<String?> readAccessToken() async => 'test-token';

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
