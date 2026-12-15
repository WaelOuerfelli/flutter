import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import 'mock_transport.dart';
import 'sync_service.dart';
import 'sync_transport.dart';

/// Transport utilisé. Remplacer par ApiTransport quand le Lot 2 est prêt (voir docs/transport_reel.md).
final transportProvider = Provider<SyncTransport>((ref) => MockTransport());

final syncServiceProvider = Provider<SyncService>(
  (ref) => SyncService(ref.watch(databaseProvider), ref.watch(transportProvider)),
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
