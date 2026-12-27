import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/api/api_providers.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import 'api_sync_transport.dart';
import 'photo_api_repository.dart';
import 'sync_service.dart';
import 'sync_transport.dart';
import 'video_api_repository.dart';

final transportProvider = Provider<SyncTransport>(
  (ref) => ApiSyncTransport(
    ref.watch(databaseProvider),
    ref.watch(apiClientProvider),
    ref.watch(photoApiRepositoryProvider),
    ref.watch(videoApiRepositoryProvider),
  ),
);

final syncServiceProvider = Provider<SyncService>(
  (ref) =>
      SyncService(ref.watch(databaseProvider), ref.watch(transportProvider)),
);

final syncItemsProvider = StreamProvider<List<SyncItem>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.syncItems).watch();
});

/// true si un réseau est disponible (connectivity_plus >= 6 renvoie une liste).
final onlineProvider = StreamProvider<bool>((ref) async* {
  final c = Connectivity();
  bool ok(List<ConnectivityResult> r) => !r.contains(ConnectivityResult.none);
  yield ok(await c.checkConnectivity());
  yield* c.onConnectivityChanged.map(ok);
});

const kLastSyncKey = 'last_sync';

final lastSyncProvider = FutureProvider<DateTime?>((ref) async {
  final s = await const FlutterSecureStorage().read(key: kLastSyncKey);
  return s == null ? null : DateTime.tryParse(s);
});
