import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';

/// Ligne « Radar » de l'écran A4. Version simple (étape 6) ; l'étape 8 la remplace pour afficher la V85.
class RadarRow extends ConsumerWidget {
  const RadarRow({super.key, required this.missionId});
  final String missionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        dense: true,
        leading: const Icon(Icons.speed, color: AppColors.indigo),
        title: Text(t.radarLabel),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/speeds'),
      ),
    );
  }
}
