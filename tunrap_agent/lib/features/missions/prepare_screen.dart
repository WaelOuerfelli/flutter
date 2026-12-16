
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/db/app_database.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/geo.dart';
import '../../l10n/app_localizations.dart';
import 'missions_providers.dart';
import 'prepare_providers.dart';

class PrepareScreen extends ConsumerWidget {
  const PrepareScreen({super.key, required this.missionId});
  final String missionId;

  /// Démarre uniquement une mission disponible et non terminée.
  void _start(WidgetRef ref, BuildContext context, Mission m) {
    if (m.status == 'done' || !m.offlineReady) return;
    ref.read(activeMissionProvider.notifier).set(m.id);
    context.go('/survey');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final mAsync = ref.watch(missionByIdProvider(missionId));
    final tilesPath = ref.watch(tilesPathProvider)
        .maybeWhen(data: (v) => v, orElse: () => null);
    final checked = ref.watch(checklistProvider)[missionId] ?? <int>{};
    final items = [t.chk1, t.chk2, t.chk3, t.chk4, t.chk5];

    return mAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (m) {
        final isDone = m.status == 'done';
        final km = ((m.toPk - m.fromPk) / 1000).toStringAsFixed(1);
        final canStart = !isDone &&
            m.offlineReady &&
            checked.length == items.length;

        return Scaffold(
          appBar: AppBar(title: Text('${m.route} · ${m.label}')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(
                height: 190,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: _RouteMap(
                    key: ValueKey('${m.id}-${m.offlineReady}'),
                    mission: m,
                    tilesPath: m.offlineReady ? tilesPath : null,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _Info(value: km, label: 'km ${t.toSurveyKm}'),
                  _Info(value: '${m.totalSegments}', label: t.segmentsWord),
                  _Info(
                    value: '${m.speedLimit}',
                    label: '${t.speedLimitLabel} km/h',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(
                            m.offlineReady
                                ? Icons.check_circle
                                : Icons.cloud_download_outlined,
                            color: m.offlineReady
                                ? Colors.green
                                : AppColors.indigo,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.offlineReady
                                      ? t.offlineReadyTitle
                                      : t.offlineNotReadyTitle,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  m.offlineReady
                                      ? t.offlineHint
                                      : t.offlineDownloadUnavailable,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                t.checklistTitle,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 6),
              if (isDone)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    t.missionAlreadyDone,
                    style: const TextStyle(color: Colors.green),
                  ),
                ),
              Card(
                child: Column(
                  children: [
                    for (var i = 0; i < items.length; i++)
                      CheckboxListTile(
                        value: checked.contains(i),
                        onChanged: isDone
                            ? null
                            : (_) => ref
                                .read(checklistProvider.notifier)
                                .toggle(m.id, i),
                        title: Text(items[i]),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: canStart ? () => _start(ref, context, m) : null,
                child: Text(
                  '${t.startLabel} (${checked.length} / ${items.length} ${t.checkedLabel})',
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class _RouteMap extends StatelessWidget {
  const _RouteMap({super.key, required this.mission, required this.tilesPath});
  final Mission mission;

  /// Chemin des tuiles locales si elles sont disponibles.
  final String? tilesPath;

  @override
  Widget build(BuildContext context) {
    final pts = routePoints(mission);

    return FlutterMap(
      options: MapOptions(
        initialCameraFit: CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(pts),
          padding: const EdgeInsets.all(28),
        ),
        interactionOptions:
            const InteractionOptions(flags: InteractiveFlag.none),
      ),
      children: [
        if (tilesPath != null)
          TileLayer(
            urlTemplate: '$tilesPath/{z}/{x}/{y}.png',
            tileProvider: FileTileProvider(),
          )
        else
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'tn.isamm.tunrap_agent',
          ),
        PolylineLayer(
          polylines: [
            Polyline(
              points: pts,
              strokeWidth: 4,
              color: AppColors.indigo,
            ),
          ],
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: pts.first,
              width: 16,
              height: 16,
              child: const _Dot(color: Colors.green),
            ),
            Marker(
              point: pts.last,
              width: 16,
              height: 16,
              child: const _Dot(color: Colors.red),
            ),
          ],
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
      );
}
