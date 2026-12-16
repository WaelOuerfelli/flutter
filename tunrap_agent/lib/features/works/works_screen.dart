import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import 'works_providers.dart';

class WorksScreen extends ConsumerWidget {
  const WorksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final proofs = ref.watch(workProofsProvider).value ?? const [];
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(t.worksTitle,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          if (proofs.isEmpty) Center(child: Text(t.noProofs)),
          for (final w in proofs)
            Card(
              child: ListTile(
                leading: const Icon(Icons.construction),
                title: Text(w.title),
                subtitle: Text(w.location),
                trailing: statusBadge(t, w.status),
                onTap: () => context.push('/works/${w.id}'),
              ),
            ),
        ],
      ),
    );
  }
}

Widget statusBadge(AppLocalizations t, String status) {
  final (text, color) = switch (status) {
    'ready' => (t.readyBadge, Colors.blue),
    'sent' => (t.sentBadge, Colors.green),
    _ => (t.toVerifyBadge, Colors.orange),
  };
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(text, style: TextStyle(color: color, fontSize: 11)),
  );
}
