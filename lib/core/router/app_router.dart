import 'package:daylog/features/auth/presentation/providers/auth_provider.dart';
import 'package:daylog/features/auth/presentation/screens/auth_screen.dart';
import 'package:daylog/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'app_router.g.dart';
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authStateChangesProvider);

  // Create a ChangeNotifier that re-notifies whenever authStateChangesProvider changes
  final notifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: notifier,
    redirect: (context, state) {
      final isSignedIn = authState.valueOrNull?.session != null;
      final isOnAuthPage = state.matchedLocation == '/auth';

      if (!isSignedIn && !isOnAuthPage) return '/auth';
      if (isSignedIn && isOnAuthPage) return '/';

      return null;
    },
    routes: [
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (_, __) => const AuthScreen(),
      ),
      GoRoute(path: '/', name: 'home', builder: (_, __) => const HomePage()),
    ],
  );
}

class _RouterNotifier extends ChangeNotifier {
  _RouterNotifier(Ref ref) {
    // Whenever authStateChangesProvider emits, notify GoRouter to re-evaluate
    ref.listen(authStateChangesProvider, (_, __) => notifyListeners());
  }
}
