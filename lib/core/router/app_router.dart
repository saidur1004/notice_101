import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/screens/notices_screen.dart';

part 'app_router.g.dart';

/// Named route paths for Notice 101.
abstract final class AppRoutes {
  static const String notices = '/';
}

/// Provides the single-screen [GoRouter] instance for Notice 101.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.notices,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.notices,
        name: 'notices',
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
  );
}
