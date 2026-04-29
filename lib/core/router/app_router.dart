import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/plans/presentation/pages/plans_page.dart';
import '../../features/profile/presentation/pages/admin_dashboard_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/profile/presentation/pages/trainer_dashboard_page.dart';
import '../../features/profile/presentation/pages/client_dashboard_page.dart';
import '../../features/videos/presentation/pages/videos_page.dart';
import '../widgets/bottom_nav_shell.dart';

class AppRouter {
  static const homePath = '/home';
  static const plansPath = '/plans';
  static const videosPath = '/videos';
  static const profilePath = '/profile';

  static const adminDashboardPath = '/profile/admin';
  static const trainerDashboardPath = '/profile/trainer';
  static const clientDashboardPath = '/profile/client';

  static final GoRouter router = GoRouter(
    initialLocation: homePath,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return BottomNavShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: homePath,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: plansPath,
                builder: (context, state) => const PlansPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: videosPath,
                builder: (context, state) => const VideosPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: profilePath,
                builder: (context, state) => const ProfilePage(),
                routes: [
                  GoRoute(
                    path: 'admin',
                    builder: (context, state) => const AdminDashboardPage(),
                  ),
                  GoRoute(
                    path: 'trainer',
                    builder: (context, state) => const TrainerDashboardPage(),
                  ),
                  GoRoute(
                    path: 'client',
                    builder: (context, state) => const ClientDashboardPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

