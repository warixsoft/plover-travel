import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:plover/config.dart';
import 'package:plover/theme.dart';
import 'package:plover/screens/hold_screen.dart';
import 'package:plover/screens/home_screen.dart';
import 'package:plover/screens/login_screen.dart';
import 'package:plover/screens/profile_screen.dart';
import 'package:plover/screens/shell.dart';

class PloverApp extends ConsumerWidget {
  const PloverApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(title: 'Plover', debugShowCheckedModeBanner: false, theme: ploverTheme(), routerConfig: ref.watch(routerProvider));
  }
}

class AuthRefresh extends ChangeNotifier {
  AuthRefresh() {
    if (supabaseConfigured) {
      Supabase.instance.client.auth.onAuthStateChange.listen((_) => notifyListeners());
    }
  }
  bool get signedIn => supabaseConfigured && Supabase.instance.client.auth.currentUser != null;
}

final authRefreshProvider = ChangeNotifierProvider((ref) => AuthRefresh());

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.read(authRefreshProvider);
  return GoRouter(
    initialLocation: '/home',
    refreshListenable: auth,
    redirect: (context, state) {
      if (!supabaseConfigured) return null;
      final loggingIn = state.matchedLocation == '/login';
      if (!auth.signedIn && !loggingIn) return '/login';
      if (auth.signedIn && loggingIn) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (c, s, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (c, s) => const HomeScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/hold', builder: (c, s) => const HoldScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen())]),
        ],
      ),
    ],
  );
});
