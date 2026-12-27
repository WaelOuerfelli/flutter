import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_providers.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';

class ProofRequestApiRepository {
  ProofRequestApiRepository(this._db, this._api);

  final AppDatabase _db;
  final ApiClient _api;

  Future<int> refreshPendingRequests() async {
    var cursor = '';
    var refreshed = 0;
    do {
      final page = ApiClient.objectMap(
        await _api.getJson(
          '/api/v1/me/proof-requests',
          queryParameters: {
            'status': 'pending',
            'limit': '50',
            if (cursor.isNotEmpty) 'cursor': cursor,
          },
        ),
        'proof request page',
      );
      final items = page['items'];
      if (items is! List) {
        throw const FormatException('Proof request page has no items array.');
      }
      for (final item in items) {
        await _upsertRequest(ApiClient.objectMap(item, 'proof request'));
        refreshed++;
      }
      final nextCursor = page['next_cursor'];
      if (nextCursor != null && nextCursor is! String) {
        throw const FormatException('Invalid proof request page cursor.');
      }
      cursor = nextCursor as String? ?? '';
    } while (cursor.isNotEmpty);
    return refreshed;
  }

  Future<void> _upsertRequest(Map<String, dynamic> request) async {
    final serverId = ApiClient.requiredString(request, 'id');
    final work = ApiClient.objectMap(request['work'], 'proof request work');
    final section = ApiClient.objectMap(work['section'], 'proof work section');
    final checklistValue = request['checklist'];
    if (checklistValue is! List) {
      throw const FormatException('Proof request has no checklist array.');
    }
    final checklistItems = <Map<String, String>>[];
    for (final rawItem in checklistValue) {
      final item = ApiClient.objectMap(rawItem, 'proof checklist item');
      checklistItems.add({
        'code': ApiClient.requiredString(item, 'code'),
        'label_fr': ApiClient.requiredString(item, 'label_fr'),
        'label_ar': ApiClient.requiredString(item, 'label_ar'),
      });
    }
    final codes = checklistItems.map((item) => item['code']!).toList();
    if (codes.toSet().length != codes.length) {
      throw const FormatException(
        'Proof request has duplicate checklist codes.',
      );
    }
    final title = ApiClient.requiredString(work, 'countermeasure_name_fr');
    final roadCode = ApiClient.requiredString(section, 'road_code');
    final pk = work['pk_m'];
    if (pk != null && pk is! int) {
      throw const FormatException('Proof request has an invalid PK.');
    }
    final location = pk == null ? roadCode : '$roadCode · PK $pk';

    await _db.transaction(() async {
      final existing =
          await (_db.select(_db.workProofs)
                ..where((row) => row.proofRequestServerId.equals(serverId)))
              .getSingleOrNull();
      final companion = WorkProofsCompanion(
        proofRequestServerId: Value(serverId),
        title: Value(title),
        location: Value(location),
        requiredJson: Value(jsonEncode(checklistItems)),
      );
      if (existing == null) {
        await _db
            .into(_db.workProofs)
            .insert(
              WorkProofsCompanion.insert(
                id: 'request:$serverId',
                proofRequestServerId: Value(serverId),
                title: title,
                location: location,
                requiredJson: jsonEncode(checklistItems),
                checklistJson: const Value('[]'),
              ),
            );
      } else {
        await (_db.update(
          _db.workProofs,
        )..where((row) => row.id.equals(existing.id))).write(companion);
      }
    });
  }
}

final proofRequestApiRepositoryProvider = Provider<ProofRequestApiRepository>(
  (ref) => ProofRequestApiRepository(
    ref.watch(databaseProvider),
    ref.watch(apiClientProvider),
  ),
);
