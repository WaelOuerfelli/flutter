import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tunrap_agent/core/api/api_client.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/sync/photo_api_repository.dart';

void main() {
  test(
    'uploads a JPEG multipart with the client UUID and optional stage',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'photo-api-test-',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}\\photo.jpg');
      await file.writeAsBytes([0xff, 0xd8, 0xff, 0x01]);
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      const photoUuid = '1c6b680e-96db-44a7-943b-a21473907302';
      final photoId = await db
          .into(db.photos)
          .insert(
            PhotosCompanion.insert(
              clientUuid: const Value(photoUuid),
              localPath: file.path,
              contentType: const Value('image/jpeg'),
              sizeBytes: const Value(4),
              takenAt: Value(DateTime.utc(2026, 3, 10, 8)),
              stage: const Value('after'),
            ),
          );
      final api = ApiClient(
        tokenStore: _TestTokenStore(),
        baseUrl: 'https://api.example.test',
        client: MockClient((request) async {
          expect(request.url.path, '/api/v1/me/photos');
          final contentType = request.headers['content-type']!;
          expect(contentType, startsWith('multipart/form-data; boundary='));
          final body = utf8.decode(request.bodyBytes, allowMalformed: true);
          expect(body, contains('name="id"'));
          expect(body, contains(photoUuid));
          expect(body, contains('name="taken_at"'));
          expect(body, contains('2026-03-10T08:00:00.000Z'));
          expect(body, contains('name="stage"'));
          expect(body, contains('after'));
          expect(body, contains('name="file"; filename="photo.jpg"'));
          expect(body, contains('content-type: image/jpeg'));
          return http.Response(
            jsonEncode({
              'id': photoUuid,
              'content_type': 'image/jpeg',
              'size_bytes': 4,
              'taken_at': '2026-03-10T08:00:00Z',
              'position': null,
              'stage': 'after',
              'url': null,
            }),
            201,
            headers: {'content-type': 'application/json'},
          );
        }),
      );

      await PhotoApiRepository(db, api).uploadPhoto(photoId);

      final photo = await (db.select(
        db.photos,
      )..where((row) => row.id.equals(photoId))).getSingle();
      expect(photo.uploadStatus, 'uploaded');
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
