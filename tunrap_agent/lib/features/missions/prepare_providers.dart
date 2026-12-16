
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'tile_downloader.dart';

/// Chemin du dossier de tuiles locales.
final tilesPathProvider = FutureProvider<String>(
    (ref) async => (await TileDownloader.tilesDir()).path);

/// Mission en cours de relevé (id), partagée entre A3, A4, A5, A6.
class ActiveMissionNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? id) => state = id;
}

final activeMissionProvider =
    NotifierProvider<ActiveMissionNotifier, String?>(ActiveMissionNotifier.new);

/// Cases cochées de la checklist, par mission.
class ChecklistNotifier extends Notifier<Map<String, Set<int>>> {
  @override
  Map<String, Set<int>> build() => {};

  void toggle(String missionId, int index) {
    final current = {...(state[missionId] ?? <int>{})};
    current.contains(index) ? current.remove(index) : current.add(index);
    state = {...state, missionId: current};
  }
}

final checklistProvider =
    NotifierProvider<ChecklistNotifier, Map<String, Set<int>>>(
        ChecklistNotifier.new);
