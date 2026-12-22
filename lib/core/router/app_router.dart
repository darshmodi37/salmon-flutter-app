import 'package:go_router/go_router.dart';
import 'package:salmon_flutter_app/core/constants/app_routes.dart';
import 'package:salmon_flutter_app/features/wiki/presentation/screens/wiki_detail_screen.dart';
import 'package:salmon_flutter_app/features/wiki/presentation/screens/wiki_editor_screen.dart';
import 'package:salmon_flutter_app/features/wiki/presentation/screens/wiki_list_screen.dart';
import 'package:salmon_flutter_app/features/wiki/presentation/screens/wiki_search_screen.dart';
import 'package:salmon_flutter_app/shared/widgets/app_shell.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    // Persistent shell — Browse and Search tabs keep independent nav stacks.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const WikiListScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.search,
              builder: (context, state) => const WikiSearchScreen(),
            ),
          ],
        ),
      ],
    ),
    // Full-screen routes pushed on top of the shell (no bottom nav).
    GoRoute(
      path: AppRoutes.wikiNew,
      builder: (context, state) => const WikiEditorScreen(),
    ),
    GoRoute(
      path: AppRoutes.wikiDetail,
      builder: (context, state) =>
          WikiDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: AppRoutes.wikiEdit,
      builder: (context, state) =>
          WikiEditorScreen(id: state.pathParameters['id']),
    ),
  ],
);
