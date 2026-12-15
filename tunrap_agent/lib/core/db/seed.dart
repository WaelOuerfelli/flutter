import 'package:drift/drift.dart';
import '../utils/pin_hash.dart';
import 'app_database.dart';

/// Données de DÉMO (géométries et valeurs approximatives) – idempotent.
Future<void> seedIfEmpty(AppDatabase db) async {
  final existing = await db.select(db.missions).get();
  if (existing.isNotEmpty) return;

  final today = DateTime.now().toIso8601String().substring(0, 10);
  const salt = 'onsr-demo-salt';

  await db.batch((b) {
    b.insert(
      db.agents,
      AgentsCompanion.insert(
        badge: 'ONSR-MED-0142',
        fullName: 'Agent de démonstration',
        pinHash: hashPin('123456', salt),
        salt: salt,
      ),
    );

    b.insertAll(db.missions, [
      MissionsCompanion.insert(
        id: 'm-rn1',
        route: 'RN1',
        label: 'Gabès – Médenine',
        fromPk: 452100,
        toPk: 476700,
        startLat: 33.8815,
        startLng: 10.0982,
        endLat: 33.3549,
        endLng: 10.5055,
        totalSegments: 246,
        doneSegments: const Value(153),
        status: const Value('inProgress'),
        date: today,
      ),
      MissionsCompanion.insert(
        id: 'm-rn19',
        route: 'RN19',
        label: 'Médenine – Tataouine',
        fromPk: 0,
        toPk: 10400,
        startLat: 33.3549,
        startLng: 10.5055,
        endLat: 33.2650,
        endLng: 10.4960,
        totalSegments: 104,
        date: today,
      ),
      MissionsCompanion.insert(
        id: 'm-rl941',
        route: 'RL941',
        label: 'Aghir – Houmt Souk',
        fromPk: 19700,
        toPk: 29400,
        startLat: 33.7750,
        startLng: 11.0100,
        endLat: 33.8758,
        endLng: 10.8575,
        totalSegments: 97,
        doneSegments: const Value(97),
        status: const Value('done'),
        date: today,
      ),
    ]);

    b.insert(
      db.workProofs,
      WorkProofsCompanion.insert(
        id: 'w-rl941-24300',
        title: 'Passage piéton surélevé',
        location: 'RL941 · zone touristique · PK 24+300',
        requiredJson: '["plateau","marquage","panneaux","eclairage"]',
      ),
    );
  });
}
