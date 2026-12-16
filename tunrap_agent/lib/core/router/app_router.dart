
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/login_screen.dart';
import '../../features/auth/session.dart';
import '../../features/missions/missions_screen.dart';
import '../../features/missions/prepare_screen.dart';
import '../../features/survey/survey_screen.dart';
import '../../features/survey/anomaly_form_screen.dart';
import '../../features/survey/anomaly_draft.dart';
import '../../l10n/app_localizations.dart';
import '../../features/survey/speed_screen.dart';
import '../../features/sync/sync_screen.dart';

Widget _placeholder(String name) {
  return Consumer(
    builder: (context, ref, child) => Scaffold(
      appBar: AppBar(
        title: const Text('TunRAP Lite'),
        actions: [
          IconButton(
            tooltip: 'Déconnexion',
            icon: const Icon(Icons.logout),
            onPressed: () async => await ref.read(sessionProvider.notifier).signOut(),
          ),
        ],
      ),
      body: Center(child: Text(name)),
    ),
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ValueNotifier<int>(0);
  ref.listen<String?>(sessionProvider, (previous, next) => refreshNotifier.value++);

  final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final isLoggedIn = ref.read(sessionProvider) != null;
      final isLoginPage = state.matchedLocation == '/login';
      if (!isLoggedIn && !isLoginPage) return '/login';
      if (isLoggedIn && isLoginPage) return '/missions';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/mission/:id/prepare',
        builder: (context, state) => PrepareScreen(
          missionId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/anomaly',
        builder: (context, state) => AnomalyFormScreen(
          draft: state.extra! as AnomalyDraft,
        ),
      ),
      GoRoute(
        path: '/speeds',
        builder: (context, state) => const SpeedScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _Shell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/missions', builder: (context, state) => const MissionsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/survey', builder: (context, state) => const SurveyScreen()),
          ]),
          StatefulShellBranch(routes: [ GoRoute(
                  path: '/sync',
                  builder: (context, state) => const SyncScreen(),
                ),]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/works',
              builder: (context, state) => _placeholder('A8 - Travaux (étape 10)'),
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (context, state) => _placeholder('Détail travaux : ${state.pathParameters['id']}'),
                ),
              ],
            ),
          ]),
        ],
      ),
      GoRoute(
        path: '/works/:id',
        builder: (context, state) => _placeholder('A8 - Preuve (étape 10)'),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refreshNotifier.dispose();
  });

  return router;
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
        onDestinationSelected: (index) => shell.goBranch(
          index,
          initialLocation: index == shell.currentIndex,
        ),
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
