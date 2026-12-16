
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/login_screen.dart';
import '../../features/auth/session.dart';
import '../../l10n/app_localizations.dart';



final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ValueNotifier<int>(0);

  ref.listen<String?>(sessionProvider, (previous, next) {
    refreshNotifier.value++;
  });

  final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: refreshNotifier,

    redirect: (context, state) {
      final isLoggedIn = ref.read(sessionProvider) != null;
      final isLoginPage = state.matchedLocation == '/login';

      if (!isLoggedIn && !isLoginPage) {
        return '/login';
      }

      if (isLoggedIn && isLoginPage) {
        return '/missions';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: '/mission/:id/prepare',
        builder: (context, state) {
          return _placeholder('Préparation mission');
        },
      ),

      GoRoute(
        path: '/anomaly',
        builder: (context, state) {
          return _placeholder('A5 - Anomalies');
        },
      ),

      GoRoute(
        path: '/speeds',
        builder: (context, state) {
          return _placeholder('A6 - Mesures de vitesse');
        },
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) {
          return _Shell(shell: shell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/missions',
                builder: (context, state) {
                  return _placeholder('A2 - Missions');
                },
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/survey',
                builder: (context, state) {
                  return _placeholder('A4 - Relevé');
                },
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/sync',
                builder: (context, state) {
                  return _placeholder('A7 - Synchronisation');
                },
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/works',
                builder: (context, state) {
                  return _placeholder('A8 - Travaux');
                },
                routes: [
                  GoRoute(
                    path: ':id',
                    builder: (context, state) {
                      final id = state.pathParameters['id']!;
                      return _placeholder('Détail travaux : $id');
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refreshNotifier.dispose();
  });

  return router;
});


Widget _placeholder(String name) {
  return Consumer(
    builder: (context, ref, child) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('TunRAP Lite'),
          actions: [
            IconButton(
              tooltip: 'Déconnexion',
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await ref.read(sessionProvider.notifier).signOut();
              },
            ),
          ],
        ),
        body: Center(
          child: Text(name),
        ),
      );
    },
  );
}


class _Shell extends StatelessWidget {
  const _Shell({
    required this.shell,
  });

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (index) {
          shell.goBranch(
            index,
            initialLocation: index == shell.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.list_alt),
            label: t.tabMissions,
          ),
          NavigationDestination(
            icon: const Icon(Icons.videocam_outlined),
            label: t.tabSurvey,
          ),
          NavigationDestination(
            icon: const Icon(Icons.sync),
            label: t.tabSync,
          ),
          NavigationDestination(
            icon: const Icon(Icons.image_outlined),
            label: t.tabWorks,
          ),
        ],
      ),
    );
  }
}
