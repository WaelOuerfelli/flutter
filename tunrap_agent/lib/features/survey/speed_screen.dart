import 'package:drift/drift.dart' show Value, BooleanExpressionOperators;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../missions/missions_providers.dart';
import '../missions/prepare_providers.dart';
import 'speed_providers.dart';
import 'speed_stats.dart';
import 'survey_controller.dart';

class SpeedScreen extends ConsumerStatefulWidget {
  const SpeedScreen({super.key});

  @override
  ConsumerState<SpeedScreen> createState() => _SpeedScreenState();
}

class _SpeedScreenState extends ConsumerState<SpeedScreen> {
  final _ctrl = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _add(String missionId, int segment) async {
    final t = AppLocalizations.of(context)!;
    final v = double.tryParse(_ctrl.text.trim().replaceAll(',', '.'));
    if (v == null || v < 5 || v > 200) {
      setState(() => _error = t.invalidSpeed);
      return;
    }
    final db = ref.read(databaseProvider);
    await db.into(db.speedMeasures).insert(SpeedMeasuresCompanion.insert(
          missionId: missionId,
          segmentIndex: segment,
          speedKmh: v,
          createdAt: DateTime.now(),
        ));
    _ctrl.clear();
    setState(() => _error = null);
  }

  Future<void> _attach(String missionId, int segment) async {
    final db = ref.read(databaseProvider);
    await (db.update(db.speedMeasures)
          ..where((s) =>
              s.missionId.equals(missionId) &
              s.segmentIndex.equals(segment) &
              s.attached.equals(false)))
        .write(const SpeedMeasuresCompanion(attached: Value(true)));
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final missionId = ref.watch(activeMissionProvider);
    if (missionId == null) {
      return const Scaffold(body: Center(child: Text('—')));
    }
    final segment = ref.watch(surveyProvider).segment ?? 0;
    final limit =
        ref.watch(missionByIdProvider(missionId)).value?.speedLimit ?? 90;
    final measures =
        ref.watch(segmentSpeedsProvider((missionId: missionId, segment: segment)))
                .value ??
            const <SpeedMeasure>[];
    final stats = SpeedStats(measures.map((m) => m.speedKmh).toList());
    final hist = stats.histogram();
    final maxCount = hist.fold<int>(1, (a, b) => b > a ? b : a);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.speedsTitle),
            Text(t.speedsSubtitle,
                style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                  colors: [Color(0xFF1B2A6B), AppColors.indigo]),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.v85Caption,
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('${stats.v85.round()}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(width: 6),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: Text('km/h',
                          style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _Box(value: '${stats.n}', label: t.vehiclesWord),
                    _Box(value: '${stats.mean.round()}', label: t.meanLabel),
                    _Box(value: '${stats.max.round()}', label: t.maxLabel),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(t.distributionTitle,
                            style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.black54)),
                      ),
                      Text('${t.limitLabel} $limit',
                          style: const TextStyle(
                              fontSize: 11, color: Colors.red)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 130,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (var i = 0; i < hist.length; i++)
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text('${hist[i]}',
                                    style: const TextStyle(fontSize: 10)),
                                Container(
                                  height: 90 * hist[i] / maxCount + 2,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  decoration: BoxDecoration(
                                    color: (40 + i * 10) >= limit
                                        ? Colors.red
                                        : AppColors.indigo,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(i == hist.length - 1
                                    ? '${40 + i * 10}+'
                                    : '${40 + i * 10}',
                                    style: const TextStyle(fontSize: 10)),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: t.newMeasure,
                    errorText: _error,
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _add(missionId, segment),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                height: 56,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(110, 56)),
                  onPressed: () => _add(missionId, segment),
                  icon: const Icon(Icons.add),
                  label: Text(t.addBtn),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: measures.isEmpty ? null : () => _attach(missionId, segment),
            icon: const Icon(Icons.check),
            label: Text(t.attachBtn),
          ),
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.value, required this.label});
  final String value, label;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          margin: const EdgeInsets.only(right: 8, top: 10),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white12,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(value,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700)),
              Text(label,
                  style: const TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
        ),
      );
}
