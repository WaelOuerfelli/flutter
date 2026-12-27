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
import 'speed_point_repository.dart';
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
  bool _busy = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _add(String missionId, int segment) async {
    if (_busy) return;
    final t = AppLocalizations.of(context)!;
    final v = double.tryParse(_ctrl.text.trim().replaceAll(',', '.'));
    if (v == null || v < 5 || v > 200) {
      setState(() => _error = t.invalidSpeed);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final survey = ref.read(surveyProvider);
      final result = await SpeedPointRepository(ref.read(databaseProvider))
          .addMeasure(
            missionId: missionId,
            segmentIndex: segment,
            speedKmh: v,
            activeSurveyId: survey.recording ? survey.surveyId : null,
            gpsSnapshot: survey.recording ? survey.gpsSnapshot : null,
          );
      _ctrl.clear();
      if (!result.usedGpsSnapshot && result.createdSpeedPoint && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(t.radarGpsUnavailable)));
      }
    } on MultipleOpenSpeedPointsException {
      if (mounted) setState(() => _error = t.radarMultipleOpenLots);
    } on SpeedPointMissionMismatchException {
      if (mounted) setState(() => _error = t.radarLotInconsistent);
    } on SpeedPointSurveyMismatchException {
      if (mounted) setState(() => _error = t.radarLotInconsistent);
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'radar screen',
          context: ErrorDescription('while saving a radar measurement'),
        ),
      );
      if (mounted) setState(() => _error = t.radarSaveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _attach(String missionId, int speedPointId) async {
    if (_busy) return;
    final t = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await SpeedPointRepository(ref.read(databaseProvider))
          .closeLot(missionId: missionId, speedPointId: speedPointId);
      if (mounted) context.pop();
    } on MultipleOpenSpeedPointsException {
      if (mounted) setState(() => _error = t.radarMultipleOpenLots);
    } on SpeedPointNotOpenException {
      if (mounted) setState(() => _error = t.radarLotInconsistent);
    } on SpeedPointMissionMismatchException {
      if (mounted) setState(() => _error = t.radarLotInconsistent);
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'radar screen',
          context: ErrorDescription('while closing a radar lot'),
        ),
      );
      if (mounted) setState(() => _error = t.radarCloseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final missionId = ref.watch(activeMissionProvider);
    if (missionId == null) {
      return const Scaffold(body: Center(child: Text('—')));
    }
    final surveyState = ref.watch(surveyProvider);
    final segment = surveyState.segment ?? 0;
    final limit =
        ref.watch(missionByIdProvider(missionId)).value?.speedLimit ?? 90;
    final openPointsAsync = ref.watch(openSpeedPointsProvider(missionId));
    final openPoints = openPointsAsync.value ?? const <SpeedPoint>[];
    final inconsistent = openPoints.length > 1 || openPointsAsync.hasError;
    final openPoint = openPoints.length == 1 ? openPoints.single : null;
    final openMeasures = openPoint == null
        ? const <SpeedMeasure>[]
        : ref
                  .watch(
                    speedPointMeasuresProvider((
                      missionId: missionId,
                      speedPointId: openPoint.id,
                    )),
                  )
                  .value ??
              const <SpeedMeasure>[];
    final measures =
        ref
            .watch(
              segmentSpeedsProvider((missionId: missionId, segment: segment)),
            )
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
            Text(
              t.speedsSubtitle,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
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
                colors: [Color(0xFF1B2A6B), AppColors.indigo],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.v85Caption,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${stats.v85.round()}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: Text(
                        'km/h',
                        style: TextStyle(color: Colors.white70),
                      ),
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
                        child: Text(
                          t.distributionTitle,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                      Text(
                        '${t.limitLabel} $limit',
                        style: const TextStyle(fontSize: 11, color: Colors.red),
                      ),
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
                                Text(
                                  '${hist[i]}',
                                  style: const TextStyle(fontSize: 10),
                                ),
                                Container(
                                  height: 90 * hist[i] / maxCount + 2,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: (40 + i * 10) >= limit
                                        ? Colors.red
                                        : AppColors.indigo,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  i == hist.length - 1
                                      ? '${40 + i * 10}+'
                                      : '${40 + i * 10}',
                                  style: const TextStyle(fontSize: 10),
                                ),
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
          if (openPointsAsync.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (openPointsAsync.hasError)
            Text(t.radarLoadFailed)
          else if (openPoints.length > 1)
            Text(t.radarMultipleOpenLots)
          else if (openPoint == null)
            Text(t.radarNewLotHint)
          else if (openPoint.pk != null)
            Text('${t.radarApproximatePk}: ${openPoint.pk} m'),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_error!, style: const TextStyle(color: Colors.red)),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: t.newMeasure,
                    errorText: _error,
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: _busy || inconsistent
                      ? null
                      : (_) => _add(missionId, segment),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                height: 56,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(110, 56),
                  ),
                  onPressed: _busy || inconsistent || openPointsAsync.isLoading
                      ? null
                      : () => _add(missionId, segment),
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
            onPressed:
                _busy ||
                    inconsistent ||
                    openPoint == null ||
                    openMeasures.isEmpty
                ? null
                : () => _attach(missionId, openPoint.id),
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
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    ),
  );
}
