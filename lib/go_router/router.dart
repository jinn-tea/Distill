part of 'exports.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static BuildContext? get appContext =>
      _rootNavigatorKey.currentState?.context;

  static final router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    observers: [ChuckerFlutter.navigatorObserver],
    routes: [
      GoRoute(
        name: AppRouteNames.splash,
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: AppRouteNames.loginScreen,
        path: AppRoutes.loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      // GoRoute(
      //   name: AppRouteNames.onboardingOnboardingScreen,
      //   path: AppRoutes.onboardingOnboardingScreen,
      //   builder: (context, state) => const OnboardingOnboardingScreen(),
      // ),
      // TODO: Add more routes here

      // TODO: Uncomment the StatefulShellRoute below when you are ready
      // to add bottom-tab navigation. Update the branches with your
      // actual screens and import AppNavigation in exports.dart.
      //
      // StatefulShellRoute.indexedStack(
      //   branches: <StatefulShellBranch>[
      //     StatefulShellBranch(
      //       routes: [
      //         GoRoute(
      //           path: AppRoutes.homeScreen,
      //           name: AppRouteNames.homeScreen,
      //           builder: (context, state) => const Placeholder(), // TODO: Replace with HomeScreen()
      //         ),
      //       ],
      //     ),
      //     StatefulShellBranch(
      //       routes: [
      //         GoRoute(
      //           path: AppRoutes.searchScreen,
      //           name: AppRouteNames.searchScreen,
      //           builder: (context, state) => const Placeholder(), // TODO: Replace with SearchScreen()
      //         ),
      //       ],
      //     ),
      //     StatefulShellBranch(
      //       routes: [
      //         GoRoute(
      //           path: AppRoutes.profileScreen,
      //           name: AppRouteNames.profileScreen,
      //           builder: (context, state) => const Placeholder(), // TODO: Replace with ProfileScreen()
      //         ),
      //       ],
      //     ),
      //   ],
      //   builder: (context, state, shell) {
      //     return AppNavigation(shell: shell);
      //   },
      // ),
    ],
  );

  static String getCurrentLocation() {
    final lastMatch = router.routerDelegate.currentConfiguration.last;
    return lastMatch.matchedLocation;
  }

  static bool isCurrentRoute(String routeName) {
    return getCurrentLocation() == routeName;
  }
}
