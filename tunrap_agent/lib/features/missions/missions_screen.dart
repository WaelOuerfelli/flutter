import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/db/app_database.dart';
import '../../core/locale/locale_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/pk.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_repository.dart';
import '../auth/session.dart';
import 'mission_api_repository.dart';
import 'missions_providers.dart';

class MissionsScreen extends ConsumerWidget {
  const MissionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final locale = ref.watch(localeProvider);
    final badge = ref.watch(sessionProvider) ?? '';
    final anomalies = ref
        .watch(anomaliesCountProvider)
        .maybeWhen(data: (v) => v, orElse: () => 0);

    return SafeArea(
      child: ref
          .watch(missionsProvider)
          .when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (missions) {
              final done = missions.fold<int>(0, (s, m) => s + m.doneSegments);
              final total = missions.fold<int>(
                0,
                (s, m) => s + m.totalSegments,
              );
              final progress = total == 0 ? 0.0 : done / total;
              final km = (done * 0.1).toStringAsFixed(1);
              final current =
                  missions.where((m) => m.status == 'inProgress').firstOrNull ??
                  missions.where((m) => m.status != 'done').firstOrNull;
              final date = DateFormat.MMMMEEEEd(locale.languageCode)
                  .format(DateTime.now());

              return ListView(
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
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                badge,
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ),
                            IconButton(
                              color: Colors.white,
                              tooltip: t.syncTitle,
                              onPressed: () async {
                                try {
                                  await ref
                                      .read(missionApiRepositoryProvider)
                                      .refreshMissions();
                                } catch (error, stackTrace) {
                                  FlutterError.reportError(
                                    FlutterErrorDetails(
                                      exception: error,
                                      stack: stackTrace,
                                      library: 'mission screen',
                                      context: ErrorDescription(
                                        'while refreshing assigned missions',
                                      ),
                                    ),
                                  );
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(t.syncFailed)),
                                    );
                                  }
                                }
                              },
                              icon: const Icon(Icons.refresh),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () =>
                                  ref.read(localeProvider.notifier).toggle(),
                              child: Text(
                                locale.languageCode == 'fr'
                                    ? 'عربي'
                                    : 'Français',
                              ),
                            ),
                            IconButton(
                              color: Colors.white,
                              tooltip: t.logout,
                              onPressed: () async {
                                try {
                                  await ref
                                      .read(authRepositoryProvider)
                                      .signOut();
                                } catch (error, stackTrace) {
                                  FlutterError.reportError(
                                    FlutterErrorDetails(
                                      exception: error,
                                      stack: stackTrace,
                                      library: 'authentication',
                                      context: ErrorDescription(
                                        'while revoking the remote session',
                                      ),
                                    ),
                                  );
                                } finally {
                                  await ref
                                      .read(sessionProvider.notifier)
                                      .signOut();
                                }
                              },
                              icon: const Icon(Icons.logout),
                            ),
                          ],
                        ),
                        Text(
                          date,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t.myMissions,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            SizedBox(
                              width: 64,
                              height: 64,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 64,
                                    height: 64,
                                    child: CircularProgressIndicator(
                                      value: progress,
                                      strokeWidth: 6,
                                      backgroundColor: Colors.white24,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    '${(progress * 100).round()}%',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            _Stat(value: km, label: t.statKm),
                            _Stat(value: '$anomalies', label: t.statAnomalies),
                            _Stat(
                              value: '${missions.length}',
                              label: t.statMissions,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    t.missionsToday,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final m in missions)
                    _MissionCard(
                      mission: m,
                      onTap: () => context.push('/mission/${m.id}/prepare'),
                    ),
                  const SizedBox(height: 8),
                  if (current != null)
                    FilledButton(
                      onPressed: () =>
                          context.push('/mission/${current.id}/prepare'),
                      child: Text('${t.startSurveyBtn} · ${current.route}'),
                    ),
                ],
              );
            },
          ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    ),
  );
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({required this.mission, required this.onTap});
  final Mission mission;
  final VoidCallback onTap;

  static const _routeColors = {
    'RN1': Color(0xFFE8590C),
    'RN19': Color(0xFFD6336C),
    'RL941': Color(0xFF2F9E44),
  };

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final pct = mission.totalSegments == 0
        ? 0.0
        : mission.doneSegments / mission.totalSegments;
    final (statusText, statusColor) = switch (mission.status) {
      'inProgress' => (t.statusInProgress, AppColors.indigo),
      'done' => (t.statusDone, Colors.green),
      _ => (t.statusToDo, Colors.orange),
    };
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _routeColors[mission.route] ?? AppColors.indigo,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      mission.route,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mission.label,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'PK ${formatPk(mission.fromPk)} → ${formatPk(mission.toPk)}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      statusText,
                      style: TextStyle(color: statusColor, fontSize: 11),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: pct,
                minHeight: 6,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 6),
              Text(
                '${mission.doneSegments} / ${mission.totalSegments} ${t.segmentsWord} · ${(pct * 100).round()}%',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
