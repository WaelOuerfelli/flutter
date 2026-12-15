import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import 'speed_providers.dart';
import 'speed_stats.dart';

/// Ligne « Radar · N véhicules · V85 X km/h » de l'écran A4 (version étape 8).
class RadarRow extends ConsumerWidget {
  const RadarRow({super.key, required this.missionId});
  final String missionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final all = ref.watch(missionSpeedsProvider(missionId)).value ?? const [];
    final stats = SpeedStats(all.map((m) => m.speedKmh).toList());
    final subtitle = stats.n == 0
        ? null
        : '${stats.n} ${t.vehiclesWord} · V85 ${stats.v85.round()} km/h';
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        dense: true,
        leading: const Icon(Icons.speed, color: AppColors.indigo),
        title: Text(t.radarLabel),
        subtitle: subtitle == null ? null : Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/speeds'),
      ),
    );
  }
}
