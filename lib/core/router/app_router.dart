import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/client_signup_page.dart';
import '../../features/auth/presentation/login_otp_page.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/client/presentation/client_shell_page.dart';
import '../../features/client/presentation/pages/client_exercises_page.dart';
import '../../features/client/presentation/pages/client_home_page.dart';
import '../../features/client/presentation/pages/client_plans_page.dart';
import '../../features/client/presentation/pages/client_profile_page.dart';
import '../../features/client/presentation/pages/client_videos_page.dart';
import '../../features/client/presentation/pages/workout_active_page.dart';

class AppRouter {
  static const loginPath = '/login';
  static const loginOtpPath = '$loginPath/otp';
  static const clientSignupPath = '$loginPath/signup';
  static const clientPath = '/client';

  static GoRouter router = GoRouter(
    initialLocation: loginPath,
    routes: <RouteBase>[
      GoRoute(
        path: loginPath,
        name: 'login',
        builder: (context, state) => const LoginPage(),
        routes: <RouteBase>[
          GoRoute(
            path: 'otp',
            name: 'login_otp',
            builder: (context, state) => const LoginOtpPage(),
          ),
          GoRoute(
            path: 'signup',
            name: 'client_signup',
            builder: (context, state) => const ClientSignupPage(),
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ClientShellPage(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: clientPath,
                name: 'client_home',
                builder: (context, state) => const ClientHomePage(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'workout-active',
                    name: 'workout_active',
                    builder: (context, state) => const WorkoutActivePage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '$clientPath/exercises',
                name: 'client_exercises',
                builder: (context, state) => const ClientExercisesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '$clientPath/plans',
                name: 'client_plans',
                builder: (context, state) => const ClientPlansPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '$clientPath/videos',
                name: 'client_videos',
                builder: (context, state) => const ClientVideosPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '$clientPath/profile',
                name: 'client_profile',
                builder: (context, state) => const ClientProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

