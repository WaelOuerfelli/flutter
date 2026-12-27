import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tunrap_agent/core/api/api_client.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/works/proof_request_api_repository.dart';

void main() {
  test(
    'refresh upserts by server request UUID without resetting local answers',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = ProofRequestApiRepository(
        db,
        ApiClient(
          tokenStore: _TestTokenStore(),
          baseUrl: 'https://api.example.test',
          client: MockClient((request) async {
            expect(request.url.path, '/api/v1/me/proof-requests');
            expect(request.url.queryParameters['status'], 'pending');
            return http.Response(
              jsonEncode({
                'items': [
                  {
                    'id': 'e7e31d51-22da-4c54-aad8-d529bcf4f001',
                    'work': {
                      'id': '4ff1b6d2-8d15-4bb9-b6de-b80f8b25e3d3',
                      'countermeasure_name_fr': 'Réfection du trottoir',
                      'countermeasure_name_ar': 'إصلاح الرصيف',
                      'section': {
                        'id': '4ff1b6d2-8d15-4bb9-b6de-b80f8b25e3d4',
                        'road_code': 'RN1',
                        'road_category': 'national',
                        'name': 'Sfax',
                        'pk_start_m': 100,
                        'pk_end_m': 200,
                      },
                      'pk_m': 150,
                      'position': null,
                    },
                    'checklist': [
                      {
                        'code': 'surface',
                        'label_fr': 'Surface terminée',
                        'label_ar': 'إنجاز السطح',
                      },
                    ],
                    'status': 'pending',
                  },
                ],
                'next_cursor': null,
              }),
              200,
              headers: {'content-type': 'application/json'},
            );
          }),
        ),
      );

      expect(await repo.refreshPendingRequests(), 1);
      final first = await db.select(db.workProofs).getSingle();
      expect(first.title, 'Réfection du trottoir');
      expect(first.location, 'RN1 · PK 150');
      expect(
        first.requiredJson,
        '[{"code":"surface","label_fr":"Surface terminée","label_ar":"إنجاز السطح"}]',
      );
      expect(
        first.proofRequestServerId,
        'e7e31d51-22da-4c54-aad8-d529bcf4f001',
      );

      await (db.update(
        db.workProofs,
      )..where((row) => row.id.equals(first.id))).write(
        const WorkProofsCompanion(checklistJson: Value('["surface"]')),
      );
      expect(await repo.refreshPendingRequests(), 1);

      final refreshed = await db.select(db.workProofs).get();
      expect(refreshed, hasLength(1));
      expect(refreshed.single.id, first.id);
      expect(refreshed.single.checklistJson, '["surface"]');
      expect(refreshed.single.status, 'toVerify');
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
