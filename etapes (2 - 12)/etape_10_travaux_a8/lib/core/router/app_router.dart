import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/login_screen.dart';
import '../../features/missions/missions_screen.dart';
import '../../features/missions/prepare_screen.dart';
import '../../features/survey/survey_screen.dart';
import '../../features/survey/anomaly_form_screen.dart';
import '../../features/survey/anomaly_draft.dart';
import '../../features/survey/speed_screen.dart';
import '../../features/sync/sync_screen.dart';
import '../../features/works/works_screen.dart';
import '../../features/works/proof_screen.dart';
import '../../features/auth/session.dart';
import '../../l10n/app_localizations.dart';

Widget _todo(String label) => Scaffold(body: Center(child: Text(label)));

final routerProvider = Provider<GoRouter>((ref) {
  final session = ValueNotifier<String?>(ref.read(sessionProvider));
  ref.listen<String?>(sessionProvider, (_, next) => session.value = next);
  ref.onDispose(session.dispose);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: session,
    redirect: (context, state) {
      final loggedIn = ref.read(sessionProvider) != null;
      final atLogin = state.matchedLocation == '/login';
      if (!loggedIn) return atLogin ? null : '/login';
      if (atLogin) return '/missions';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/mission/:id/prepare', builder: (_, st) => PrepareScreen(missionId: st.pathParameters['id']!)),
      GoRoute(path: '/anomaly', builder: (_, st) => AnomalyFormScreen(draft: st.extra! as AnomalyDraft)),
      GoRoute(path: '/speeds', builder: (_, __) => const SpeedScreen()),
      GoRoute(path: '/works/:id', builder: (_, st) => ProofScreen(proofId: st.pathParameters['id']!)),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _Shell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/missions', builder: (_, __) => const MissionsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/survey', builder: (_, __) => const SurveyScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/sync', builder: (_, __) => const SyncScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/works', builder: (_, __) => const WorksScreen()),
          ]),
        ],
      ),
    ],
  );
});

class _Shell extends StatelessWidget {
  const _Shell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.list_alt), label: t.tabMissions),
          NavigationDestination(icon: const Icon(Icons.videocam_outlined), label: t.tabSurvey),
          NavigationDestination(icon: const Icon(Icons.sync), label: t.tabSync),
          NavigationDestination(icon: const Icon(Icons.image_outlined), label: t.tabWorks),
        ],
      ),
    );
  }
}
