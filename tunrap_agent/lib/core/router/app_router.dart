import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/locale/locale_provider.dart';
import '../../l10n/app_localizations.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const _LoginPlaceholder(),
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
              builder: (context, state) => _placeholder('A2 Missions'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/survey',
              builder: (context, state) => _placeholder('A4 Relevé'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/sync',
              builder: (context, state) => _placeholder('A7 Synchro'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/works',
              builder: (context, state) => _placeholder('A8 Travaux'),
            ),
          ],
        ),
      ],
    ),
  ],
);

Widget _placeholder(String name) {
  return Scaffold(body: Center(child: Text(name)));
}

class _LoginPlaceholder extends ConsumerWidget {
  const _LoginPlaceholder();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appTitle),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(localeProvider.notifier).toggle();
            },
            icon: const Icon(Icons.language),
            tooltip: 'FR / AR',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.login),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => context.go('/missions'),
              child: Text(t.myMissions),
            ),
          ],
        ),
      ),
    );
  }
}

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
        onDestinationSelected: (index) {
          shell.goBranch(index, initialLocation: index == shell.currentIndex);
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
          NavigationDestination(icon: const Icon(Icons.sync), label: t.tabSync),
          NavigationDestination(
            icon: const Icon(Icons.image_outlined),
            label: t.tabWorks,
          ),
        ],
      ),
    );
  }
}
