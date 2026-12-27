import 'dart:io';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/db/app_database.dart';
import '../../core/domain/anomaly_type.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/pk.dart';
import '../../l10n/app_localizations.dart';
import '../missions/missions_providers.dart';
import '../missions/prepare_providers.dart';
import 'anomaly_draft.dart';
import 'detector.dart';
import 'radar_row.dart';
import 'survey_controller.dart';
import 'survey_providers.dart';
import 'video_repository.dart';

class SurveyScreen extends ConsumerStatefulWidget {
  const SurveyScreen({super.key});

  @override
  ConsumerState<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends ConsumerState<SurveyScreen> {
  CameraController? _cam;
  bool _cameraFailed = false;
  ProviderSubscription<AsyncValue<List<Survey>>>? _openSurveysSubscription;

  @override
  void initState() {
    super.initState();
    _openSurveysSubscription = ref.listenManual(
      openSurveysProvider,
      (previous, next) => next.whenData(
        (surveys) => ref
            .read(surveyProvider.notifier)
            .updateRecoveryStatus(surveys.length),
      ),
    );
    _initCamera();
  }

  @override
  void dispose() {
    _openSurveysSubscription?.close();
    _cam?.dispose();
    super.dispose();
  }

  Future<void> _initCamera() async {
    try {
      final cams = await availableCameras();
      final back = cams.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cams.first,
      );
      final c = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: Platform.isAndroid
            ? ImageFormatGroup.yuv420
            : ImageFormatGroup.bgra8888,
      );
      await c.initialize();
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() => _cam = c);
    } catch (_) {
      if (mounted) setState(() => _cameraFailed = true);
    }
  }

  Future<void> _startRecording(Mission m, {int? resumeSurveyId}) async {
    final cam = _cam;
    if (cam == null || !cam.value.isInitialized) {
      _showMessage(AppLocalizations.of(context)!.cameraError);
      return;
    }
    final ctrl = ref.read(surveyProvider.notifier);
    final t = AppLocalizations.of(context)!;

    try {
      final result = resumeSurveyId == null
          ? await ctrl.start(m, cam)
          : await ctrl.resume(m, resumeSurveyId, cam);
      switch (result) {
        case SurveyStartResult.started:
          break;
        case SurveyStartResult.locationDenied:
          _showMessage(t.locationDenied);
          return;
        case SurveyStartResult.recoveryRequired:
          _showMessage(t.surveyResumeUnavailable);
          return;
        case SurveyStartResult.inconsistent:
          _showMessage(t.multipleOpenSurveysMessage);
          return;
        case SurveyStartResult.alreadyActive:
          _showMessage(t.surveyAlreadyActive);
          return;
      }
      ref.read(activeMissionProvider.notifier).set(m.id);
      await cam.startVideoRecording();
    } catch (error) {
      if (ref.read(surveyProvider).recording) {
        try {
          await ctrl.stop();
        } catch (cleanupError) {
          _showMessage('$cleanupError');
        }
      }
      _showMessage('$error');
    }
  }

  Future<void> _toggleRecording(Mission m) async {
    final cam = _cam;
    if (cam == null || !cam.value.isInitialized) {
      _showMessage(AppLocalizations.of(context)!.cameraError);
      return;
    }
    final ctrl = ref.read(surveyProvider.notifier);
    final t = AppLocalizations.of(context)!;

    if (!ref.read(surveyProvider).recording) {
      await _startRecording(m);
    } else {
      try {
        final file = await cam.stopVideoRecording();
        final surveyId = ref.read(surveyProvider).surveyId;
        if (surveyId == null) {
          throw StateError('The active recording has no local Survey ID.');
        }
        await ctrl.stop();
        await ref
            .read(videoRepositoryProvider)
            .saveRecording(
              missionId: m.id,
              surveyLocalId: surveyId,
              file: file,
            );
        _showMessage(t.videoSaved);
      } catch (error) {
        if (ref.read(surveyProvider).recording) {
          try {
            await ctrl.stop();
          } catch (cleanupError) {
            _showMessage('$cleanupError');
          }
        }
        _showMessage('$error');
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _closeInterruptedSurvey(int surveyId) async {
    final t = AppLocalizations.of(context)!;
    try {
      final closed = await ref
          .read(surveyProvider.notifier)
          .closeInterruptedSurvey(surveyId);
      if (!closed) {
        _showMessage(t.surveyResumeUnavailable);
      }
    } catch (error) {
      _showMessage('$error');
    }
  }

  void _openAnomaly(Mission m, AnomalyType? type) {
    final st = ref.read(surveyProvider);
    final surveyId = st.surveyId;
    if (!st.recording || surveyId == null) return;
    context.push(
      '/anomaly',
      extra: AnomalyDraft(
        missionId: m.id,
        surveyId: surveyId,
        pk: st.pk ?? m.fromPk,
        segmentIndex: st.segment ?? 0,
        type: type,
      ),
    );
  }

  Widget _recoveryView(List<Survey> openSurveys, AppLocalizations t) {
    if (openSurveys.length > 1) {
      return SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(t.multipleOpenSurveysMessage),
                    const SizedBox(height: 12),
                    for (final survey in openSurveys)
                      ListTile(
                        title: Text(survey.missionId),
                        subtitle: Text(survey.startedAt.toLocal().toString()),
                        trailing: TextButton(
                          onPressed: () => _closeInterruptedSurvey(survey.id),
                          child: Text(t.closeSurveyLabel),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final survey = openSurveys.single;
    final missionAsync = ref.watch(missionByIdProvider(survey.missionId));
    return missionAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$error'),
            TextButton(
              onPressed: () => _closeInterruptedSurvey(survey.id),
              child: Text(t.closeSurveyLabel),
            ),
          ],
        ),
      ),
      data: (mission) => SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      t.surveyRecoveryTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text('${mission.route} · ${mission.label}'),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      children: [
                        FilledButton(
                          onPressed: _cam?.value.isInitialized == true
                              ? () => _startRecording(
                                  mission,
                                  resumeSurveyId: survey.id,
                                )
                              : null,
                          child: Text(t.resumeSurveyLabel),
                        ),
                        OutlinedButton(
                          onPressed: () => _closeInterruptedSurvey(survey.id),
                          child: Text(t.closeSurveyLabel),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _noActiveMission(AppLocalizations t) {
    final openSurveys = ref.watch(openSurveysProvider);
    return openSurveys.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text('$error')),
      data: (surveys) => surveys.isEmpty
          ? SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(t.noActiveMission, textAlign: TextAlign.center),
                ),
              ),
            )
          : _recoveryView(surveys, t),
    );
  }

  String _hms(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final missionId = ref.watch(activeMissionProvider);
    final st = ref.watch(surveyProvider);
    final openSurveys = ref.watch(openSurveysProvider);

    if (missionId == null) {
      return _noActiveMission(t);
    }
    if (!st.recording &&
        openSurveys.hasValue &&
        openSurveys.value!.isNotEmpty) {
      return _recoveryView(openSurveys.value!, t);
    }
    if (!st.recording && openSurveys.hasError) {
      return Center(child: Text('${openSurveys.error}'));
    }
    final mission = ref.watch(missionByIdProvider(missionId)).value;
    if (mission == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final counts =
        ref.watch(anomalyCountsProvider(missionId)).value ??
        const <String, int>{};
    final totalAnomalies = counts.values.fold<int>(0, (a, b) => a + b);

    return Column(
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              _preview(t),
              if (st.pending != null)
                Positioned.fill(child: _BoxOverlay(defect: st.pending!)),
              // Barre du haut
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _Chip(
                              text:
                                  '${mission.route} · ${t.segmentsWord} ${(st.segment ?? 0) + 1} / ${mission.totalSegments}',
                            ),
                            const Spacer(),
                            _Chip(text: t.offlineBadge, color: Colors.orange),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            if (st.recording)
                              _Chip(
                                text: 'REC ${_hms(st.elapsed)}',
                                color: Colors.red,
                              ),
                            const SizedBox(width: 6),
                            _Chip(
                              text: '${t.aiVision} · ${st.detectionCount}',
                              color: AppColors.indigo,
                            ),
                          ],
                        ),
                        if (st.pending != null) ...[
                          const SizedBox(height: 8),
                          _DetectionCard(
                            defect: st.pending!,
                            lang: lang,
                            pk: st.pk ?? mission.fromPk,
                            onConfirm: () =>
                                ref.read(surveyProvider.notifier).confirm(),
                            onReject: () =>
                                ref.read(surveyProvider.notifier).reject(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              // Infos PK / véhicule / limite
              Positioned(
                left: 10,
                right: 10,
                bottom: 10,
                child: Row(
                  children: [
                    _Mini(
                      label: 'PK',
                      value: st.pk == null ? '--' : formatPk(st.pk!),
                    ),
                    const SizedBox(width: 6),
                    _Mini(
                      label: t.vehicleLabel,
                      value: '${st.speedKmh.round()} km/h',
                    ),
                    const SizedBox(width: 6),
                    _Mini(
                      label: t.limitLabel,
                      value: '${mission.speedLimit} km/h',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Panneau du bas
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.5,
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.anomaliesFound,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              t.aiHint,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _Chip(text: '$totalAnomalies', color: AppColors.indigo),
                    ],
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 6,
                    childAspectRatio: 1.45,
                    children: [
                      for (final type in AnomalyType.values)
                        _TypeTile(
                          label: type.label(lang),
                          count: counts[type.code] ?? 0,
                          onTap: st.recording
                              ? () => _openAnomaly(mission, type)
                              : null,
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RadarRow(missionId: missionId),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton.outlined(
                        iconSize: 28,
                        onPressed: st.recording
                            ? () => _openAnomaly(mission, null)
                            : null,
                        icon: const Icon(Icons.photo_camera_outlined),
                      ),
                      GestureDetector(
                        onTap: st.starting
                            ? null
                            : () => _toggleRecording(mission),
                        child: Container(
                          width: 72,
                          height: 72,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.red, width: 3),
                          ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(
                                st.recording ? 8 : 32,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _preview(AppLocalizations t) {
    final c = _cam;
    if (_cameraFailed) {
      return ColoredBox(
        color: Colors.black,
        child: Center(
          child: Text(
            t.cameraError,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
    }
    if (c == null || !c.value.isInitialized) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final size = c.value.previewSize!;
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: size
              .height, // l'aperçu est en paysage : on inverse pour le portrait
          height: size.width,
          child: CameraPreview(c),
        ),
      ),
    );
  }
}

class _BoxOverlay extends StatelessWidget {
  const _BoxOverlay({required this.defect});
  final DetectedDefect defect;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => Stack(
      children: [
        Positioned(
          left: defect.box.left * c.maxWidth,
          top: defect.box.top * c.maxHeight,
          width: defect.box.width * c.maxWidth,
          height: defect.box.height * c.maxHeight,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.redAccent, width: 3),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
      ],
    ),
  );
}

class _DetectionCard extends StatelessWidget {
  const _DetectionCard({
    required this.defect,
    required this.lang,
    required this.pk,
    required this.onConfirm,
    required this.onReject,
  });
  final DetectedDefect defect;
  final String lang;
  final int pk;
  final VoidCallback onConfirm, onReject;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
      decoration: BoxDecoration(
        color: const Color(0xE60F1B3D),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IA · ${defect.type.label(lang)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${(defect.confidence * 100).round()} % · PK ${formatPk(pk)}',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: t.rejectBtn,
            onPressed: onReject,
            icon: const Icon(Icons.close, color: Colors.white),
          ),
          IconButton.filled(
            tooltip: t.confirmBtn,
            onPressed: onConfirm,
            icon: const Icon(Icons.check),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, this.color = const Color(0xCC0F1B3D)});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

class _Mini extends StatelessWidget {
  const _Mini({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xCC0F1B3D),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white60, fontSize: 10),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}

class _TypeTile extends StatelessWidget {
  const _TypeTile({
    required this.label,
    required this.count,
    required this.onTap,
  });
  final String label;
  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: count > 0 ? const Color(0xFFEEF0FF) : AppColors.bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: CircleAvatar(
              radius: 10,
              backgroundColor: AppColors.indigo,
              child: Text(
                '$count',
                style: const TextStyle(color: Colors.white, fontSize: 11),
              ),
            ),
          ),
          const Spacer(),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, height: 1.15),
          ),
        ],
      ),
    ),
  );
}
