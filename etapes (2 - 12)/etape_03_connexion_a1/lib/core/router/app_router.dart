import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/session.dart';
import '../../l10n/app_localizations.dart';

Widget _todo(String label) => Scaffold(body: Center(child: Text(label)));

/// Écran provisoire de l'étape 3 (remplacé à l'étape 4).
class _TempMissions extends ConsumerWidget {
  const _TempMissions();
  @override
  Widget build(BuildContext context, WidgetRef ref) => SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('Connecté : ${ref.watch(sessionProvider)}'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.read(sessionProvider.notifier).signOut(),
                child: const Text('Déconnexion'),
              ),
            ]),
          ),
        ),
      );
}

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
      GoRoute(path: '/mission/:id/prepare', builder: (_, st) => _todo('A3 Préparation (étape 5)')),
      GoRoute(path: '/anomaly', builder: (_, st) => _todo('A5 Fiche anomalie (étape 7)')),
      GoRoute(path: '/speeds', builder: (_, __) => _todo('A6 Vitesses (étape 8)')),
      GoRoute(path: '/works/:id', builder: (_, st) => _todo('A8 Preuve (étape 10)')),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _Shell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/missions', builder: (_, __) => const _TempMissions()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/survey', builder: (_, __) => _todo('A4 Relevé (étape 6)')),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/sync', builder: (_, __) => _todo('A7 Synchronisation (étape 9)')),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/works', builder: (_, __) => _todo('Travaux (étape 10)')),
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
