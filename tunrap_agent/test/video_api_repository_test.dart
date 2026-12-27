import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tusc/tusc.dart';
import 'package:tunrap_agent/core/api/api_client.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/sync/sync_queue_repository.dart';
import 'package:tunrap_agent/features/sync/video_api_repository.dart';

void main() {
  test('authorizes and uploads a video with tus metadata, then confirms receipt', () async {
    final directory = await Directory.systemTemp.createTemp('video-api-test-');
    addTearDown(() => directory.delete(recursive: true));
    final path = '${directory.path}\\capture.mp4';
    await File(path).writeAsBytes([1, 2, 3, 4]);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await db
        .into(db.missions)
        .insert(
          MissionsCompanion.insert(
            id: 'mission-1',
            route: 'RN1',
            label: 'Sfax',
            fromPk: 0,
            toPk: 100,
            startLat: 33,
            startLng: 10,
            endLat: 34,
            endLng: 11,
            totalSegments: 1,
            date: '2026-03-10',
          ),
        );
    final surveyLocalId = await db
        .into(db.surveys)
        .insert(
          SurveysCompanion.insert(
            clientUuid: const Value('c7bca9a6-322a-42fd-9ac4-1f91b10ec3f0'),
            missionId: 'mission-1',
            startedAt: DateTime.utc(2026, 3, 10, 8),
            syncStatus: const Value('sent'),
          ),
        );
    final itemId = await db
        .into(db.syncItems)
        .insert(
          SyncItemsCompanion.insert(
            missionId: 'mission-1',
            missionLocalId: const Value('mission-1'),
            surveyLocalId: Value(surveyLocalId),
            kind: 'video',
            filePath: Value(path),
            totalBytes: 4,
            sourceSnapshotJson: Value(
              SyncSourceSnapshot(
                sources: {
                  'surveys': [surveyLocalId],
                },
              ).encode(),
            ),
          ),
        );
    final item = (await (db.select(
      db.syncItems,
    )..where((row) => row.id.equals(itemId))).getSingle());
    var authorizationCalls = 0;
    final api = ApiClient(
      tokenStore: _TestTokenStore(),
      baseUrl: 'https://api.example.test',
      client: MockClient((request) async {
        expect(
          request.url.path,
          '/api/v1/me/surveys/c7bca9a6-322a-42fd-9ac4-1f91b10ec3f0/video-upload',
        );
        authorizationCalls++;
        if (authorizationCalls == 1) {
          expect(jsonDecode(request.body), {
            'size_bytes': 4,
            'content_type': 'video/mp4',
            'filename': 'capture.mp4',
          });
          return http.Response(
            jsonEncode({
              'survey_id': 'c7bca9a6-322a-42fd-9ac4-1f91b10ec3f0',
              'upload_url': 'https://tus.example.test/files',
              'upload_metadata': {
                'survey_id': 'c7bca9a6-322a-42fd-9ac4-1f91b10ec3f0',
                'filename': 'capture.mp4',
                'filetype': 'video/mp4',
                'upload_token': 'short-lived-token',
              },
              'max_size_bytes': 1000,
              'expires_at': '2026-03-10T09:00:00Z',
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        return http.Response(
          '{"code":"video_already_uploaded","message":"Uploaded","details":{}}',
          409,
          headers: {'content-type': 'application/json'},
        );
      }),
    );
    final tusClient = MockClient((request) async {
      expect(request.headers['tus-resumable'], '1.0.0');
      if (request.method == 'POST') {
        final metadata = request.headers['upload-metadata']!;
        expect(metadata, contains('survey_id '));
        expect(metadata, contains('filename '));
        expect(metadata, contains('filetype '));
        expect(metadata, contains('upload_token '));
        expect(request.headers['upload-length'], '4');
        return http.Response(
          '',
          201,
          headers: {'location': 'https://tus.example.test/files/one'},
        );
      }
      if (request.method == 'HEAD') {
        return http.Response(
          '',
          200,
          headers: {'upload-offset': '0', 'upload-length': '4'},
        );
      }
      expect(request.method, 'PATCH');
      return http.Response('', 204, headers: {'upload-offset': '4'});
    });
    addTearDown(tusClient.close);
    var sent = 0;

    await VideoApiRepository(
      db,
      api,
      tusHttpClient: tusClient,
      tusCache: TusMemoryCache(),
    ).upload(item, (value) => sent = value);

    expect(authorizationCalls, 2);
    expect(sent, 4);
  });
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
